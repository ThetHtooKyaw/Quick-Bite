import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';

class RoundedIconBtn extends StatelessWidget {
  final String text;
  final String icon;
  final Color color;
  final VoidCallback onPressed;
  const RoundedIconBtn({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              icon,
              height: 15,
              width: 15,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 10),
            Text(
              text,
              style: TextStyle(
                color: AppColor.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
