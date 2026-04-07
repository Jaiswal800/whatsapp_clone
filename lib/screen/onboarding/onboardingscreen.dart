import 'package:flu_project/screen/login/login_screen.dart';
import 'package:flu_project/screen/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Onboardingscreen extends StatelessWidget {
  const Onboardingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/image 1.png"),
            SizedBox(height: 20),
            Uihelper.Customtext(
              text: "    Welcome to WhatsApp",
              height: 20,
              fontweight: FontWeight.w600,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Uihelper.Customtext(text: "Read our ", height: 14),
                Uihelper.Customtext(
                  text: "Privacy Policy. ",
                  height: 14,
                  color: Colors.blue,
                ),
                Uihelper.Customtext(
                  text: "Tap “Agree and continue” ",
                  height: 14,
                ),
              ],
            ),
            Uihelper.Customtext(text: " to accept the ", height: 14),
            Uihelper.Customtext(
              text: "Teams of Service. ",
              height: 14,
              color: Colors.blue,
            ),
          ],
        ),
      ),

      floatingActionButton: Uihelper.CustomButton(
        
        callback: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
          );
        },

        Buttonname: "AGREE AND CONTINUE",

        
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
