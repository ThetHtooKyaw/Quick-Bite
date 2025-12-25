import 'package:flutter/material.dart';
import 'package:food_delivery/classes/app_color.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:food_delivery/screens/tabs/more_tabs/my_order_screen.dart';
import 'package:food_delivery/shared/extras/dropdown_btn.dart';
import 'package:food_delivery/shared/extras/rounded_icon_btn.dart';

class MenuItemDetailScreen extends StatefulWidget {
  final Map menuItemsObj;
  const MenuItemDetailScreen({super.key, required this.menuItemsObj});

  @override
  State<MenuItemDetailScreen> createState() => _MenuItemDetailScreenState();
}

class _MenuItemDetailScreenState extends State<MenuItemDetailScreen> {
  int price = 15;
  int qty = 0;
  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Image.asset(
            widget.menuItemsObj['image'],
            height: media.width,
            width: media.width,
            fit: BoxFit.cover,
          ),
          Container(
            height: media.width,
            width: media.width,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black, Colors.transparent, Colors.black],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          buildItemDetailContainer(media),
          buildAppBar(context),
        ],
      ),
    );
  }

  Widget buildAppBar(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 35),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Image.asset(
                  'assets/images/btn_back.png',
                  height: 20,
                  width: 20,
                  color: AppColor.white,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const MyOrderScreen()));
                },
                icon: Image.asset(
                  'assets/images/shopping_cart.png',
                  height: 25,
                  width: 25,
                  color: AppColor.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildItemDetailContainer(Size media) {
    return SingleChildScrollView(
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Column(
            children: [
              SizedBox(height: media.width - 60),
              Container(
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 35),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.menuItemsObj['name'],
                            style: TextStyle(
                              color: AppColor.primaryText,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 8),
                          buildRattingAndPrice(),
                          const SizedBox(height: 15),
                          buildSubtitles('Description'),
                          const SizedBox(height: 8),
                          Text(
                            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Ornare leo non mollis id cursus. Eu euismod faucibus in leo malesuada",
                            style: TextStyle(
                              color: AppColor.secondaryText,
                              fontSize: 12,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Divider(
                              height: 1,
                              color: AppColor.secondaryText.withOpacity(0.4),
                            ),
                          ),
                          buildSubtitles('Customize your Order'),
                          const SizedBox(height: 20),
                          DropdownBtn(
                            option: const ['Small', 'Big'],
                            hintText: '- Select the size of portion -',
                            onChanged: (value) {},
                          ),
                          const SizedBox(height: 16),
                          DropdownBtn(
                            option: const ['Small', 'Big'],
                            hintText: '- Select the ingredients -',
                            onChanged: (value) {},
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              buildSubtitles('Number of Portions'),
                              const Spacer(),
                              buildIconBtn(
                                icon: '-',
                                onTap: () {
                                  if (qty >= 1) {
                                    qty--;
                                    setState(() {});
                                  }
                                },
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 2, horizontal: 16),
                                height: 25,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border:
                                        Border.all(color: AppColor.primary)),
                                child: Text(
                                  qty.toString(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColor.primary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              buildIconBtn(
                                icon: '+',
                                onTap: () {
                                  qty++;
                                  setState(() {});
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    buildTotalPriceContainer(media),
                  ],
                ),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(right: 4),
            height: media.width - 20,
            alignment: Alignment.bottomRight,
            child: InkWell(
              onTap: () {
                isFav = !isFav;
                setState(() {});
              },
              child: Image.asset(
                isFav
                    ? 'assets/images/favorites_btn_2.png'
                    : 'assets/images/favorites_btn.png',
                height: 70,
                width: 70,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Text buildSubtitles(String title) {
    return Text(
      title,
      style: TextStyle(
        color: AppColor.primaryText,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget buildRattingAndPrice() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IgnorePointer(
              ignoring: true,
              child: RatingBar.builder(
                initialRating: 4,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemSize: 20,
                itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
                itemBuilder: (context, _) => Icon(
                  Icons.star,
                  color: AppColor.primary,
                ),
                onRatingUpdate: (rating) {},
              ),
            ),
            const SizedBox(height: 4),
            Text(
              ' 4 Star Ratings',
              style: TextStyle(
                color: AppColor.primary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '\$${price.toStringAsFixed(2)}',
              style: TextStyle(
                color: AppColor.primaryText,
                fontSize: 30,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '/per Portion',
              style: TextStyle(
                color: AppColor.primaryText,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildIconBtn({
    required String icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 16),
        height: 25,
        decoration: BoxDecoration(
          color: AppColor.primary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          icon,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColor.white,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget buildTotalPriceContainer(Size media) {
    return SizedBox(
      height: 220,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Container(
            height: 160,
            width: media.width * 0.25,
            decoration: BoxDecoration(
              color: AppColor.primary,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(35),
                bottomRight: Radius.circular(35),
              ),
            ),
          ),
          Center(
            child: Stack(
              alignment: Alignment.centerRight,
              children: [
                Container(
                  margin: const EdgeInsets.only(
                      top: 8, bottom: 8, left: 10, right: 20),
                  height: 120,
                  width: media.width - 90,
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(35),
                      bottomLeft: Radius.circular(35),
                      topRight: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 7,
                          offset: Offset(0, 4))
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Total Price',
                        style: TextStyle(
                          color: AppColor.secondaryText,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Text(
                        '\$${price * qty}',
                        style: TextStyle(
                          color: AppColor.primaryText,
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 14),
                      SizedBox(
                        width: 180,
                        height: 35,
                        child: RoundedIconBtn(
                          text: 'Add to Cart',
                          icon: 'assets/images/shopping_add.png',
                          color: AppColor.primary,
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const MyOrderScreen()));
                          },
                        ),
                      )
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const MyOrderScreen()));
                  },
                  child: Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 4))
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Image.asset(
                      'assets/images/shopping_cart.png',
                      height: 22,
                      width: 22,
                      color: AppColor.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
