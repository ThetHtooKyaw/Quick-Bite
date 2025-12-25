import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/tabs/more_tabs/about_us_screen.dart';
import 'package:food_delivery/screens/tabs/more_tabs/inbox_screen.dart';
import 'package:food_delivery/screens/tabs/more_tabs/my_order_screen.dart';
import 'package:food_delivery/screens/tabs/more_tabs/notification_screen.dart';
import 'package:food_delivery/screens/tabs/more_tabs/payment_detail_screen.dart';
import 'package:food_delivery/shared/extras/tab_titles.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  List moreArray = [
    {
      "index": "1",
      "name": "Payment Details",
      "image": "assets/images/more_payment.png",
      "base": 0
    },
    {
      "index": "2",
      "name": "My Orders",
      "image": "assets/images/more_my_order.png",
      "base": 0
    },
    {
      "index": "3",
      "name": "Notifications",
      "image": "assets/images/more_notification.png",
      "base": 15
    },
    {
      "index": "4",
      "name": "Inbox",
      "image": "assets/images/more_inbox.png",
      "base": 0
    },
    {
      "index": "5",
      "name": "About Us",
      "image": "assets/images/more_info.png",
      "base": 0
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
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TabTitles(title: "More"),
              ),
              const SizedBox(height: 70),
              ListView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: moreArray.length,
                itemBuilder: (context, index) {
                  var moreObj = moreArray[index] as Map? ?? {};
                  var countBase = moreObj['base'] as int? ?? 0;

                  return InkWell(
                    onTap: () {
                      switch (moreObj['index'].toString()) {
                        case '1':
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const PaymentDetailScreen()));
                          break;
                        case '2':
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const MyOrderScreen()));
                          break;
                        case '3':
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const NotificationScreen()));
                          break;
                        case '4':
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const InboxScreen()));
                          break;
                        case '5':
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const AboutUsScreen()));
                          break;
                        default:
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 20),
                      child: Stack(
                        alignment: Alignment.centerRight,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(right: 20),
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 12),
                            decoration: BoxDecoration(
                              color: AppColor.textfield,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  height: 50,
                                  width: 50,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppColor.placeholder,
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  alignment: Alignment.center,
                                  child: Image.asset(
                                    moreObj['image'].toString(),
                                    height: 25,
                                    width: 25,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Text(
                                    moreObj['name'],
                                    style: TextStyle(
                                        color: AppColor.primaryText,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),
                                if (countBase > 0)
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      countBase.toString(),
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                const SizedBox(width: 10),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColor.textfield,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Image.asset(
                              'assets/images/btn_next.png',
                              height: 15,
                              width: 15,
                              color: AppColor.primaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
