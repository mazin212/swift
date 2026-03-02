import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final double? width;
  final double? height;
  final Color color;
  final double radius;
  final Widget? child;
  final Function onTap;
  const CustomButton({
    super.key,
    this.width,
    this.height,
    required this.color,
    required this.radius,
    this.child,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}
