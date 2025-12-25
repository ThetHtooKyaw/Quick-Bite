import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';

enum RoundedBtnType { bgPrimary, bgTransparent }

class RoundedBtn extends StatelessWidget {
  final String text;
  final RoundedBtnType type;
  final double fontSize;
  final VoidCallback onPressed;
  const RoundedBtn({
    super.key,
    required this.onPressed,
    required this.text,
    this.fontSize = 16,
    this.type = RoundedBtnType.bgPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: type == RoundedBtnType.bgPrimary
                ? AppColor.primary
                : Colors.transparent,
            borderRadius: BorderRadius.circular(28),
            border: type == RoundedBtnType.bgPrimary
                ? null
                : Border.all(
                    color: AppColor.primary,
                    width: 1,
                  )),
        child: Text(
          text,
          style: TextStyle(
            color: type == RoundedBtnType.bgPrimary
                ? AppColor.white
                : AppColor.primary,
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
