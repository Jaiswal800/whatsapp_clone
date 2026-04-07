import 'package:flu_project/profile/profilescreen.dart';
import 'package:flu_project/screen/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Otpscreen extends StatelessWidget {
  final String phonenumber;

  Otpscreen({super.key, required this.phonenumber});

  TextEditingController otp1Controller = TextEditingController();
  TextEditingController otp2Controller = TextEditingController();
  TextEditingController otp3Controller = TextEditingController();
  TextEditingController otp4Controller = TextEditingController();
  TextEditingController otp5Controller = TextEditingController();
  TextEditingController otp6Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 150),
            Uihelper.Customtext(
              text: "Veryfying Your Number ",
              height: 20,
              fontweight: FontWeight.w800,
              color: Colors.green,
            ),
            SizedBox(height: 20),
            Uihelper.Customtext(
              text: "You Have Try to Register  +91 $phonenumber",
              height: 14,
            ),
            Uihelper.Customtext(
              text: "recently. Wait before requesting sms or a call ",
              height: 14,
            ),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Uihelper.Customtext(text: "With your code ? ", height: 14),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Uihelper.Customtext(
                      text: "Wrong Number ?",
                      height: 14,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: Uihelper.CustomButton(
        callback: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Profilescreen()),
          );
        },
        Buttonname: 'next',
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
