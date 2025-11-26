import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/Home/pages/product_details.dart';
import 'package:ecommerce/auth_pages/login_screen.dart';

import 'package:ecommerce/cart/cartcubit/cart_cubit.dart';
import 'package:ecommerce/cart/cartmodel/cart_item.dart';
import 'package:ecommerce/favorite/favoritecubit/favorite_cubit.dart';
import 'package:ecommerce/favorite/favoritemodel/favorite_item.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../productmodel&repository/product_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteCubit,List<FavoriteItem>>(
      builder: (context,favorites){
        final isFav = favorites.any((f) => f.productId == product.id);
        return GestureDetector(
          onTap: ()=> Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProductDetails(product: product)),
          ),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
          ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Stack(
                  children: [
                    Hero(tag: 'product${product.id}', child: CachedNetworkImage(imageUrl:product.thumbnail??"",
                    fit: BoxFit.cover,imageBuilder: ((context,image){
                        return Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15.r),
                            child: Container(
                              height: 140.h,
                              width: 180.w,
                          decoration: BoxDecoration(
                          image: DecorationImage(image: image,fit: BoxFit.fitHeight)
                          ),
                            ),
                          ),
                        );
                    }),
                      placeholder: (context,image) {
                        return Container(
                          width: 180.w,
                          height: 140.h,
                          decoration: BoxDecoration(
                            color: Color(0xFFF2F0F3),
                            borderRadius: BorderRadius.circular(15.r),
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

                              width: 170.w,
                              height: 130.h,
                              decoration: BoxDecoration(
                                color: const Color(0xFFDFDDDF),
                                borderRadius: BorderRadius.circular(15),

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
                                .animate(),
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
                    errorWidget:(context, url, error){
                      return SizedBox(

                      width: 180.w,
                      height: 140.h,
                      child: Image.asset("assets/images/add-6622547_1280-removebg-preview.png",fit: BoxFit.fitHeight,),
                      );
                    } ,

                      ),
            ),
                   Positioned(
                       right: 6.w,
                       top: 6.h,
                       child:InkWell(
                         borderRadius: BorderRadius.circular(50.r),
                         onTap: (){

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
                             FavoriteItem(productId: product.id??1, title: product.title??"", thumbnail: product.thumbnail??"", price: product.price??0.0, rating: product.rating??0.0),
                           );
                           ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                             content: Text(
                               isFav
                                   ? 'Removed from favorites'
                                   : 'Added to favorites',
                             ),
                             duration: const Duration(seconds: 1),


                           ),
                           );
                         },
                         child: CircleAvatar( backgroundColor: Colors.white.withOpacity(0.85),
                           radius: 18.r,
                           child: Icon(
                             isFav ? Icons.favorite : Icons.favorite_border,
                             color: isFav ? Colors.red : Colors.grey[600],
                             size: 18.sp,
                           ),
                         ),
                       ),
                   ),
              ],
          ),
        ),
           Padding(padding:EdgeInsets.all(8.w),
          child: Text(
        product.title??"",
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14.sp,
        ),
        ),

        ),
        Padding(padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Row(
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
        ),
        ),
        Padding(padding:EdgeInsets.all(8.w),
        child: Row(
        children: [
          Icon(( product.stock ??0)> 0
        ? Icons.check_circle
            : Icons.remove_circle,
        color:
        ( product.stock ??0) > 0 ? Colors.green : Colors.red,
        size: 14.sp,
        ),
        SizedBox(width: 4.w),
        Text( ( product.stock ??0) > 0
        ? 'In stock (${product.stock})'
            : 'Out of stock',
        style: TextStyle(
        color: ( product.stock ??0) > 0
        ? Colors.green
            : Colors.red,
        fontSize: 12.sp,
        ),
        ),
        ]
        ),
        ),
        Padding(padding:  EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
       child: ElevatedButton.icon(onPressed: ( product.stock ??0) > 0?(){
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
        CartItem(productId: product.id??1, title: product.title??'', price:product.price??0.0, quantity: 1, thumbnail: product.thumbnail??"",),
      );
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Added to cart'),duration:  Duration(seconds: 1),

      ),
      );


       }
       :null,
       icon: Icon(Icons.add_shopping_cart, size: 14.sp,color: Colors.white,),
           label: Text('Add to Cart', style: TextStyle(fontSize: 12.sp,color: Colors.white),),
         style:   ElevatedButton.styleFrom(

           minimumSize: Size(double.infinity, 36.h),
           backgroundColor: Colors.pink,
           shape: RoundedRectangleBorder(
             borderRadius: BorderRadius.circular(8.r),
           ),
         ),
         ),
         ),
      ],
            ),
          ),
        );
      },
    );
  }
}





