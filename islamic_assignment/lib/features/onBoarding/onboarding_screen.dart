import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app_online_sat/core/resources/colors_manager.dart';
class onBoarding_screen extends StatelessWidget {
  const onBoarding_screen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          titleWidget: Column(
            children: [
              Image.asset("assets/images/islami_logo.png", height: 150),
              // const SizedBox(height: 20),

            ],
          ),
          bodyWidget: Column(
            children: const [
              SizedBox(height: 20),
              Image(image: AssetImage("assets/images/welcome.png")),
              SizedBox(height: 70,),
              Text("Welcome To Islami App", style: TextStyle( fontSize: 24,fontWeight: FontWeight.w700,color: ColorsManager.gold),),

            ],
          ),
        ),
        PageViewModel(
          titleWidget: Column(
            children: [
              Image.asset("assets/images/islami_logo.png", height: 150),
              // const SizedBox(height: 30),
              
            ],
          ),
          bodyWidget: Column(
            children: const [
              
              // SizedBox(height: 20),
              Image(image: AssetImage("assets/images/mosque.png"),height: 500,),
              Text("Welcome To Islami",style: TextStyle( fontSize: 24,fontWeight: FontWeight.w700,color: ColorsManager.gold),),
              SizedBox(height: 40,),
              Text("We Are Very Excited To Have You In Our Community",style: TextStyle( fontSize: 20,fontWeight: FontWeight.w700,color: ColorsManager.gold),)
            ],
          ),
        ),
        PageViewModel(
          titleWidget: Column(
            children: [
              Image.asset("assets/images/islami_logo.png", height: 150),
              const SizedBox(height: 30),
            ],
          ),
          bodyWidget: Column(
            children: const [

              // SizedBox(height: 20),
              Image(image: AssetImage("assets/images/kaaba.png"),height: 450,),
              SizedBox(height: 20),

              Text("Reading the Quran",style: TextStyle( fontSize: 24,fontWeight: FontWeight.w700,color: ColorsManager.gold),),
              SizedBox(height: 60,),
              Text("Read, and your Lord is the Most Generous",style: TextStyle( fontSize: 20,fontWeight: FontWeight.w700,color: ColorsManager.gold),)
            ],
          ),
        ),PageViewModel(
          titleWidget: Column(
            children: [
              Image.asset("assets/images/islami_logo.png", height: 150),
              const SizedBox(height: 20),

            ],
          ),
          bodyWidget: Column(
            children: const [

              // SizedBox(height: 20),
              Image(image: AssetImage("assets/images/doaa.png"),height: 450,),
              SizedBox(height: 40),

              Text("Bearish",style: TextStyle( fontSize: 24,fontWeight: FontWeight.w700,color: ColorsManager.gold),),
              SizedBox(height: 60,),
              Text("Praise the name of your Lord, the Most Highs",style: TextStyle( fontSize: 20,fontWeight: FontWeight.w700,color: ColorsManager.gold),)
            ],
          ),
        ),PageViewModel(
          titleWidget: Column(
            children: [
              Image.asset("assets/images/islami_logo.png", height: 150),
              const SizedBox(height: 30),
            ],
          ),
          bodyWidget: Column(
            children: const [

              // SizedBox(height: 20),
              Image(image: AssetImage("assets/images/mic.png"),height: 400,),
              SizedBox(height: 50),

              Text("Holy Quran Radio",style: TextStyle( fontSize: 24,fontWeight: FontWeight.w700,color: ColorsManager.gold),),
              SizedBox(height: 60,),
              Text("You can listen to the Holy Quran Radio through the application for free and easily",style:TextStyle( fontSize: 20,fontWeight: FontWeight.w700,color: ColorsManager.gold),textAlign: TextAlign.center,)
            ],
          ),
        ),
      ],
      onDone: () {
        Navigator.pushReplacementNamed(context, "/mainLayout");
      },
      showSkipButton: false,
      showBackButton: true,
      back: const Text("Back" , style: TextStyle(color: ColorsManager.gold),),
      next: const Text("Next",style: TextStyle(color: ColorsManager.gold),),
      done: const Text("Done", style: TextStyle(fontWeight: FontWeight.w600, color: ColorsManager.gold),),

      dotsDecorator: DotsDecorator(
        size: const Size.square(10.0),
        activeSize: const Size(22.0, 10.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.0),
        ),
        activeColor: ColorsManager.gold,
        color:ColorsManager.ofWhite,
      ),
    );
  }
}