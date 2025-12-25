import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/tabs/menu_tabs/menu_item_screen.dart';
import 'package:food_delivery/shared/cores/menu_objects.dart';
import 'package:food_delivery/shared/extras/tab_titles.dart';

import '../../../shared/extras/rounded_textfield.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final TextEditingController txtSearch = TextEditingController();

  List menuArray = [
    {
      "name": "Food",
      "image": "assets/images/menu_1.png",
      "items_count": "120",
    },
    {
      "name": "Beverages",
      "image": "assets/images/menu_2.png",
      "items_count": "220",
    },
    {
      "name": "Desserts",
      "image": "assets/images/menu_3.png",
      "items_count": "155",
    },
    {
      "name": "Promotions",
      "image": "assets/images/menu_4.png",
      "items_count": "25",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        alignment: Alignment.centerLeft,
        children: [
          buildLeftBgContainer(media),
          SingleChildScrollView(
              child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              children: [
                const SizedBox(height: 46),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: TabTitles(title: "Menu"),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: RoundedTextfield(
                    controller: txtSearch,
                    keyboardType: TextInputType.text,
                    hintText: 'Search Food',
                    prefixIcon: Container(
                      width: 30,
                      alignment: Alignment.center,
                      child: Image.asset(
                        'assets/images/search.png',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  padding:
                      const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                  itemCount: menuArray.length,
                  itemBuilder: (context, index) {
                    var menuObj = menuArray[index] as Map? ?? {};

                    return MenuObjects(
                      menuObj: menuObj,
                      width: media.width - 100,
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    MenuItemScreen(menuObj: menuObj)));
                      },
                    );
                  },
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget buildLeftBgContainer(Size media) {
    return Container(
      margin: const EdgeInsets.only(top: 195),
      height: media.height * 0.6,
      width: media.width * 0.28,
      decoration: BoxDecoration(
        color: AppColor.primary,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),
    );
  }
}
