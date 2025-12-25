import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/tabs/more_tabs/my_order_screen.dart';

enum TabTitleBtnType { tabTitle, tabTitleIcon }

class TabTitleBtn extends StatelessWidget {
  final String title;
  final TabTitleBtnType type;
  const TabTitleBtn({
    super.key,
    required this.title,
    this.type = TabTitleBtnType.tabTitleIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 10,
          child: IconButton(
            style: IconButton.styleFrom(padding: EdgeInsets.zero),
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Image.asset(
              'assets/images/btn_back.png',
              height: 20,
              width: 20,
            ),
          ),
        ),
        const SizedBox(width: 40),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: AppColor.primaryText,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        type == TabTitleBtnType.tabTitle
            ? const SizedBox()
            : InkWell(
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
