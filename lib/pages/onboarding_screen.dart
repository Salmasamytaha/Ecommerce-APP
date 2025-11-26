import 'package:ecommerce/apiservice/storage_local_source.dart';
import 'package:ecommerce/pages/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:introduction_screen/introduction_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final storage =StorageLocalSource.instance;
    return SafeArea(
      child: IntroductionScreen(
        pages: [
          PageViewModel(
            titleWidget: Text('Welcome',
            style: TextStyle(fontSize: 24.sp,fontWeight: FontWeight.bold),),
            bodyWidget: Text('Start your Shopping Journey'),
            image: Image.asset('assets/images/3405349-removebg-preview.png',height: 250.h,width: 250.w,)
          ),
          PageViewModel(
              titleWidget: Text('Fast Delivery',
                style: TextStyle(fontSize: 24.sp,fontWeight: FontWeight.bold),),
              bodyWidget: Text('We deliver your items quickly and safely'),
              image: Image.asset('assets/images/18157254-removebg-preview.png',height: 250.h,width: 250.w,)
          ),
          PageViewModel(
              titleWidget: Text('Get Started',
                style: TextStyle(fontSize: 24.sp,fontWeight: FontWeight.bold),),
              bodyWidget: Text('Login or Sign up to Start your Shopping Journey'),
              image: Image.asset('assets/images/Sign-in-amico-removebg-preview.png',height: 250.h,width: 250.w,)
          ),
        ],
        onDone: () async{
          await storage.setOnboardingCompleted();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const WelcomeScreen()),
          );
        },
        showSkipButton:true,
        skip: Text('Skip',style: TextStyle(fontWeight: FontWeight.w600,color: Colors.black),),
        next: Icon(Icons.arrow_forward,color: Colors.black,),
        done: Text('Done',style: TextStyle(fontWeight: FontWeight.w600,color: Colors.black),),
        dotsDecorator: DotsDecorator(
          activeColor: Colors.black,
          size: Size.square(10.0),
          activeSize: Size(20.0, 10.0),
          activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0))


        ),
      ),
    );
  }
}
