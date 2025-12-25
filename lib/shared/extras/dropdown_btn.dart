import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';

class DropdownBtn extends StatelessWidget {
  final List option;
  final String hintText;
  final void Function(Object?) onChanged;
  const DropdownBtn({
    super.key,
    required this.option,
    required this.hintText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 56,
      decoration: BoxDecoration(
        color: AppColor.textfield,
        borderRadius: BorderRadius.circular(5),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          isExpanded: true,
          onChanged: onChanged,
          items: option.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(
                item,
                style: TextStyle(
                  color: AppColor.secondaryText,
                  fontSize: 14,
                ),
              ),
            );
          }).toList(),
          hint: Text(
            hintText,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColor.secondaryText,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
