// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ShimmerDemo extends StatelessWidget {
  const ShimmerDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shimmer Effect'),
      ),
      body: Center(
        child: Shimmer(
          enabled: true,
          child: Container(
            color: Colors.green,
          ),
          color: Colors.grey,
          colorOpacity: 0.5,
          duration: Duration(seconds: 10),
          direction: ShimmerDirection.fromLeftToRight(),
        ),
      ),
    );
  }
}
