// ignore_for_file: must_call_super, prefer_const_constructors

import 'package:flutter/material.dart';

class AnimationControllerDemo extends StatefulWidget {
  const AnimationControllerDemo({super.key});

  @override
  State<AnimationControllerDemo> createState() =>
      _AnimationControllerDemoState();
}

class _AnimationControllerDemoState extends State<AnimationControllerDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;

  @override
  void initState() {
    animationController =
        AnimationController(duration: Duration(seconds: 1), vsync: this);

    animationController.repeat();
    super.initState();
  }

  @override
  void dispose() {
    animationController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: GestureDetector(
          onTap: () {
            if (animationController.isAnimating) {
              animationController.stop();
            } else {
              animationController.repeat();
            }
          },
          child: RotationTransition(
            alignment: Alignment.center,
            turns: animationController,
            child: Image.asset(
                '/Users/tony/Development/flutterprojects/animationapp/images/globe.png'),
          ),
        ),
      ),
    );
  }
}
