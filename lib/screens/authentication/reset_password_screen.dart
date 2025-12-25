import 'package:flutter/material.dart';
import 'package:food_delivery/screens/authentication/new_password_screen.dart';
import 'package:food_delivery/shared/extras/auth_screen_header.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';
import 'package:food_delivery/shared/extras/rounded_textfield.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController txtEmail = TextEditingController();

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
                title: 'Rest Password',
                subTitle:
                    'Please enter your email to receive a\n reset code to create a new password via email',
                bottomHeight: 60,
              ),
              RoundedTextfield(
                controller: txtEmail,
                keyboardType: TextInputType.text,
                hintText: 'Email',
              ),
              const SizedBox(height: 30),
              RoundedBtn(
                  text: 'Send',
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const NewPasswordScreen()));
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
