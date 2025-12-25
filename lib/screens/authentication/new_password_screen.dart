import 'package:flutter/material.dart';
import 'package:food_delivery/shared/extras/auth_screen_header.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';
import 'package:food_delivery/shared/extras/rounded_textfield.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final TextEditingController txtNewPassword = TextEditingController();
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
                title: 'New Password',
                subTitle: 'Please enter your new password',
                bottomHeight: 60,
              ),
              RoundedTextfield(
                controller: txtNewPassword,
                keyboardType: TextInputType.text,
                hintText: 'New Passowrd',
              ),
              const SizedBox(height: 25),
              RoundedTextfield(
                controller: txtConfirmPassword,
                keyboardType: TextInputType.text,
                hintText: 'Condirm Passowrd',
              ),
              const SizedBox(height: 30),
              RoundedBtn(text: 'Next', onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
