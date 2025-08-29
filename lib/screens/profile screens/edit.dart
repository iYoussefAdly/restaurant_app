import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.red,
            ),
          ),
          title: Text(
            'Profile',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 16),
            Stack(
              alignment: Alignment.center,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: CircleAvatar(
                    radius: 80, // Size of the circle
                    backgroundImage: AssetImage('assets/Ellipse2.png'),
                    // Optional
                  ),
                ),
                Positioned(
                  left: 130,
                  bottom: 0,
                  child: FloatingActionButton(
                    mini: true,
                    onPressed: () => print('Edit pressed'),
                    backgroundColor: Color(0xFFFEDACD), // Semi-transparent ,
                    shape: CircleBorder(),

                    child: Icon(Icons.edit, size: 20, color: Colors.red),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16.0),
                width: 400,
                child: Column(
                  children: [
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                      ),
                      // onSaved: (){},
                      validator: (value) {
                        if (value == null || value.trim().length < 4) {
                          return 'please enter at least 4 chars';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                      ),
                      // onSaved: (){},
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty ||
                            !value.contains('@')) {
                          return 'please enter a vaild email address';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                      ),
                      // onSaved: (){},
                      validator: (value) {
                        if (value == null ||
                            value.trim().length < 11 ||
                            value.trim().length > 11) {
                          return 'please enter valid phone number';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 100.0),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: Size(400, 50),
                ),
                child: Text(
                  'Save Modification',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}