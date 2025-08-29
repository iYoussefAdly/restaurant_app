import 'package:flutter/material.dart';
import 'package:restaurant_app/screens/food%20order%20screens/page1.dart';
import 'package:restaurant_app/screens/table%20reservation%20screen/table_reservation_screen.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          // Banner
          Container(
            margin: EdgeInsets.symmetric(vertical: 16),
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage('assets/banner.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 20,
                  left: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Special Offer\nfor March',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          height: 1.3,
                        ),
                      ),
                      SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text('Buy Now'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Search Bar
          TextField(
            decoration: InputDecoration(
              hintText: 'Search for food, restaurants...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.grey.shade100,
            ),
          ),

          SizedBox(height: 20),

          // Best Offers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Best Offers',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 6),
                  Icon(Icons.local_fire_department, color: Colors.orange),
                ],
              ),
              Text('See all', style: TextStyle(color: Colors.orange)),
            ],
          ),

          SizedBox(height: 12),

          // Cards أفقيًا
          SizedBox(
            height: 210,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                offerCard(
                  context,
                  'Food 1',
                  'Some Details',
                  '310',
                  'assets/food1.png',
                ),
                offerCard(
                  context,
                  'Food 2',
                  'Some Details',
                  '285',
                  'assets/food2.png',
                ),
                offerCard(
                  context,
                  'Food 3',
                  'More Info',
                  '295',
                  'assets/food3.webp',
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
       onTap: (index) async {
  if (index == 3) {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TableReservation()),
    );
    // After returning, reset the selected index to 0 (Home)
    setState(() {
      _currentIndex = 0;
    });
  } else {
    setState(() {
      _currentIndex = index;
    });
  }
},
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.money), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.table_bar), label: 'Reservation'),
        ],
      ),
    );
  }

  Widget offerCard(
    BuildContext context,
    String title,
    String subtitle,
    String price,
    String imagePath,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Page1(
              title: title,
              price: price,
              imagePath: imagePath,
              subtitle: subtitle,
            ),
          ),
        );
      },
      child: Container(
        width: 140,
        margin: EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 5,
              color: Colors.grey,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                imagePath,
                height: 100,
                width: 140,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  SizedBox(height: 6),
                  Text('Rs $price', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
