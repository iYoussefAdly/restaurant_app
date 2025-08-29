import 'package:flutter/material.dart';
import 'package:restaurant_app/screens/profile%20screens/more.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      foregroundColor: Colors.black,
      title: Row(
        children: [
          Image.asset('assets/logo.png', height: 24),
          const SizedBox(width: 8),
          Text('foodie', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const More()),
              );
            },
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/Ellipse.png'),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}