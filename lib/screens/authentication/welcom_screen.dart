import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/authentication/login_screen.dart';
import 'package:food_delivery/screens/authentication/sign_up_screen.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';

class WelcomScreen extends StatefulWidget {
  const WelcomScreen({super.key});

  @override
  State<WelcomScreen> createState() => _WelcomScreenState();
}

class _WelcomScreenState extends State<WelcomScreen> {
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;

    return Scaffold(
      body: Column(
        children: [
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Image.asset(
                'assets/images/welcome_top_shape.png',
                width: media.width,
              ),
              Image.asset(
                "assets/images/app_logo.png",
                width: media.width * 0.55,
                height: media.width * 0.55,
                fit: BoxFit.contain,
              )
            ],
          ),
          SizedBox(height: media.width * 0.1),
          Text(
            'Discover the best foods from over 1,000\nrestaurants and fast delivery to your\ndoorstep',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColor.secondaryText,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: media.width * 0.1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: RoundedBtn(
              text: 'Login',
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()));
              },
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: RoundedBtn(
              text: 'Create an Account',
              type: RoundedBtnType.bgTransparent,
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SignUpScreen()));
              },
            ),
          ),
        ],
      ),
    );
  }
}
