import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/screens/tabs/home_screen.dart';
import 'package:food_delivery/screens/tabs/menu_tabs/menu_screen.dart';
import 'package:food_delivery/screens/tabs/more_tabs/more_screen.dart';
import 'package:food_delivery/screens/tabs/offer_screen.dart';
import 'package:food_delivery/screens/tabs/profile_screen.dart';
import 'package:food_delivery/shared/extras/tab_btn.dart';

class MainTabScreen extends StatefulWidget {
  const MainTabScreen({super.key});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  int selectedTab = 2;
  PageStorageBucket storageBucket = PageStorageBucket();
  Widget selectedPageScreen = const HomeScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageStorage(bucket: storageBucket, child: selectedPageScreen),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      floatingActionButton: SizedBox(
        height: 65,
        width: 65,
        child: FloatingActionButton(
          onPressed: () {
            if (selectedTab != 2) {
              selectedTab = 2;
              selectedPageScreen = const HomeScreen();
            }
            if (mounted) {
              setState(() {});
            }
          },
          shape: const CircleBorder(),
          backgroundColor:
              selectedTab == 2 ? AppColor.primary : AppColor.placeholder,
          child: Image.asset(
            'assets/images/tab_home.png',
            height: 30,
            width: 30,
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: AppColor.white,
        surfaceTintColor: AppColor.white,
        shadowColor: Colors.black,
        elevation: 1,
        notchMargin: 18,
        height: 84,
        shape: const CircularNotchedRectangle(),
        child: SafeArea(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,
            children: [
              TabBtn(
                icon: 'assets/images/tab_menu.png',
                title: 'Menu',
                isSelected: selectedTab == 0,
                onTap: () {
                  if (selectedTab != 0) {
                    selectedTab = 0;
                    selectedPageScreen = const MenuScreen();
                  }
                  if (mounted) {
                    setState(() {});
                  }
                },
              ),
              TabBtn(
                icon: 'assets/images/tab_offer.png',
                title: 'Offers',
                isSelected: selectedTab == 1,
                onTap: () {
                  if (selectedTab != 1) {
                    selectedTab = 1;
                    selectedPageScreen = const OfferScreen();
                  }
                  if (mounted) {
                    setState(() {});
                  }
                },
              ),
              const SizedBox(height: 40, width: 40),
              TabBtn(
                icon: 'assets/images/tab_profile.png',
                title: 'Profile',
                isSelected: selectedTab == 3,
                onTap: () {
                  if (selectedTab != 3) {
                    selectedTab = 3;
                    selectedPageScreen = const ProfileScreen();
                  }
                  if (mounted) {
                    setState(() {});
                  }
                },
              ),
              TabBtn(
                icon: 'assets/images/tab_more.png',
                title: 'More',
                isSelected: selectedTab == 4,
                onTap: () {
                  if (selectedTab != 4) {
                    selectedTab = 4;
                    selectedPageScreen = const MoreScreen();
                  }
                  if (mounted) {
                    setState(() {});
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
