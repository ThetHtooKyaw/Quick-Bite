import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/shared/extras/rounded_icon_btn.dart';
import 'package:food_delivery/shared/extras/rounded_textfield.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final TextEditingController txtCardNo = TextEditingController();
  final TextEditingController txtMonth = TextEditingController();
  final TextEditingController txtYear = TextEditingController();
  final TextEditingController txtCardCode = TextEditingController();
  final TextEditingController txtFirstName = TextEditingController();
  final TextEditingController txtLastName = TextEditingController();
  bool isSwitched = false;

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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Add Credit/Debit Card',
                style: TextStyle(
                  color: AppColor.primaryText,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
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
          Divider(
            height: 1,
            color: AppColor.secondaryText.withOpacity(0.4),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: RoundedTextfield(
              controller: txtCardNo,
              keyboardType: TextInputType.number,
              hintText: 'Card Number',
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Expiry',
                style: TextStyle(
                  color: AppColor.primaryText,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(
                width: 100,
                child: RoundedTextfield(
                  controller: txtMonth,
                  keyboardType: TextInputType.number,
                  hintText: 'MM',
                ),
              ),
              SizedBox(
                width: 100,
                child: RoundedTextfield(
                  controller: txtYear,
                  keyboardType: TextInputType.number,
                  hintText: 'YY',
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: RoundedTextfield(
              controller: txtCardCode,
              keyboardType: TextInputType.number,
              hintText: 'Card Security Code',
            ),
          ),
          RoundedTextfield(
            controller: txtFirstName,
            keyboardType: TextInputType.text,
            hintText: 'First Name',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: RoundedTextfield(
              controller: txtLastName,
              keyboardType: TextInputType.text,
              hintText: 'Last Name',
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'You can remove this card at anytime',
                style: TextStyle(
                  color: AppColor.secondaryText,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Switch(
                value: isSwitched,
                activeColor: AppColor.primary,
                onChanged: (newVal) {
                  isSwitched = newVal;
                  setState(() {});
                },
              )
            ],
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: RoundedIconBtn(
              text: 'Add Card',
              
              icon: 'assets/images/add.png',
              color: AppColor.primary,
              onPressed: () {},
            ),
          )
        ],
      ),
    );
  }
}
