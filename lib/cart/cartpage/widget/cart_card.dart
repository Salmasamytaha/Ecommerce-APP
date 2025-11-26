import 'package:ecommerce/cart/cartcubit/cart_cubit.dart';
import 'package:ecommerce/cart/cartmodel/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartCard extends StatelessWidget {
  final CartItem item;
  const CartCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(horizontal: 8.w ,vertical: 6.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child:Padding(padding: EdgeInsets.all(8.w),
      child: Row(
        children: [
         ClipRRect(
           borderRadius: BorderRadius.circular(8.r),
           child: Image.network(
            item.thumbnail,
             width: 70.w,
             height: 70.h,
             fit: BoxFit.cover,
           ),
         ),
          SizedBox(width: 12.w,),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp
                ),
              ),
              SizedBox(height: 4.h,),
              Text(
                '\$${item.price.toStringAsFixed(2)}',
                style: TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                  fontSize: 13.sp,


                ),
              )



            ],
          ),
          ),
          SizedBox(width: 8.w,),
          Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(onPressed:(){
                   final newQty=(item.quantity-1).clamp(1, 999);
                   context.read<CartCubit>().updateQuantity(item.productId, newQty);
                  }, icon: Icon(Icons.remove_circle_outline,size: 22.sp,),
                  ),
                  Text(
                    '${item.quantity}',
                    style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w500),
                  ),
                  IconButton(onPressed:(){
                    context.read<CartCubit>().updateQuantity(item.productId,item.quantity+1);
                  }, icon: Icon(Icons.add_circle_outline,size: 22.sp,),
                  ),
                ],
              ),
              IconButton(onPressed: ()=>context.read<CartCubit>().removeFromCart(item.productId), icon: Icon(Icons.delete_outline,color: Colors.red, size: 20.sp,),
                tooltip: 'Remove',
              ),
            ],
          )


        ],






      ),


      ),

    );
  }
}
