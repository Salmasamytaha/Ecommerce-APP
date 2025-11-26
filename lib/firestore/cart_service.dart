import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce/cart/cartmodel/cart_item.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive/hive.dart';

class CartService {
  final CollectionReference cartCollection= FirebaseFirestore.instance.collection('cart');
  User? user= FirebaseAuth.instance.currentUser;

  // add to cart
  Future<void> addToCart(CartItem item) async{
if(user == null) return;
await cartCollection.doc(user!.uid)
      .collection('items').
    doc(item.productId.toString()).
    set(item.toMap());
  }
// remove from cart
Future<void> removeFromCart(int productId )async{
    if( user == null) return;
    await cartCollection.doc(user!.uid).collection('items').doc(productId.toString()).delete();
}
//Update quantity
Future<void> updateCartQuantity(int productId, int quantity)async{
  if( user == null) return;
  await cartCollection.doc(user!.uid).collection('items').doc(productId.toString()).update({'quantity':quantity});
}

// get cart items
Future<List<CartItem>>getCartItems() async{
  if( user == null) return [];
  final snapshot=await cartCollection.doc(user!.uid).collection('items').get();
  return snapshot.docs.map((doc)=>CartItem.fromMap(int.parse(doc.id),doc.data() as Map<String,dynamic>)).toList();

}

// sync
Future<void> syncHiveCart(Box<CartItem> cartBox) async{
  if( user == null) return;
  for(var item in cartBox.values){
    await addToCart(item);
  }
}



}