import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/shared/extras/tab_title_btn.dart';

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  List inboxArray = [
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
    {
      "title": "MealMonkey Promotions",
      "detail":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
      "date": "6th July",
      "isFav": false,
    },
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
                child: TabTitleBtn(title: 'Notifications'),
              ),
              const SizedBox(height: 20),
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: inboxArray.length,
                separatorBuilder: ((context, index) => Divider(
                      height: 1,
                      color: AppColor.secondaryText.withOpacity(0.4),
                    )),
                itemBuilder: (context, index) {
                  var inboxObj = inboxArray[index] as Map? ?? {};

                  return buildListViewItems(index, inboxObj);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildListViewItems(int index, Map<dynamic, dynamic> inboxObj) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: index % 4 != 1 ? Colors.transparent : AppColor.textfield,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 6),
              height: 10,
              width: 10,
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    inboxObj['title'],
                    style: TextStyle(
                        color: AppColor.primaryText,
                        fontSize: 14,
                        fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    inboxObj['detail'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style:
                        TextStyle(color: AppColor.secondaryText, fontSize: 12),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  inboxObj['date'],
                  style: TextStyle(color: AppColor.secondaryText, fontSize: 12),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 25,
                  width: 25,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      setState(() {
                        inboxObj['isFav'] = !(inboxObj['isFav'] as bool);
                      });
                    },
                    icon: Icon(
                      inboxObj['isFav'] == true
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      size: 25,
                      color: AppColor.primary,
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
