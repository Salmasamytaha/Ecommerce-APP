import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/cart/cartpage/cart_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../auth_pages/login_screen.dart';
import '../../cart/cartcubit/cart_cubit.dart';
import '../../cart/cartmodel/cart_item.dart';
import '../../favorite/favoritecubit/favorite_cubit.dart';
import '../../favorite/favoritemodel/favorite_item.dart';
import '../productmodel&repository/product_model.dart';

class ProductDetails extends StatelessWidget {
  final ProductModel product;
  const ProductDetails({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.title ?? ""),
        actions: [

          BlocBuilder<FavoriteCubit, List<FavoriteItem>>(
            builder: (context, favList) {
              final isFav = favList.any((f) => f.productId == product.id);
              return IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                onPressed: () {
                  final user = FirebaseAuth.instance.currentUser;
                  if(user == null){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Please login first"),
                        duration: Duration(seconds: 2),
                      ),
                    );


                    Future.delayed(Duration(seconds: 2), () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                            (route) => false,
                      );
                    });

                    return;
                  }

                  context.read<FavoriteCubit>().toggleFavorite(
                    FavoriteItem(
                      productId: product.id ?? 1,
                      title: product.title ?? "",
                      thumbnail: product.thumbnail ?? "",
                      price: product.price ?? 0.0,
                      rating: product.rating ?? 0.0,
                    ),
                  );
                },
              );
            },
          ),

          // Cart Button
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CartPage()),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(
              height: 300,
              child: PageView.builder(
                itemCount: product.images.length,
                itemBuilder: (_, i) => CachedNetworkImage(
                  imageUrl: product.images[i],
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 12),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                product.title ?? "",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text('${product.rating ?? 0.0}'),
                ],
              ),
            ),
            const SizedBox(height: 8),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                '\$${product.price?.toStringAsFixed(2) ?? '0.0'}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                ),
              ),
            ),
            const SizedBox(height: 8),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                (product.stock ?? 0) > 0 ? 'In stock: ${product.stock}' : 'Out of stock',
                style: TextStyle(
                  color: (product.stock ?? 0) > 0 ? Colors.green : Colors.red,
                ),
              ),
            ),
            const SizedBox(height: 12),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(product.description ?? ""),
            ),
            const SizedBox(height: 20),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (product.stock ?? 0) > 0
                      ? () {
                    final user = FirebaseAuth.instance.currentUser;
                    if(user == null){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please login first"),
                          duration: Duration(seconds: 2),
                        ),
                      );


                      Future.delayed(Duration(seconds: 2), () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => LoginScreen()),
                              (route) => false,
                        );
                      });
                      return;
                    }
                    context.read<CartCubit>().addToCart(
                      CartItem(
                        productId: product.id ?? 1,
                        title: product.title ?? "",
                        price: product.price ?? 0.0,
                        quantity: 1,
                        thumbnail: product.thumbnail ?? "",

                      ),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Added to cart')),
                    );
                  }
                      : null,
                  style:ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink
                  ),
                  child: const Text('Add to cart',style: TextStyle(color: Colors.white),),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
