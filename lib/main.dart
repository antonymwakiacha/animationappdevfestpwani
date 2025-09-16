import 'package:animationapp/animated_text_kit.dart';
import 'package:animationapp/animation_controller.dart';
import 'package:animationapp/basic_inbulit_animation.dart';
import 'package:animationapp/curved_navigation_bar.dart';
import 'package:animationapp/homepage.dart';
import 'package:animationapp/shape_shifting.dart';
import 'package:animationapp/shimmer_animation.dart';
import 'package:animationapp/tween_animation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
        debugShowCheckedModeBanner: false, home:BuiltInAnimation()
        //TweenAnimation() ,//welcome to devfestpwaniflutterdash
        //AnimationControllerDemo()//globe demo
        //CurvedBottomNavBar(),
        //ShimmerDemo(),
        //AnimatedText(),//animated texts
        // home: Scaffold(
        //   body: Center(
        //     child: HomePage()
        //     )
        //     ),
        );
  }
}
