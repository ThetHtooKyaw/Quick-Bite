import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:food_delivery/shared/cores/category_objects.dart';
import 'package:food_delivery/shared/cores/most_popular_objects.dart';
import 'package:food_delivery/shared/cores/popular_restaurants_objects.dart';
import 'package:food_delivery/shared/cores/recent_items_objects.dart';
import 'package:food_delivery/shared/extras/rounded_textfield.dart';
import 'package:food_delivery/shared/extras/tab_titles.dart';
import 'package:food_delivery/shared/extras/view_all_titles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController txtSearch = TextEditingController();

  List categoryArray = [
    {"image": "assets/images/category_offer.png", "name": "Offers"},
    {"image": "assets/images/category_2.png", "name": "Sri Lankan"},
    {"image": "assets/images/category_3.png", "name": "Italian"},
    {"image": "assets/images/category_4.png", "name": "Indian"},
  ];

  List popularArray = [
    {
      "image": "assets/images/res_1.png",
      "name": "Minute by tuk tuk",
      "rate": "4.9",
      "rating": "124",
      "type": "Cafa",
      "food_type": "Western Food"
    },
    {
      "image": "assets/images/res_2.png",
      "name": "Café de Noir",
      "rate": "4.9",
      "rating": "124",
      "type": "Cafa",
      "food_type": "Western Food"
    },
    {
      "image": "assets/images/res_3.png",
      "name": "Bakes by Tella",
      "rate": "4.9",
      "rating": "124",
      "type": "Cafa",
      "food_type": "Western Food"
    },
  ];

  List mostPopularArray = [
    {
      "image": "assets/images/m_res_1.png",
      "name": "Minute by tuk tuk",
      "rate": "4.9",
      "rating": "124",
      "type": "Cafa",
      "food_type": "Western Food"
    },
    {
      "image": "assets/images/m_res_2.png",
      "name": "Café de Noir",
      "rate": "4.9",
      "rating": "124",
      "type": "Cafa",
      "food_type": "Western Food"
    },
  ];

  List recentArray = [
    {
      "image": "assets/images/item_1.png",
      "name": "Mulberry Pizza by Josh",
      "rate": "4.9",
      "rating": "124",
      "type": "Cafa",
      "food_type": "Western Food"
    },
    {
      "image": "assets/images/item_2.png",
      "name": "Barita",
      "rate": "4.9",
      "rating": "124",
      "type": "Cafa",
      "food_type": "Western Food"
    },
    {
      "image": "assets/images/item_3.png",
      "name": "Pizza Rush Hour",
      "rate": "4.9",
      "rating": "124",
      "type": "Cafa",
      "food_type": "Western Food"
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
                child: TabTitles(
                    title: "Good morning Tony!"),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: buildUserLocation(),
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
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  itemCount: categoryArray.length,
                  itemBuilder: (context, index) {
                    var cObj = categoryArray[index];

                    return CategoryObjects(
                      cObj: cObj,
                      onTap: () {},
                    );
                  },
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ViewAllTitles(
                  title: "Popular Restaurants",
                  onView: () {},
                ),
              ),
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: popularArray.length,
                itemBuilder: (context, index) {
                  var pObj = popularArray[index];

                  return PopularRestaurantsObjects(
                    pObj: pObj,
                    onTap: () {},
                  );
                },
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ViewAllTitles(
                  title: "Most Popular",
                  onView: () {},
                ),
              ),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  itemCount: mostPopularArray.length,
                  itemBuilder: (context, index) {
                    var mObj = mostPopularArray[index];

                    return MostPopularObjects(
                      mObj: mObj,
                      onTap: () {},
                    );
                  },
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ViewAllTitles(
                  title: "Recent Items",
                  onView: () {},
                ),
              ),
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: recentArray.length,
                itemBuilder: (context, index) {
                  var rObj = recentArray[index];

                  return RecentItemsObjects(
                    rObj: rObj,
                    onTap: () {},
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildUserLocation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Delivering to",
          style: TextStyle(color: AppColor.secondaryText, fontSize: 12),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Current Location",
              style: TextStyle(
                  color: AppColor.primaryText,
                  fontSize: 16,
                  fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 25),
            Image.asset(
              'assets/images/dropdown.png',
              height: 12,
              width: 12,
            ),
          ],
        )
      ],
    );
  }
}
