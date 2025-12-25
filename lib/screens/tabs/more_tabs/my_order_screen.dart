import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/tabs/more_tabs/check_out_screen.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';
import 'package:food_delivery/shared/extras/tab_title_btn.dart';
import 'package:food_delivery/shared/extras/text_icon_btn.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  List itemArray = [
    {"name": "Beef Burger", "qty": "1", "price": 16},
    {"name": "Classic Burger", "qty": "1", "price": 14},
    {"name": "Cheese Chicken Burger", "qty": "1", "price": 17},
    {"name": "Chicken Legs Basket", "qty": "1", "price": 15},
    {"name": "French Fires Large", "qty": "1", "price": 6}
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
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TabTitleBtn(
                  title: 'My Order',
                  type: TabTitleBtnType.tabTitle,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: buildShopDetail(),
              ),
              const SizedBox(height: 30),
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: itemArray.length,
                separatorBuilder: ((context, index) => buildDivider()),
                itemBuilder: (context, index) {
                  var itemObj = itemArray[index] as Map? ?? {};

                  return buildListViewItems(index, itemObj);
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Delivery Instructions',
                            style: TextStyle(
                                color: AppColor.primaryText,
                                fontSize: 14,
                                fontWeight: FontWeight.w700),
                          ),
                          TextIconBtn(
                            title: 'Add Notes',
                            icon: Icons.add,
                            width: 110,
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                    buildDivider(),
                    const SizedBox(height: 15),
                    buildPriceDetail(title: 'Sub Total', subTitle: '\$68'),
                    const SizedBox(height: 10),
                    buildPriceDetail(title: 'Delivery Cost', subTitle: '\$2'),
                    const SizedBox(height: 15),
                    buildDivider(),
                    const SizedBox(height: 15),
                    buildPriceDetail(
                      title: 'Total',
                      subTitle: '\$70',
                      fontsize: 20,
                    ),
                    const SizedBox(height: 40),
                    RoundedBtn(
                      text: 'Checkout',
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const CheckOutScreen()));
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildShopDetail() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.asset(
            'assets/images/shop_logo.png',
            height: 90,
            width: 90,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'King Burgers',
              style: TextStyle(
                  color: AppColor.primaryText,
                  fontSize: 18,
                  fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Image.asset(
                  'assets/images/rate.png',
                  width: 10,
                  height: 10,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 6),
                Text(
                  '4.9',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColor.primary, fontSize: 12),
                ),
                const SizedBox(width: 8),
                Text(
                  '(124 Ratings)',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColor.secondaryText, fontSize: 12),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Text(
                    'Burger',
                    textAlign: TextAlign.center,
                    style:
                        TextStyle(color: AppColor.secondaryText, fontSize: 12),
                  ),
                  Text(
                    ' . ',
                    textAlign: TextAlign.center,
                    style:
                        TextStyle(color: AppColor.secondaryText, fontSize: 12),
                  ),
                  Text(
                    'Western Food',
                    textAlign: TextAlign.center,
                    style:
                        TextStyle(color: AppColor.secondaryText, fontSize: 12),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Image.asset(
                  "assets/images/location-pin.png",
                  width: 14,
                  height: 14,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 6),
                Text(
                  'No 03, 4th Lane, Newyork',
                  style: TextStyle(color: AppColor.secondaryText, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget buildListViewItems(int index, Map<dynamic, dynamic> itemObj) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppColor.textfield,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${itemObj['name']} x ${itemObj['qty']}',
              style: TextStyle(
                  color: AppColor.primaryText,
                  fontSize: 14,
                  fontWeight: FontWeight.w500),
            ),
            Text(
              itemObj['price'].toString(),
              style: TextStyle(
                  color: AppColor.primaryText,
                  fontSize: 14,
                  fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDivider() {
    return Divider(
      height: 1,
      color: AppColor.secondaryText.withOpacity(0.4),
    );
  }

  Widget buildPriceDetail(
      {required String title, required String subTitle, double fontsize = 14}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
              color: AppColor.primaryText,
              fontSize: 14,
              fontWeight: FontWeight.w700),
        ),
        Text(
          subTitle,
          style: TextStyle(
              color: AppColor.primary,
              fontSize: fontsize,
              fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
