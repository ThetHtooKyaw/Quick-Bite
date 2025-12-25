import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';

class PopularRestaurantsObjects extends StatelessWidget {
  final Map pObj;
  final VoidCallback onTap;
  const PopularRestaurantsObjects(
      {super.key, required this.pObj, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              pObj['image'].toString(),
              width: double.maxFinite,
              height: 200,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 12, width: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pObj['name'],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: AppColor.primaryText,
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
                        pObj['rate'],
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColor.primary, fontSize: 12),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "(${pObj['rating']} Rattings)",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: AppColor.secondaryText, fontSize: 12),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        pObj['type'],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: AppColor.secondaryText, fontSize: 12),
                      ),
                      Text(
                        ' . ',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: AppColor.secondaryText, fontSize: 12),
                      ),
                      Text(
                        pObj['food_type'],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: AppColor.secondaryText, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
