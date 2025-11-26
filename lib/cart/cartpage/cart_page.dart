

import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:ecommerce/cart/cartcubit/cart_cubit.dart';
import 'package:ecommerce/cart/cartcubit/cart_state.dart';
import 'package:ecommerce/cart/cartmodel/cart_item.dart';
import 'package:ecommerce/cart/cartpage/widget/cart_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/bottom_navbar.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState  extends State<CartPage>{
  @override
  void initState(){
    super.initState();
    Future.microtask((){
  context.read <CartCubit>().loadCart();
    });
}
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      bottomNavigationBar:  BottomNavBar(currentIndex: 0),
    //   bottomNavigationBar: CircleNavBar(
    //     activeIcons: [
    //       Icon(Icons.shopping_cart,color: Colors.black,),
    //       Icon(Icons.home,color: Colors.black,),
    //       Icon(Icons.favorite,color: Colors.black,),
    //     ],
    //     inactiveIcons: [
    //       Text('cart'),
    //       Text('Home'),
    //       Text('favorite'),
    //     ],
    //     circleColor: Colors.white,
    //     height: 60.h,
    //     circleWidth: 60.w,
    //    onTap:(index){
    //       if(index==1){
    //         Navigator.pushNamed(context, '/productwrapper');
    //       }else{
    //         Navigator.pushNamed(context, '/favorite');
    //       }
    //    },
    //     padding: EdgeInsets.only(left: 16,right: 16,bottom: 20),
    //     cornerRadius: BorderRadius.only(
    //       topLeft: Radius.circular(8),
    //       topRight: Radius.circular(8),
    //       bottomRight: Radius.circular(24),
    //       bottomLeft: Radius.circular(24),
    //     ),
    //     shadowColor: Colors.white,
    //     circleShadowColor: Colors.white,
    //     elevation: 2,
    //     activeIndex: 0,color: Colors.black,
    // ),
      appBar: AppBar(title: Text(' Your Cart',style: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.bold),
      ),
        centerTitle: true,
      ),
      body: BlocBuilder<CartCubit,CartState>
        (
          builder: (context,state) {
            if (state is CartInitial) {
              return Center(child: CircularProgressIndicator());
            } else if (state is CartLoaded) {
              if (state.items.isEmpty) {
                return Center(child: Text('Cart is empty'));
              }
              return Column(
                children: [
                  Expanded(child: ListView.builder(
                    padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
                    itemCount: state.items.length,
                    itemBuilder: (_, i) => CartCard(item: state.items[i]),
                  ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Theme
                          .of(context)
                          .cardColor,
                      borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16.r)),
                      boxShadow: [BoxShadow(
                        color: Colors.black12,
                        offset: Offset(0, -2),
                        blurRadius: 6.r,
                      ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Total:', style: TextStyle(
                                fontSize: 16.sp, fontWeight: FontWeight.w600),),
                            Text('\$${state.total.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 18.sp,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                        Row(
                          children: [
                            Expanded(child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: Icon(Icons.payment, size: 18.sp,color: Colors.white),
                              label: Text(
                                'Checkout', style: TextStyle(fontSize: 14.sp,color: Colors.white),),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.pink,
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                            ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(child: ElevatedButton.icon(onPressed: () =>
                                context.read<CartCubit>().clearCart(),
                              icon: Icon(Icons.delete_forever, size: 18.sp,color: Colors.white),
                              label: Text('Clear Cart',
                                style: TextStyle(fontSize: 14.sp,color: Colors.white),),
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.pink,
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                            ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                      ],
                    ),
                  )
                ],
              );
            }
            return const SizedBox.shrink();
          },
            ),
            ),
    );
          }
          }

          // final total=context.read<CartCubit>().total;





