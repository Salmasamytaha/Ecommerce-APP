import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Home/pages/product_wrapper.dart';
import '../auth_pages/login_screen.dart';
import '../auth_pages/signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(child: Scaffold(
      body: SizedBox(
        width: 390.w,
        height: 844.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Image.asset('assets/images/f1522f0c-03a1-4b8e-98ba-fc8b6adfeb6a-removebg-preview.png',height: 200.h,width: 200.w,),
            SizedBox(height: 40.h,),
            Text('Welcome to Mart Store',style: TextStyle(fontSize:28.sp,fontWeight: FontWeight.bold,),),
              SizedBox(height: 20.h,),
            Text('your favorite app',style: TextStyle(fontSize:18.sp,fontWeight: FontWeight.bold,),),
            SizedBox(height: 60.h,),
            ElevatedButton(onPressed:(){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(300.w, 50.h),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
            ), child: Text('Sign in',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20.sp,color: isDark?Colors.white:Colors.black),)),
            SizedBox(height: 20.h,),
            OutlinedButton(onPressed: (){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SignupScreen()),
              );
            },
             style: OutlinedButton.styleFrom(
               // side: const BorderSide(color: Colors.black),
               minimumSize: Size(300.w, 50.h),
               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
             ),
                child: Text('Sign up',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18.sp,color: isDark?Colors.white:Colors.black),)),
            SizedBox(height: 20.h,),
            TextButton(onPressed:(){

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ProductWrapper()),
              );
            },
                child: Text('Skip',style: TextStyle(fontSize: 18.sp,color: isDark?Colors.white:Colors.black),))

          ],
        ),
      ),
    )
    );

  }
}
