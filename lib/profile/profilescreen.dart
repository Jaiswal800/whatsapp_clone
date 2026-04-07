import 'package:flu_project/screen/homescreen/home_screen.dart';
import 'package:flu_project/screen/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Profilescreen extends StatelessWidget {
  const Profilescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 150),
            Uihelper.Customtext(
              text: "Set up your profile",
              height: 20,
              fontweight: FontWeight.w800,
              color: Colors.green,
            ),
            SizedBox(height: 20),
            Uihelper.Customtext(
              text: "Add a profile photo and name. This is how ",
              height: 14,
            ),
            Uihelper.Customtext(
              text: "your contacts will see you on WhatsApp.",
              height: 14,
            ),
            SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey[300],
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            SizedBox(height: 20),
            Uihelper.Customtext(text: "Your Name", height: 14),
            SizedBox(height: 10),
            SizedBox(
              width: 200,
              child: TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter your name',
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: Uihelper.CustomButton(
        callback: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HomeScreen()),
          );
        },
        Buttonname: 'next',
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
