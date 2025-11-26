import 'package:ecommerce/favorite/favoritemodel/favorite_item.dart';
import 'package:ecommerce/firestore/favorite_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

class FavoriteCubit extends Cubit<List<FavoriteItem>>{
final Box<FavoriteItem> favBox;
final FavoriteService favoriteService;
FavoriteCubit(this.favBox, this.favoriteService): super(favBox.values.toList());
Future<void>loadFavorites()async{
  emit(favBox.values.toList());
}

Future<void>loadUserFavorites(List<FavoriteItem> items)async{
  final userItems=await favoriteService.getFavorites();
  await favBox.clear();
  for(var item in userItems){
    await favBox.put(item.productId, item);
  }
  emit(favBox.values.toList());
}
Future<void> toggleFavorite(FavoriteItem item) async{
  if (favBox.containsKey(item.productId)){
    await favBox.delete(item.productId);
    await favoriteService.removeFromFavorite(item.productId);
  }else{
    await favBox.put(item.productId, item);
    await favoriteService.addToFavorite(item);
  }
  emit(favBox.values.toList());
}
bool isFavorite(int productId)=>favBox.containsKey(productId);

Future<void> clearFavorites() async {
  await favBox.clear();
  emit([]);
}
}