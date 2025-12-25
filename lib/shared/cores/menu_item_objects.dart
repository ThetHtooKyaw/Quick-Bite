import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';

class MenuItemObjects extends StatelessWidget {
  final Map menuItemsObj;
  final VoidCallback onTap;
  const MenuItemObjects(
      {super.key, required this.menuItemsObj, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      child: InkWell(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            Image.asset(
              menuItemsObj['image'].toString(),
              height: 200,
              width: double.maxFinite,
              fit: BoxFit.cover,
            ),
            Container(
              height: 200,
              width: double.maxFinite,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12, width: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        menuItemsObj['name'],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: AppColor.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(
                            'assets/images/rate.png',
                            width: 10,
                            height: 10,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            menuItemsObj['rate'],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: AppColor.primary, fontSize: 12),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "(${menuItemsObj['rating']} Rattings)",
                            textAlign: TextAlign.center,
                            style:
                                TextStyle(color: AppColor.white, fontSize: 12),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            menuItemsObj['type'],
                            textAlign: TextAlign.center,
                            style:
                                TextStyle(color: AppColor.white, fontSize: 12),
                          ),
                          Text(
                            ' . ',
                            textAlign: TextAlign.center,
                            style:
                                TextStyle(color: AppColor.white, fontSize: 12),
                          ),
                          Text(
                            menuItemsObj['food_type'],
                            textAlign: TextAlign.center,
                            style:
                                TextStyle(color: AppColor.white, fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
