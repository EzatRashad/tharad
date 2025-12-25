import 'package:flutter/material.dart';
 
class ButtonWidget extends StatelessWidget {
  final String title;
  final double width, height, radius;
  final Widget? child;
  final Gradient? gradient;
  final Color? textColor, buttonColor, borderColor;
  final void Function()? onTap;
  final bool withBorder;

  const ButtonWidget({
    super.key,
    this.title = "OK",
    this.width = double.infinity,
    this.height = 58.0,
    this.onTap,
    this.child,
    this.gradient,
    this.textColor = Colors.white,
    this.buttonColor,
    this.borderColor,
    this.withBorder = false,
    this.radius = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: gradient,
        color: gradient == null ? buttonColor ?? Colors.black : null,
        borderRadius: BorderRadius.circular(radius),
        border: withBorder
            ? Border.all(color: borderColor ?? Colors.black)
            : null,
      ),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        child:
            child ??
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge!.copyWith(color: textColor,fontSize: 12),
            ),
      ),
    );
  }
}
