import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';

class RoundedTextfield extends StatelessWidget {
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obsecureText;
  final String hintText;
  final Color? bgColor;
  final Widget? prefixIcon;
  const RoundedTextfield(
      {super.key,
      required this.controller,
      required this.keyboardType,
      this.obsecureText = false,
      required this.hintText,
      this.bgColor,
      this.prefixIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: bgColor ?? AppColor.textfield,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          if (prefixIcon != null)
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: prefixIcon!,
            ),
          Expanded(
            child: TextField(
              autocorrect: false,
              obscureText: obsecureText,
              keyboardType: keyboardType,
              controller: controller,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintText: hintText,
                hintStyle: TextStyle(
                    color: AppColor.placeholder,
                    fontSize: 16,
                    fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RoundedTitleTextfield extends StatelessWidget {
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obsecureText;
  final String title;
  final String hintText;
  final Color? bgColor;
  final Widget? prefixIcon;
  const RoundedTitleTextfield(
      {super.key,
      required this.controller,
      required this.keyboardType,
      this.obsecureText = false,
      required this.title,
      required this.hintText,
      this.bgColor,
      this.prefixIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: bgColor ?? AppColor.textfield,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          if (prefixIcon != null)
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: prefixIcon!,
            ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  height: 56,
                  child: TextField(
                    autocorrect: false,
                    obscureText: obsecureText,
                    keyboardType: keyboardType,
                    controller: controller,
                    decoration: InputDecoration(
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 20),
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      hintText: hintText,
                      hintStyle: TextStyle(
                          color: AppColor.placeholder,
                          fontSize: 14,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 8, left: 20),
                  height: 55,
                  child: Text(
                    title,
                    style: TextStyle(
                      color: AppColor.placeholder,
                      fontSize: 12,
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
