import 'dart:math';

import 'package:ecommerce/cart/cartcubit/cart_state.dart';
import 'package:ecommerce/cart/cartmodel/cart_item.dart';
import 'package:ecommerce/firestore/cart_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/animation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
class CartCubit extends Cubit<CartState> {
  final Box<CartItem> cartBox;
   final CartService cartService;

  CartCubit(this.cartBox, this.cartService): super(CartInitial()){
loadCart();
  }

  Future<void> loadCart()async{
    await Future.delayed(const Duration(seconds: 1)).then((e){
     final items= cartBox.values.toList();
     emit(CartLoaded(items));
    });
  }

  Future<void>loadUserCart(List<CartItem> items)async{
    final userItems=await cartService.getCartItems();
    await cartBox.clear();
    for(var item in userItems){
      await cartBox.put(item.productId, item);
    }
  emit(CartLoaded(cartBox.values.toList()));
  }

Future<void> addToCart(CartItem item)async{
  emit(CartInitial());
  if(cartBox.containsKey(item.productId)){
    final existing=cartBox.get(item.productId)!;
    existing.quantity += item.quantity;
    await existing.save();
}else{
    await cartBox.put(item.productId,item);
}
  final items= cartBox.values.toList();
  emit(CartLoaded(items));
  await cartService.addToCart(item);
}


  Future<void> updateQuantity(int productId, int quantity)async{
 if(!cartBox.containsKey(productId)) return;
 final item=cartBox.get(productId)!;
 item.quantity=quantity;
 await item.save();
 final items= cartBox.values.toList();
 emit(CartLoaded(items));
 await cartService.updateCartQuantity(productId, quantity);
}
Future<void>removeFromCart(int productId) async{
  await cartBox.delete(productId);
  emit(CartLoaded(cartBox.values.toList()));
  await  cartService.removeFromCart(productId);
}
Future<void>clearCart()async{
  await cartBox.clear();

  emit(CartLoaded([]));
}
void refresh(){
  emit(CartLoaded(cartBox.values.toList()));
}
double get total {
    return
    cartBox.values.fold(0, (sum,item)=>sum+(item.price*item.quantity));

}

}