// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';

class TweenAnimation extends StatefulWidget {
  const TweenAnimation({super.key});

  @override
  State<TweenAnimation> createState() => _TweenAnimationState();
}

class _TweenAnimationState extends State<TweenAnimation> {
  double animationEnd = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TweenAnimationBuilder(
              onEnd: () {
                setState(() {
                  animationEnd = 1.0;
                });
              },
              curve: Curves.bounceIn,
              duration: Duration(seconds: 5),
              builder: (context, value, child) {
                return Container(
                  child: Image.asset(
                    "/Users/tony/Development/flutterprojects/animationapp/images/dash.png",
                    height: value,
                    width: value,
                  ),
                );
              },
              tween: Tween(begin: 100.0, end: 500.0),
            ),
            AnimatedOpacity(
              opacity: animationEnd,
              duration: Duration(milliseconds: 500),
              child: Text(
                "Welcome to DevFestPwani!",
                style: TextStyle(color: Colors.black, fontSize: 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
