import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/Home/pages/product_grid.dart';
import 'package:ecommerce/Home/productcubit/category_cubit.dart';
import 'package:ecommerce/cart/cartcubit/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../auth_pages/login_screen.dart';
import '../../services/auth_services.dart';
import '../../themes/theme_cubit.dart';
import '../../widgets/bottom_navbar.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit,List<String>>(builder:(context,categories){
if(categories.isEmpty){
return   SafeArea(child: Scaffold(body: Center(child:CircularProgressIndicator() ),));
}
return DefaultTabController(length: categories.length, child:
SafeArea(child: Scaffold(
  bottomNavigationBar: BottomNavBar( currentIndex: 1,),
  appBar: AppBar(title: Text('products'.tr()),
  bottom: TabBar(isScrollable: true,indicatorColor: Colors.pinkAccent,labelColor:Colors.pinkAccent ,tabs:categories.map((c) => Tab(child:Text( c,style: TextStyle(fontSize: 15.sp,fontWeight: FontWeight.bold),),)).toList()),
    actions: [
      IconButton(icon: const Icon(Icons.language), onPressed: () {
        final newLocale = context.locale.languageCode == 'en' ? const Locale('ar') : const Locale('en');
        context.setLocale(newLocale);
      }),
      IconButton(icon: const Icon(Icons.brightness_6), onPressed: () => context.read<ThemeCubit>().toggleTheme()),
      IconButton(
          onPressed: () async {
            await AuthServices().signOut();
            // context.read<CartCubit>().clearCart();
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (_) => LoginScreen()));
          },
          icon: Icon(Icons.exit_to_app)),
    ],
  ),
  body: TabBarView(children: categories.map((c) => ProductGrid(category: c)).toList()),
))

);

    });
  }
}
