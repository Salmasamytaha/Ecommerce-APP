import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:ecommerce/cart/cartpage/cart_page.dart';
import 'package:ecommerce/favorite/favoritepage/favorite_page.dart';
import 'package:flutter/material.dart';

import '../Home/pages/product_wrapper.dart';



class BottomNavBar extends StatelessWidget {
  const BottomNavBar({Key? key, required this.currentIndex}) : super(key: key);
  final int currentIndex ;

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);
    // final colorScheme = theme.colorScheme;
    // final isDark = theme.brightness == Brightness.dark;

    return CircleNavBar(
      activeIcons: [
        Icon(Icons.shopping_cart, color: Colors.white),
        Icon(Icons.home, color: Colors.white),
        Icon(Icons.favorite, color: Colors.white),
      ],
      inactiveIcons: const [
        Text("Cart", style: TextStyle(color:  Colors.white )),
        Text("Home", style: TextStyle(color:  Colors.white )),
        Text("Favorite", style: TextStyle(color:  Colors.white)),
      ],

      //  Colors that change with theme
      circleColor:Colors.pink, // main circle color from theme
      color: Colors.pink, // bar background

      //  Visual adjustments
      height: 60,
      circleWidth: 60,
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
      cornerRadius: const BorderRadius.only(
        topLeft: Radius.circular(8),
        topRight: Radius.circular(8),
        bottomRight: Radius.circular(24),
        bottomLeft: Radius.circular(24),
      ),
      shadowColor: Colors.black26,
      circleShadowColor: Colors.black38,
      elevation: 2,

      // 🔹 Active tab index (you can manage this in a StatefulWidget)
      activeIndex: currentIndex,

      // 🔹 Navigation logic
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartPage()),
            );
            break;
          case 1:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProductWrapper()),
            );

            break;
          case 2:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FavoritePage()),
            );
            break;
        }
      },
    );

  }
}