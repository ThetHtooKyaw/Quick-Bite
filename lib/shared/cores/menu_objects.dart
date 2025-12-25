import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';

class MenuObjects extends StatelessWidget {
  final Map menuObj;
  final double width;
  final VoidCallback onTap;
  const MenuObjects({
    super.key,
    required this.menuObj,
    required this.width,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8, bottom: 8, right: 20),
            height: 90,
            width: width,
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(25),
                bottomLeft: Radius.circular(25),
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black12, blurRadius: 7, offset: Offset(0, 4))
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                menuObj['image'].toString(),
                height: 80,
                width: 80,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    menuObj['name'],
                    style: TextStyle(
                      color: AppColor.primaryText,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${menuObj['items_count']} items',
                    style: TextStyle(
                      color: AppColor.secondaryText,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            height: 35,
            width: 35,
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black12, blurRadius: 4, offset: Offset(0, 4))
              ],
            ),
            alignment: Alignment.center,
            child: Image.asset(
              'assets/images/btn_next.png',
              height: 16,
              width: 16,
            ),
          ),
        ],
      ),
    );
  }
}
