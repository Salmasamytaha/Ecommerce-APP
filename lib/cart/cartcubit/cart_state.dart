import 'package:ecommerce/cart/cartmodel/cart_item.dart';
import 'package:equatable/equatable.dart';
abstract class CartState  {}
class CartInitial extends CartState{}
class CartLoaded extends CartState{final List<CartItem> items;CartLoaded(this.items);
  double get total =>items.fold(0.0, (sum,item)=>sum+item.price*item.quantity);}