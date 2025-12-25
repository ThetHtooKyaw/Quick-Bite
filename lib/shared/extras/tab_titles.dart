import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/tabs/more_tabs/my_order_screen.dart';

class TabTitles extends StatelessWidget {
  final String title;
  const TabTitles({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: AppColor.primaryText,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const MyOrderScreen()));
          },
          child: Image.asset(
            'assets/images/shopping_cart.png',
            height: 25,
            width: 25,
          ),
        ),
      ],
    );
  }
}
