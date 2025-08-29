import 'package:flutter/material.dart';
import 'package:restaurant_app/screens/profile%20screens/edit.dart';

class More extends StatelessWidget {
  const More({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.list),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/logo.png',
                height: 40,
              ),
              const SizedBox(width: 8),
              Text(
                'foodie',
                style: TextStyle(
                  color: Color(0xFFE04324),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: Image.asset(
                'assets/Ellipse.png',
                height: 28,
              ),
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 16),
            Align(
              alignment: Alignment.center,
              child: CircleAvatar(
                radius: 40, // Size of the circle
                backgroundImage: AssetImage('assets/Ellipse2.png'),
                // Optional
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Polla',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: Container(
                width: 400,
                child: Column(
                  children: [
                    ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ProfileScreen()),
                        );
                      },
                      leading: Icon(
                        Icons.person,
                        color: Colors.red,
                      ),
                      title: Text(
                        'My Account',
                      ),
                      trailing: Icon(
                        Icons.arrow_back_ios,
                      ),
                    ),
                    ListTile(
                      onTap: () {},
                      leading: Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                      title: Text(
                        'Favorites',
                      ),
                      trailing: Icon(
                        Icons.arrow_back_ios,
                      ),
                    ),
                    SizedBox(height: 16),
                    ListTile(
                      onTap: () {},
                      leading: Icon(
                        Icons.location_on,
                        color: Colors.blue,
                      ),
                      title: Text(
                        'Saved Addresses',
                      ),
                      trailing: Icon(
                        Icons.arrow_back_ios,
                      ),
                    ),
                    ListTile(
                      onTap: () {},
                      leading: Icon(
                        Icons.payment,
                        color: const Color.fromARGB(255, 129, 184, 230),
                      ),
                      title: Text(
                        'Payment Method',
                      ),
                      trailing: Icon(
                        Icons.arrow_back_ios,
                      ),
                    ),
                    SizedBox(height: 16),
                    ListTile(
                      onTap: () {},
                      leading: Icon(
                        Icons.language,
                        color: Colors.amber,
                      ),
                      title: Text(
                        'Language',
                      ),
                      trailing: Icon(
                        Icons.arrow_back_ios,
                      ),
                    ),
                    ListTile(
                      onTap: () {},
                      leading: Icon(
                        Icons.book,
                        color: const Color.fromARGB(255, 129, 184, 230),
                      ),
                      title: Text(
                        'Terms of Use',
                      ),
                      trailing: Icon(
                        Icons.arrow_back_ios,
                      ),
                    ),
                    ListTile(
                      onTap: () {},
                      leading: Icon(
                        Icons.privacy_tip_outlined,
                        color: const Color.fromARGB(255, 75, 21, 175),
                      ),
                      title: Text(
                        'Privacy Policy',
                      ),
                      trailing: Icon(
                        Icons.arrow_back_ios,
                      ),
                    ),
                    SizedBox(height: 30),
                    ListTile(
                      onTap: () {},
                      leading: Icon(
                        Icons.exit_to_app,
                        color: Colors.redAccent,
                      ),
                      title: Text(
                        'Sign Out',
                        style: TextStyle(color: Colors.redAccent),
                      ),
                      trailing: Icon(
                        Icons.arrow_back_ios,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}