import 'dart:io';

import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';
import 'package:food_delivery/shared/extras/rounded_textfield.dart';
import 'package:food_delivery/shared/extras/tab_titles.dart';
import 'package:food_delivery/shared/extras/text_icon_btn.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker picker = ImagePicker();
  XFile? image;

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
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 46),
              const TabTitles(title: "Profile"),
              const SizedBox(height: 20),
              CircleAvatar(
                backgroundColor: AppColor.placeholder,
                radius: 50,
                child: image != null
                    ? Image.file(
                        File(image!.path),
                        height: 50,
                        width: 50,
                        fit: BoxFit.cover,
                      )
                    : Icon(
                        Icons.person,
                        size: 65,
                        color: AppColor.primaryText,
                      ),
              ),
              const SizedBox(height: 10),
              TextIconBtn(
                title: 'Edit Profile',
                icon: Icons.edit,
                width: 110,
                onPressed: () async {
                  image = await picker.pickImage(source: ImageSource.gallery);
                  setState(() {});
                },
              ),
              const SizedBox(height: 4),
              Text(
                'Hi there Tony!',
                style: TextStyle(
                  color: AppColor.primaryText,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(
                height: 25,
                child: TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  child: Text(
                    'Sign Out',
                    style: TextStyle(
                      color: AppColor.primaryText,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  onPressed: () {},
                ),
              ),
              const SizedBox(height: 40),
              RoundedTitleTextfield(
                controller: txtName,
                keyboardType: TextInputType.text,
                title: 'Name',
                hintText: 'Enter Name',
              ),
              const SizedBox(height: 14),
              RoundedTitleTextfield(
                controller: txtEmail,
                keyboardType: TextInputType.emailAddress,
                title: 'Email',
                hintText: 'Enter Email',
              ),
              const SizedBox(height: 14),
              RoundedTitleTextfield(
                controller: txtMobileNo,
                keyboardType: TextInputType.number,
                title: 'Mobile No',
                hintText: 'Enter Mobile No',
              ),
              const SizedBox(height: 14),
              RoundedTitleTextfield(
                controller: txtAddress,
                keyboardType: TextInputType.text,
                title: 'Address',
                hintText: 'Enter Address',
              ),
              const SizedBox(height: 14),
              RoundedTitleTextfield(
                  controller: txtPassword,
                  keyboardType: TextInputType.text,
                  obsecureText: true,
                  title: 'Password',
                  hintText: '* * * * * *'),
              const SizedBox(height: 14),
              RoundedTitleTextfield(
                  controller: txtConfirmPassword,
                  keyboardType: TextInputType.text,
                  obsecureText: true,
                  title: 'Confirm Password',
                  hintText: '* * * * * *'),
              const SizedBox(height: 20),
              RoundedBtn(
                text: 'Save',
                onPressed: () {},
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
