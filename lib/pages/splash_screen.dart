import 'package:ecommerce/Home/pages/product_wrapper.dart';
import 'package:ecommerce/pages/onboarding_screen.dart';
import 'package:ecommerce/pages/welcome_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../apiservice/storage_local_source.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void _navigateToNextScreen() {
    final user = FirebaseAuth.instance.currentUser;
    final storage = StorageLocalSource.instance;
    if (user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ProductWrapper()),
      );
    } else {
      if (storage.isOnboardingCompleted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const WelcomeScreen()),
        );
      }
      else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      }
    }
  }


  @override
  void initState(){
    super.initState();
  Future.delayed(const Duration(seconds: 3),(){
    _navigateToNextScreen();

  });

  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(child:Scaffold(

      body: SizedBox(
        width: 390.w,
        height: 844.h,
        child: Center(
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              SizedBox(
                width: 250.w,
                height: 250.h,
                child: Image.asset('assets/images/f1522f0c-03a1-4b8e-98ba-fc8b6adfeb6a-removebg-preview.png',fit: BoxFit.fitHeight,)

              ),
              SizedBox(height: 10.h),


                Text('Mart Store',textAlign:TextAlign.center,style: TextStyle(fontSize: 28.sp,fontWeight: FontWeight.bold, ),),

              SizedBox(height: 10.h,),

                 Text('Comfort in Shopping',textAlign:TextAlign.center,style: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.bold, ),),

            ],
          ) ,
        ),
      ),
    ));
  }
}
