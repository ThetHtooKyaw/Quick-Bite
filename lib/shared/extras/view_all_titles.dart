import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';

class ViewAllTitles extends StatelessWidget {
  final String title;
  final VoidCallback onView;
  const ViewAllTitles({
    super.key,
    required this.title,
    required this.onView,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
              color: AppColor.primaryText,
              fontSize: 22,
              fontWeight: FontWeight.w800),
        ),
        TextButton(
          onPressed: onView,
          child: Text(
            "View all",
            style: TextStyle(
                color: AppColor.primary,
                fontSize: 12,
                fontWeight: FontWeight.w500),
          ),
        ),
        
      ],
    );
  }
}
