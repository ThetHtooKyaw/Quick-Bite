import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/tabs/more_tabs/add_card_screen.dart';
import 'package:food_delivery/screens/tabs/more_tabs/change_address_screen.dart';
import 'package:food_delivery/screens/tabs/more_tabs/checkout_message_screen.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';
import 'package:food_delivery/shared/extras/tab_title_btn.dart';
import 'package:food_delivery/shared/extras/text_icon_btn.dart';

class CheckOutScreen extends StatefulWidget {
  const CheckOutScreen({super.key});

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  int selectedMethod = -1;
  List paymentArray = [
    {"name": "Cash on delivery", "icon": "assets/images/cash.png"},
    {"name": "**** **** **** 2187", "icon": "assets/images/visa_icon.png"},
    {"name": "test@gmail.com", "icon": "assets/images/paypal.png"},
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
              buildHeader(),
              buildCustomDivider(),
              buildPaymentMethod(),
              buildCustomDivider(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    buildPriceDetail(title: 'Sub Total', subTitle: '\$68'),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: buildPriceDetail(
                          title: 'Delivery Cost', subTitle: '\$2'),
                    ),
                    buildPriceDetail(title: 'Discount', subTitle: '-\$4'),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Divider(
                        height: 1,
                        color: AppColor.secondaryText.withOpacity(0.4),
                      ),
                    ),
                    buildPriceDetail(title: 'Total', subTitle: '\$66'),
                  ],
                ),
              ),
              buildCustomDivider(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: RoundedBtn(
                  text: 'Send Order',
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) {
                        return const CheckoutMessageScreen();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TabTitleBtn(
            title: 'Checkout',
            type: TabTitleBtnType.tabTitle,
          ),
          const SizedBox(height: 20),
          Text(
            'Delivery Address',
            style: TextStyle(
                color: AppColor.secondaryText,
                fontSize: 14,
                fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '653 Nostrand Ave.\nBrooklyn, NY 11216',
                style: TextStyle(
                    color: AppColor.primaryText,
                    fontSize: 16,
                    fontWeight: FontWeight.w700),
              ),
              TextButton(
                child: Text(
                  'Change',
                  style: TextStyle(
                      color: AppColor.primary,
                      fontSize: 14,
                      fontWeight: FontWeight.w700),
                ),
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ChangeAddressScreen()));
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildPaymentMethod() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Payment Method',
                style: TextStyle(
                    color: AppColor.secondaryText,
                    fontSize: 14,
                    fontWeight: FontWeight.w500),
              ),
              TextIconBtn(
                title: 'Add Card',
                icon: Icons.add,
                width: 110,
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
            ],
          ),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(vertical: 10),
            itemCount: paymentArray.length,
            itemBuilder: (context, index) {
              var paymentObj = paymentArray[index] as Map? ?? {};

              return Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppColor.textfield,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                      color: AppColor.secondaryText.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      paymentObj['icon'].toString(),
                      height: 20,
                      width: 50,
                      fit: BoxFit.contain,
                    ),
                    Expanded(
                      child: Text(
                        paymentObj['name'],
                        style: TextStyle(
                            color: AppColor.primaryText,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        selectedMethod = index;
                        setState(() {});
                      },
                      child: Icon(
                        selectedMethod == index
                            ? Icons.radio_button_on
                            : Icons.radio_button_off,
                        color: AppColor.primary,
                        size: 20,
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Padding buildCustomDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Container(
        height: 10,
        decoration: BoxDecoration(color: AppColor.textfield),
      ),
    );
  }

  Widget buildPriceDetail({required String title, required String subTitle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
              color: AppColor.secondaryText,
              fontSize: 14,
              fontWeight: FontWeight.w700),
        ),
        Text(
          subTitle,
          style: TextStyle(
              color: AppColor.primaryText,
              fontSize: 14,
              fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
