import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/main_navigation/main_tab_screen.dart';
import 'package:food_delivery/shared/extras/rounded_btn.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  PageController controller = PageController();
  int selectedPage = 0;
  List pageArray = [
    {
      "title": "Find Food You Love",
      "subtitle":
          "Discover the best foods from over 1,000\nrestaurants and fast delivery to your\ndoorstep",
      "image": "assets/images/on_boarding_1.png",
    },
    {
      "title": "Fast Delivery",
      "subtitle": "Fast food delivery to your home, office\n wherever you are",
      "image": "assets/images/on_boarding_2.png",
    },
    {
      "title": "Live Tracking",
      "subtitle":
          "Real time tracking of your food on the app\nonce you placed the order",
      "image": "assets/images/on_boarding_3.png",
    },
  ];

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      setState(() {
        selectedPage = controller.page?.round() ?? 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: controller,
            itemCount: pageArray.length,
            itemBuilder: (context, index) {
              var pages = pageArray[index] as Map? ?? {};
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: media.width,
                    width: media.width,
                    alignment: Alignment.center,
                    child: Image.asset(
                      pages['image'].toString(),
                      width: media.width * 0.65,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: media.width * 0.2),
                  Text(
                    pages['title'],
                    style: TextStyle(
                      color: AppColor.primaryText,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: media.width * 0.05),
                  Text(
                    pages['subtitle'],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColor.primaryText,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: media.width * 0.2),
                ],
              );
            },
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: media.height * 0.6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: pageArray.map((page) {
                  int index = pageArray.indexOf(page);
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 6,
                    width: 6,
                    decoration: BoxDecoration(
                      color: index == selectedPage
                          ? AppColor.primary
                          : AppColor.placeholder,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: media.height * 0.24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: RoundedBtn(
                  text: 'Next',
                  onPressed: () {
                    if (selectedPage >= 2) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const MainTabScreen()));
                    } else {
                      setState(() {
                        selectedPage = selectedPage + 1;
                        controller.animateToPage(selectedPage,
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeIn);
                      });
                    }
                  },
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
