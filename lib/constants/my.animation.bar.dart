// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'dart:math' as math;

class MyAnimatedBar extends StatefulWidget {
  final Widget child;
  final double? width;
  final Color? color;
  final Duration? duration;
  const MyAnimatedBar(
      {Key? key, required this.child, this.width, this.duration, this.color})
      : super(key: key);

  @override
  State<MyAnimatedBar> createState() => _MyAnimatedBarState();
}

class _MyAnimatedBarState extends State<MyAnimatedBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Color color;
  @override
  void initState() {
    super.initState();
    color = widget.color ?? Colors.white;
    _controller = AnimationController(
      value: 10000,
      duration: widget.duration ?? const Duration(milliseconds: 2000),
      vsync: this,
      animationBehavior: AnimationBehavior.preserve,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: widget.child,
        ),
        Positioned.fill(
            left: -20,
            right: -600,
            top: -10,
            bottom: -10,
            child: LayoutBuilder(builder: (context, constrain) {
              return AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  var width = constrain.constrainWidth();
                  return Container(
                    width: width,
                    margin: EdgeInsets.only(
                        left: _controller.value * width,
                        right: (_controller.value * width <=
                                width - (widget.width ?? 20))
                            ? (width -
                                (widget.width ?? 20) -
                                _controller.value * width)
                            : 0),
                    child: Transform.rotate(
                        angle: 10 * math.pi / 180,
                        child: ClipRect(
                          child: Container(
                            height: 200,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  color.withOpacity(0.0),
                                  color.withOpacity(0.2),
                                  color.withOpacity(0.4),
                                  color.withOpacity(0.6),
                                  color.withOpacity(0.8),
                                  color.withOpacity(0.8),
                                  color.withOpacity(0.8),
                                  color.withOpacity(0.8),
                                  color.withOpacity(0.8), 
                                  color.withOpacity(0.8),
                                  color.withOpacity(0.8),
                                  color.withOpacity(0.8),
                                  color.withOpacity(0.6),
                                  color.withOpacity(0.4),
                                  color.withOpacity(0.2),
                                  color.withOpacity(0.0)
                                ],
                              ),
                            ),
                          ),
                        )),
                  );
                },
              );
            }))
      ],
    );
  }
}
