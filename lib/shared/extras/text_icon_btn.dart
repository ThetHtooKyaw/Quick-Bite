import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';

class TextIconBtn extends StatelessWidget {
  final String title;
  final IconData icon;
  final double width;
  final VoidCallback onPressed;
  const TextIconBtn({
    super.key,
    required this.title,
    required this.icon,
    this.width = 70,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 25,
      child: TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(padding: EdgeInsets.zero),
        icon: Icon(
          Icons.add,
          color: AppColor.primary,
        ),
        label: Text(
          title,
          style: TextStyle(
              color: AppColor.primary,
              fontSize: 14,
              fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
