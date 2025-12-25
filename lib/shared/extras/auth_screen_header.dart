import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';

class AuthScreenHeader extends StatelessWidget {
  final String title;
  final String subTitle;
  final double bottomHeight;
  const AuthScreenHeader({
    super.key,
    required this.title,
    required this.subTitle,
    required this.bottomHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 64),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
              color: AppColor.primaryText,
              fontSize: 30,
              fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        Text(
          subTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
              color: AppColor.secondaryText,
              fontSize: 14,
              fontWeight: FontWeight.w500),
        ),
        SizedBox(height: bottomHeight),
      ],
    );
  }
}
