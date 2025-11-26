import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/Home/pages/product_details.dart';
import 'package:ecommerce/cart/cartmodel/cart_item.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../auth_pages/login_screen.dart';
import '../../../cart/cartcubit/cart_cubit.dart';
import '../../../favorite/favoritecubit/favorite_cubit.dart';
import '../../../favorite/favoritemodel/favorite_item.dart';
import '../../productmodel&repository/product_model.dart';


class ProductListItem extends StatelessWidget {
  final ProductModel product;
  const ProductListItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<FavoriteCubit,List<FavoriteItem>>(
        builder: (context,favorites){
          final isFav = favorites.any((f) => f.productId == product.id);
          return InkWell(
            onTap: ()=>  Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ProductDetails(product: product)),
            ),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
              margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              child: Padding(padding:  EdgeInsets.all(8.w),
               child: Row(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Hero(tag: 'product_${product.id}',
                       child: ClipRRect(
                         borderRadius: BorderRadius.circular(8.r),
                         child: CachedNetworkImage(imageUrl:  product.thumbnail??"",fit: BoxFit.cover,
                          imageBuilder: ((context,image){
                          return Center(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Container(
                                  width: 90.w,
                                  height: 90.h,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: image,
                                      fit:  BoxFit.cover,
                                    ),
                                  )
                              ),
                            ),
                          );

                          }),
                           placeholder: (context,image) {
                             return Container(
                               width: 90.w,
                               height: 90.h,
                               decoration: BoxDecoration(
                                 color: const Color(0xFFF2F0F3),
                                 borderRadius: BorderRadius.circular(15),
                                 boxShadow: [BoxShadow(
                                   color: Colors.black.withOpacity(0.1),
                                   offset: Offset(0.0, 0.0),
                                   blurRadius: 13.0,
                                   spreadRadius: 2.0,
                                 ), BoxShadow(
                                   color: Colors.white.withOpacity(0.2),
                                   offset: Offset(0.0, 0.0),
                                   blurRadius: 0.0,
                                   spreadRadius: 0.0,
                                 ),
                                 ],
                               ),
                               child: Center(
                                 child: Container(
                                   width: 70.w,
                                   height: 70.h,
                                   decoration: BoxDecoration(
                                     color: const Color(0xFFDFDDDF),
                                     borderRadius: BorderRadius.circular(15),

                                   ),
                                 ).animate(onPlay: (controller) =>
                                     controller.repeat()).shimmer(
                                     duration: 1200.ms, color: Theme
                                     .of(context)
                                     .colorScheme
                                     .background
                                 ).animate(),
                               ),
                             )
                                 .animate(
                                 onPlay: (controller) => controller.repeat())
                                 .shimmer(
                                 duration: 1200.ms, color: Theme
                                 .of(context)
                                 .colorScheme
                                 .background
                             )
                                 .animate();
                           },
                         errorWidget: (context, url, error){
                           return SizedBox(

                             width: 90.w,
                             height: 90.h,
                             child: Image.asset("assets/images/add-6622547_1280-removebg-preview.png",fit: BoxFit.fitHeight,),
                           );
                         },
                         ),
                       ),
               ),
                  SizedBox(width: 10.w),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.title??"",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        product.description??"",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey[600], fontSize: 13.sp),
                      ),
                      SizedBox(height: 6.h),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 14.sp),
                          SizedBox(width: 4.w),
                          Text('${product.rating}', style: TextStyle(fontSize: 12.sp)),
                          Spacer(),
                          Text(
                            '\$${product.price?.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.amber,
                              fontSize: 13.sp,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  ),
                  SizedBox(width: 8.w),
                  Column(
                    children: [
                      IconButton( icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : Colors.grey,
                        size: 22.sp,
                      ),
                  onPressed: (){
                    final user = FirebaseAuth.instance.currentUser;
                    if(user == null){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please login first"),
                          duration: Duration(seconds: 2),
                        ),
                      );


                      Future.delayed(Duration(seconds: 2), () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => LoginScreen()),
                        );
                      });

                      return;
                    }

                    context.read<FavoriteCubit>().toggleFavorite(
                      FavoriteItem(productId:  product.id??1, title:  product.title??'', thumbnail: product.thumbnail??'', price: product.price??0.0, rating: product.rating??0.0),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
                    Text(
                      isFav
                          ? 'Removed from favorites'
                          : 'Added to favorites',
                    ),
                      duration: const Duration(seconds: 1),
                    ),
                    );
                  },
              ),
                ElevatedButton(onPressed:( product.stock ??0) > 0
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
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    });
                    return;
                  }
                  context.read<CartCubit>().addToCart(
                    CartItem(productId: product.id??1, title: product.title??'', price: product.price??0.0, quantity: 1, thumbnail: product.thumbnail??''),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content:Text('Added to cart'),
                      duration:Duration(seconds: 1),

                    ),
                  );

                }
                  :null,
                    style:  ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      minimumSize: Size(60.w, 30.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                    ),
                 child: Text('Add', style: TextStyle(fontSize: 12.sp,color: Colors.white)),),

                    ],
                  ),
                 ],
               ),
              ),
            ),
          );
        },
    );
  }
}