import 'dart:async';
import 'package:device_preview/device_preview.dart' ;
import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/Home/pages/product_details.dart';
import 'package:ecommerce/cart/cartmodel/cart_item.dart';
import 'package:ecommerce/cart/cartpage/cart_page.dart';
import 'package:ecommerce/favorite/favoritemodel/favorite_item.dart';
import 'package:ecommerce/favorite/favoritepage/favorite_page.dart';
import 'package:ecommerce/pages/onboarding_screen.dart';
import 'package:ecommerce/pages/splash_screen.dart' ;
import 'package:ecommerce/pages/welcome_screen.dart' ;
import 'package:ecommerce/services/auth_services.dart';
import 'package:ecommerce/themes/theme_cubit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

import 'Home/productcubit/category_cubit.dart';
import 'Home/productcubit/product_cubit.dart';
import 'Home/productdatasource/product_source.dart';
import 'Home/productmodel&repository/product_repository.dart';
import 'apiservice/api_service.dart';
import 'apiservice/storage_local_source.dart';
import 'auth/auth_cubit.dart';
import 'cart/cartcubit/cart_cubit.dart';
import 'favorite/favoritecubit/favorite_cubit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'firestore/cart_service.dart';
import 'firestore/favorite_service.dart';
Future<void> main() async{

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  final cartService=CartService();
  final favoriteService=FavoriteService();
  await Hive.initFlutter();
  await EasyLocalization.ensureInitialized();
  await StorageLocalSource.init();
  final storage = StorageLocalSource.instance;
  Hive.registerAdapter(FavoriteItemAdapter());
  Hive.registerAdapter(CartItemAdapter());
  await Hive.openBox<FavoriteItem>('favorites');
  await Hive.openBox<CartItem>('cart');

  runApp( EasyLocalization(supportedLocales: [Locale('en'),Locale('ar')], path: 'assets/lang',
  fallbackLocale: Locale('en'),
    child: MultiBlocProvider(providers:
      [
      BlocProvider(create: (_) => FavoriteCubit(Hive.box<FavoriteItem>('favorites'),favoriteService)),
  BlocProvider(create: (_) => CartCubit(Hive.box<CartItem>('cart'),cartService)),
  BlocProvider(create: (_) => ProductCubit(ProductRepository(
  remote: ProductSource(api: ApiService()),))..fetchedProducts()),
  BlocProvider(create: (_) => CategoryCubit(ProductRepository(
  remote: ProductSource(api: ApiService()),))..fetchedCategories()),
  BlocProvider(create: (_) => ThemeCubit(storage)),
  BlocProvider(create: (_) =>  AuthCubit(AuthServices())),
  ]

  , child: const MyApp(),
  )
      
      
      
      ,
  )
  );

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
        minTextAdapt: true,
        builder: (context, child) {
          return BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, themeMode) {
                return MaterialApp(


                    debugShowCheckedModeBanner: false,
                    title: 'Makeup Store',
                    theme: ThemeData.light(),
                    darkTheme: ThemeData.dark(),
                    themeMode: themeMode,
                  locale: context.locale,
                  supportedLocales: context.supportedLocales,
                  localizationsDelegates: context.localizationDelegates,
                    home: SplashScreen(),

          );
              },
          );
        },
    );
  }
}


            // initialRoute: '/',
            // routes: {
            //   '/':(context)=> const SplashScreen(),
            //   '/onboarding':(context)=> const OnboardingScreen(),
            //   '/welcome':(context)=> const WelcomeScreen(),
            //   '/favorite':(context)=> const FavoritePage(),
            //   '/cart':(context)=> const CartPage(),
            //   '/productdetails':(context)=> const ProductDetails(product: pro,),
            //
            //
            // },

