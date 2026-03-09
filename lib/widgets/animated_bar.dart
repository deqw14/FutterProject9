import 'package:flutter/material.dart';

class AnimatedBar extends StatelessWidget {
  final Animation<double> controller;
  final double maxHeight;
  final Color startColor;
  final Color endColor;

  AnimatedBar({
    super.key, 
    required this.controller, 
    required this.maxHeight,
    this.startColor = Colors.blue,
    this.endColor = Colors.red,
  }) : 
    heightAnimation = Tween<double>(begin: 20, end: maxHeight).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    ),
    colorAnimation = ColorTween(begin: startColor, end: endColor).animate(controller);

  final Animation<double> heightAnimation;
  final Animation<Color?> colorAnimation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Container(
          width: 40,
          height: heightAnimation.value, 
          decoration: BoxDecoration(
            color: colorAnimation.value, 
            borderRadius: BorderRadius.circular(8),
          ),
        );
      },
    );
  }
}