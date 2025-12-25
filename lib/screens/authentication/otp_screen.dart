import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/shared/extras/auth_screen_header.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class OTPScreen extends StatefulWidget {
  const OTPScreen({super.key});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final _otpPinFieldController = GlobalKey<OtpPinFieldState>();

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
                title: 'We have sent an OTP to your email',
                subTitle:
                    'Please check your email \ncontinue to reset your password',
                bottomHeight: 60,
              ),
              SizedBox(
                height: 60,
                child: OtpPinField(
                  key: _otpPinFieldController,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  autoFillEnable: true,
                  textInputAction: TextInputAction.done,
                  showCustomKeyboard: false,
                  fieldWidth: 60,
                  maxLength: 4,
                  showCursor: true,
                  cursorColor: AppColor.placeholder,
                  cursorWidth: 3,
                  otpPinFieldStyle: OtpPinFieldStyle(
                    defaultFieldBorderColor: Colors.transparent,
                    activeFieldBorderColor: Colors.transparent,
                    defaultFieldBackgroundColor: AppColor.textfield,
                    activeFieldBackgroundColor: AppColor.textfield,
                  ),
                  otpPinFieldDecoration:
                      OtpPinFieldDecoration.defaultPinBoxDecoration,
                  upperChild: const Column(
                    children: [
                      SizedBox(height: 30),
                      Icon(Icons.flutter_dash_outlined, size: 150),
                      SizedBox(height: 20),
                    ],
                  ),
                  onSubmit: (text) {
                    FocusScope.of(context).requestFocus(FocusNode());
                    debugPrint('Entered pin is $text');
                  },
                  onChange: (text) {
                    debugPrint('Enter on change pin is $text');
                  },
                  onCodeChanged: (code) {
                    debugPrint('onCodeChanged  is $code');
                  },
                ),
              ),
              const SizedBox(height: 30),
              RoundedBtn(
                  text: 'Next',
                  onPressed: () {
                    FocusScope.of(context).requestFocus(FocusNode());
                  }),
              const SizedBox(height: 30),
              TextButton(
                onPressed: () {},
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Didn\'t Receive? ',
                      style: TextStyle(
                          color: AppColor.secondaryText,
                          fontSize: 15,
                          fontWeight: FontWeight.w500),
                    ),
                    Text(
                      'Click Here',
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
