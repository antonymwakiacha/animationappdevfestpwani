import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class AnimatedText extends StatelessWidget {
  const AnimatedText({super.key});

  @override
  Widget build(BuildContext context) {
    const colorizeColors = [
      Colors.purple,
      Colors.blue,
      Colors.yellow,
      Colors.red,
    ];

    const colorizeTextStyle = TextStyle(
      fontSize: 50.0,
      fontFamily: 'Horizon',
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text("Animation in Texts!"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 250,
              width: 350,
              color: Color.fromARGB(255, 241, 197, 86),
              child: DefaultTextStyle(
                style: const TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
                child: Center(
                  child: AnimatedTextKit(repeatForever: true, animatedTexts: [
                    ScaleAnimatedText('Hooray'),
                    RotateAnimatedText('Karibuni'),
                    RotateAnimatedText('To'),
                    RotateAnimatedText('DevFest'),
                    ScaleAnimatedText('Pwani'),
                    ScaleAnimatedText('Build'),
                    ScaleAnimatedText('Ship'),
                    WavyAnimatedText('And'),
                    ColorizeAnimatedText(
                      'Connect',
                      textStyle: colorizeTextStyle,
                      colors: colorizeColors,
                    ),
                  ]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
