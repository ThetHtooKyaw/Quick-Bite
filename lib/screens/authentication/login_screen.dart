import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/authentication/reset_password_screen.dart';
import 'package:food_delivery/screens/authentication/sign_up_screen.dart';
import 'package:food_delivery/screens/on_boarding/on_boarding_screen.dart';
import 'package:food_delivery/shared/extras/auth_screen_header.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';
import 'package:food_delivery/shared/extras/rounded_icon_btn.dart';
import 'package:food_delivery/shared/extras/rounded_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController txtEmail = TextEditingController();
  final TextEditingController txtPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const AuthScreenHeader(
                title: 'Login',
                subTitle: 'Add your details to login',
                bottomHeight: 25,
              ),
              RoundedTextfield(
                controller: txtEmail,
                keyboardType: TextInputType.emailAddress,
                hintText: 'Your Email',
              ),
              const SizedBox(height: 25),
              RoundedTextfield(
                controller: txtPassword,
                keyboardType: TextInputType.text,
                obsecureText: true,
                hintText: 'Your Password',
              ),
              const SizedBox(height: 25),
              RoundedBtn(
                  text: 'Login',
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const OnBoardingScreen()));
                  }),
              const SizedBox(height: 4),
              TextButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ResetPasswordScreen()));
                },
                child: Text(
                  'Forgot your password?',
                  style: TextStyle(
                      color: AppColor.secondaryText,
                      fontSize: 14,
                      fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 30),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Or Login With',
                  style: TextStyle(
                      color: AppColor.secondaryText,
                      fontSize: 14,
                      fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 30),
              RoundedIconBtn(
                text: 'Login with Facebook',
                icon: 'assets/images/facebook_logo.png',
                color: const Color(0xff367FC0),
                onPressed: () {},
              ),
              const SizedBox(height: 25),
              RoundedIconBtn(
                text: 'Login with Google',
                icon: 'assets/images/google_logo.png',
                color: const Color(0xffDD4B39),
                onPressed: () {},
              ),
              const SizedBox(height: 80),
              TextButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const SignUpScreen()));
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Don\'t have an Account? ',
                      style: TextStyle(
                          color: AppColor.secondaryText,
                          fontSize: 15,
                          fontWeight: FontWeight.w500),
                    ),
                    Text(
                      'Sign Up',
                      style: TextStyle(
                          color: AppColor.primary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
