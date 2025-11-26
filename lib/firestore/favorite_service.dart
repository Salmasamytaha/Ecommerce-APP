import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce/favorite/favoritemodel/favorite_item.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive/hive.dart';

class FavoriteService {
  final CollectionReference favoriteCollection =
  FirebaseFirestore.instance.collection('favorite');
  User? user = FirebaseAuth.instance.currentUser;

  // add to favorite
  Future<void> addToFavorite(FavoriteItem item) async {
    if (user == null) return;
    await favoriteCollection.doc(user!.uid).collection('items').
    doc(item.productId.toString()).set(item.toMap());
  }

  // remove from favorite
  Future<void> removeFromFavorite(int productId) async {
    if (user == null) return;
    await favoriteCollection.doc(user!.uid).collection('items').doc(
        productId.toString()).delete();
  }

// get favorite
  Future<List<FavoriteItem>> getFavorites() async {
    if (user == null) return [];
    final snapshot = await favoriteCollection
        .doc(user!.uid)
        .collection('items')
        .get();
    return snapshot.docs.map((doc) =>
        FavoriteItem.fromMap(
            int.parse(doc.id), doc.data() as Map<String, dynamic>)).toList();
  }

//sync

  Future<void> syncHiveFavorite(Box<FavoriteItem> favBox) async {
    if (user == null) return;
    for (var item in favBox.values) {
      await addToFavorite(item);
    }
  }
}