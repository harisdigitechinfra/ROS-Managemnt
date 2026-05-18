import 'package:flutter/material.dart';
import 'package:flutter_application_2/foodderails.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedAddress = "231-B, P.E.C.H.S";

  int currentIndex = 0;
  int selectedCategory = 2;

  final List<String> categories = [
    "Vegetables",
    "Sweets",
    "Chat",
    "Mutton",
    "Beef",
  ];

  final List<String> categoryImages = [
    "assets/biryani.png",
    "assets/sweets.png",
    "assets/chicken.png",
    "assets/mutton.png",
    "assets/beef.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 10),

              // TOP BAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Container(
                    width: 42,
                    height: 42,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),

                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Image.asset(
                        'assets/menu.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  Column(
                    children: [
                      const Text(
                        "Deliver to",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),

                      Row(
                        children: [
                          Text(
                            selectedAddress,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),

                          const Icon(Icons.keyboard_arrow_down_rounded),
                        ],
                      ),
                    ],
                  ),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),

                    child: Image.asset(
                      "assets/drawerimage.png",
                      width: 45,
                      height: 45,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // GOOD AFTERNOON
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Color(0xffFE724D), Color(0xffFFC529)],
                ).createShader(bounds),

                child: const Text(
                  "Good Afternoon!",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // SEARCH BAR
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),

                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 4),
                  ],
                ),

                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search dishes, food",

                    hintStyle: TextStyle(color: Colors.grey.shade400),

                    prefixIcon: Icon(Icons.search, color: Colors.grey.shade400),

                    border: InputBorder.none,

                    contentPadding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // CATEGORIES
              SizedBox(
                height: 95,

                child: ListView.builder(
                  scrollDirection: Axis.horizontal,

                  itemCount: categories.length,

                  itemBuilder: (context, index) {
                    bool isSelected = selectedCategory == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = index;
                        });
                      },

                      child: Padding(
                        padding: const EdgeInsets.only(right: 16),

                        child: Column(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),

                              width: 62,
                              height: 62,

                              decoration: BoxDecoration(
                                shape: BoxShape.circle,

                                color: isSelected
                                    ? const Color(0xff8BC34A)
                                    : Colors.white,

                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 6,
                                  ),
                                ],
                              ),

                              child: Padding(
                                padding: const EdgeInsets.all(12),

                                child: Image.asset(
                                  categoryImages[index],
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              categories[index],

                              style: TextStyle(
                                fontSize: 12,

                                color: isSelected ? Colors.black : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 18),

              // SPECIAL OFFER TITLE
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  const Text(
                    "Special Offers",

                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  TextButton(
                    onPressed: () {},

                    child: const Text(
                      "View All",

                      style: TextStyle(color: Color(0xffFE724D)),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // SPECIAL OFFER CARD
              Container(
                height: 170,

                decoration: BoxDecoration(
                  color: const Color(0xffFF6B57),
                  borderRadius: BorderRadius.circular(24),
                ),

                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            const Row(
                              children: [
                                Icon(Icons.star, color: Colors.amber, size: 16),

                                SizedBox(width: 4),

                                Text(
                                  "4.5",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),

                            const Text(
                              "Zinger Burger",

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 4),

                            const Text(
                              "PKR 2200",

                              style: TextStyle(color: Colors.white70),
                            ),

                            const SizedBox(height: 12),

                            SizedBox(
                              height: 40,

                              child: ElevatedButton(
                                onPressed: () {},

                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,

                                  elevation: 0,

                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 22,
                                  ),

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),

                                child: const Text(
                                  "Buy Now",

                                  style: TextStyle(
                                    color: Color(0xffFF6B57),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(right: 14),

                      child: CircleAvatar(
                        radius: 48,
                        backgroundColor: Colors.orange.shade200,

                        backgroundImage: const AssetImage("assets/chicken.png"),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // POPULAR ITEMS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  const Text(
                    "Popular Items",

                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Fooddetails()),
                      );
                    },

                    child: const Text(
                      "View All",

                      style: TextStyle(color: Color(0xffFE724D)),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // GRID
              GridView.builder(
                shrinkWrap: true,

                physics: const NeverScrollableScrollPhysics(),

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,

                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,

                  childAspectRatio: 0.72,
                ),

                itemCount: 2,

                itemBuilder: (context, index) {
                  List data = [
                    {"title": "Beef Nihari", "image": "assets/nihari.png"},

                    {"title": "Chicken Biryani", "image": "assets/biryani.png"},
                  ];

                  return popularCard(
                    data[index]['title'],
                    data[index]['image'],
                  );
                },
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color: const Color(0xff1E1E1E),
          borderRadius: BorderRadius.circular(30),
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),

          child: BottomNavigationBar(
            currentIndex: currentIndex,

            onTap: (value) {
              setState(() {
                currentIndex = value;
              });
            },

            type: BottomNavigationBarType.fixed,

            backgroundColor: const Color(0xff1E1E1E),

            selectedItemColor: const Color(0xffFE724D),

            unselectedItemColor: Colors.white54,

            showSelectedLabels: false,
            showUnselectedLabels: false,

            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),

              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_bag_outlined),
                label: '',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.favorite_border),
                label: '',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.notifications_none),
                label: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// POPULAR CARD

Widget popularCard(String title, String image) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),

      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
    ),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),

              child: Image.asset(
                image,
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Positioned(
              top: 10,
              left: 10,

              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Text(
                  "PKR 800",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ),

            const Positioned(
              top: 10,
              right: 10,

              child: CircleAvatar(
                radius: 14,
                backgroundColor: Colors.white,

                child: Icon(Icons.favorite_border, color: Colors.red, size: 16),
              ),
            ),
          ],
        ),

        Padding(
          padding: const EdgeInsets.all(10),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 16),

                  SizedBox(width: 4),

                  Text("4.9", style: TextStyle(fontSize: 12)),
                ],
              ),

              const SizedBox(height: 6),

              Text(
                title,

                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
