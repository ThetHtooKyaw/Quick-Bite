import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/authentication/login_screen.dart';
import 'package:food_delivery/screens/authentication/otp_screen.dart';
import 'package:food_delivery/shared/extras/auth_screen_header.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';
import 'package:food_delivery/shared/extras/rounded_textfield.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController txtName = TextEditingController();
  final TextEditingController txtEmail = TextEditingController();
  final TextEditingController txtMobileNo = TextEditingController();
  final TextEditingController txtAddress = TextEditingController();
  final TextEditingController txtPassword = TextEditingController();
  final TextEditingController txtConfirmPassword = TextEditingController();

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
                title: 'Sign Up',
                subTitle: 'Add your details to sign up',
                bottomHeight: 25,
              ),
              RoundedTextfield(
                controller: txtName,
                keyboardType: TextInputType.text,
                hintText: 'Name',
              ),
              const SizedBox(height: 25),
              RoundedTextfield(
                controller: txtEmail,
                keyboardType: TextInputType.emailAddress,
                hintText: 'Email',
              ),
              const SizedBox(height: 25),
              RoundedTextfield(
                controller: txtMobileNo,
                keyboardType: TextInputType.number,
                hintText: 'Mobile No',
              ),
              const SizedBox(height: 25),
              RoundedTextfield(
                controller: txtAddress,
                keyboardType: TextInputType.text,
                hintText: 'Address',
              ),
              const SizedBox(height: 25),
              RoundedTextfield(
                controller: txtPassword,
                keyboardType: TextInputType.text,
                obsecureText: true,
                hintText: 'Password',
              ),
              const SizedBox(height: 25),
              RoundedTextfield(
                controller: txtConfirmPassword,
                keyboardType: TextInputType.text,
                obsecureText: true,
                hintText: 'Confirm Password',
              ),
              const SizedBox(height: 25),
              RoundedBtn(
                  text: 'Sign Up',
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const OTPScreen()));
                  }),
              const SizedBox(height: 30),
              TextButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()));
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Already have an Account? ',
                      style: TextStyle(
                          color: AppColor.secondaryText,
                          fontSize: 15,
                          fontWeight: FontWeight.w500),
                    ),
                    Text(
                      'Login',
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
