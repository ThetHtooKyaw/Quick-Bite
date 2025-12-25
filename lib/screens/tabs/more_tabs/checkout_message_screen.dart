import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/main_navigation/main_tab_screen.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';

class CheckoutMessageScreen extends StatefulWidget {
  const CheckoutMessageScreen({super.key});

  @override
  State<CheckoutMessageScreen> createState() => _CheckoutMessageScreenState();
}

class _CheckoutMessageScreenState extends State<CheckoutMessageScreen> {
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      height: media.height * 0.75,
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(
                  Icons.close,
                  color: AppColor.primaryText,
                  size: 24,
                ),
              ),
            ],
          ),
          Image.asset(
            'assets/images/thank_you.png',
            width: media.width * 0.55,
          ),
          const SizedBox(height: 20),
          Text(
            'Thank You!',
            style: TextStyle(
                color: AppColor.primaryText,
                fontSize: 26,
                fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            'for your order',
            style: TextStyle(
                color: AppColor.primaryText,
                fontSize: 16,
                fontWeight: FontWeight.w700),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Text(
              'Your Order is now being processed. We will let you know once the order is picked from the outlet. Check the status of your Order',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColor.primaryText, fontSize: 14),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: RoundedBtn(
              text: 'Track My Order',
              onPressed: () {},
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const MainTabScreen ()));
            },
            child: Text(
              'Back To Home',
              style: TextStyle(
                  color: AppColor.primaryText,
                  fontSize: 16,
                  fontWeight: FontWeight.w700),
            ),
          )
        ],
      ),
    );
  }
}
