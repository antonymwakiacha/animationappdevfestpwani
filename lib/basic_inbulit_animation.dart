import 'package:flutter/material.dart';

class BuiltInAnimation extends StatefulWidget {
  const BuiltInAnimation({super.key});

  @override
  State<BuiltInAnimation> createState() => _BuiltInAnimationState();
}

class _BuiltInAnimationState extends State<BuiltInAnimation> {
  double _opacity = 1;
  double _margin = 0;
  double _width = 200;
  Color _color = Colors.green;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AnimatedContainer(
          duration: Duration(seconds: 1),
          margin: EdgeInsets.all(_margin),
          width: _width,
          color: _color,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              MaterialButton(
                  child: Text("animate color"),
                  onPressed: () => {
                        setState(
                          () {
                            _color = Colors.yellow;
                          },
                        )
                      }),
              MaterialButton(
                  child: Text("animate width"),
                  onPressed: () => {
                        setState(
                          () {
                            _width = 400;
                          },
                        )
                      }),
              MaterialButton(
                  child: Text("animate margin"),
                  onPressed: () => {
                        setState(
                          () {
                            _margin = 50;
                          },
                        )
                      }),
              MaterialButton(
                  child: Text("animate opacity"),
                  onPressed: () => {
                        setState(
                          () {
                            _opacity = 0;
                          },
                        )
                      }),
              AnimatedOpacity(
                opacity: _opacity,
                duration: Duration(seconds: 3),
                child: Text(
                  "Disappear",
                  style: TextStyle(
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
