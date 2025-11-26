import 'package:ecommerce/Home/pages/product_page.dart';
import 'package:ecommerce/firestore/cart_service.dart';
import 'package:ecommerce/firestore/favorite_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import '../../apiservice/api_service.dart';
import '../../cart/cartcubit/cart_cubit.dart';
import '../../cart/cartmodel/cart_item.dart';
import '../../favorite/favoritecubit/favorite_cubit.dart';
import '../../favorite/favoritemodel/favorite_item.dart';
import '../productcubit/category_cubit.dart';
import '../productcubit/product_cubit.dart';
import '../productdatasource/product_source.dart';
import '../productmodel&repository/product_repository.dart';

class ProductWrapper extends StatelessWidget {
  const ProductWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final favBox = Hive.box<FavoriteItem>('favorites');
    final cartBox = Hive.box<CartItem>('cart');
    final api = ApiService();
    final remote = ProductSource( api: api);
    final repo = ProductRepository( remote: remote);
    final cartService=CartService();
    final favoriteService=FavoriteService();
    return MultiBlocProvider(
      providers: [
      BlocProvider(create: (_) => ProductCubit(repo)..fetchedProducts()),
      BlocProvider(create: (_) => CategoryCubit(repo)..fetchedCategories()),
      BlocProvider(create: (_) => CartCubit(cartBox,cartService)),
      BlocProvider(create: (_) => FavoriteCubit(favBox, favoriteService)),

    ], child:SafeArea(child: ProductPage()),
    );
  }
}
