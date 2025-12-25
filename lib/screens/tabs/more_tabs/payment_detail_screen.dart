import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/tabs/more_tabs/add_card_screen.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';
import 'package:food_delivery/shared/extras/rounded_icon_btn.dart';
import 'package:food_delivery/shared/extras/tab_title_btn.dart';

class PaymentDetailScreen extends StatefulWidget {
  const PaymentDetailScreen({super.key});

  @override
  State<PaymentDetailScreen> createState() => _PaymentDetailScreenState();
}

class _PaymentDetailScreenState extends State<PaymentDetailScreen> {
  List cardArray = [
    {
      "icon": "assets/images/visa_icon.png",
      "card": "**** **** **** 2187",
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              const SizedBox(height: 46),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TabTitleBtn(title: 'Payment Details'),
                    const SizedBox(height: 20),
                    Text(
                      'Customize your payment method',
                      style: TextStyle(
                        color: AppColor.primaryText,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 15),
                    buildDivider(),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              Container(
                decoration: BoxDecoration(
                  color: AppColor.textfield,
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 15,
                      offset: Offset(0, 9),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 35),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Cash/Card On Delivery',
                            style: TextStyle(
                              color: AppColor.primaryText,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Image.asset(
                            'assets/images/check.png',
                            height: 20,
                            width: 20,
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: buildDivider(),
                      ),
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: cardArray.length,
                        itemBuilder: (context, index) {
                          var cObj = cardArray[index] as Map? ?? {};

                          return buildListViewItems(cObj);
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: buildDivider(),
                      ),
                      Text(
                        'Other Methods',
                        style: TextStyle(
                          color: AppColor.primaryText,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: RoundedIconBtn(
                  text: 'Add Another Credit/Debit Card',
                  icon: 'assets/images/add.png',
                  color: AppColor.primary,
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) {
                        return const AddCardScreen();
                      },
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Row buildListViewItems(Map<dynamic, dynamic> cObj) {
    return Row(
      children: [
        Image.asset(
          cObj['icon'].toString(),
          height: 35,
          width: 50,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Text(
            cObj['card'],
            style: TextStyle(
                color: AppColor.secondaryText,
                fontSize: 12,
                fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(
          height: 34,
          width: 100,
          child: RoundedBtn(
            text: 'Delete Card',
            fontSize: 12,
            type: RoundedBtnType.bgTransparent,
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Divider buildDivider() {
    return Divider(
      height: 1,
      color: AppColor.secondaryText.withOpacity(0.4),
    );
  }
}
