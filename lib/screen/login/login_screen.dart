import 'package:flutter/material.dart';
import 'package:flu_project/OTP/otpscreen.dart';
import 'package:flu_project/screen/widgets/uihelper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller ko yahan declare karo taaki value nikal sako
  final TextEditingController phoneController = TextEditingController();
  String selectedCountry = "India";

  List<String> countryList = [
    "India",
    "United States",
    "United Kingdom",
    "Australia",
    "Canada",
    "Germany",
    "France",
    "Italy",
    "Spain",
    "Brazil",
    "Mexico",
    "Japan",
    "China",
    "Russia",
    "South Africa",
  ];

  // Login function ko build method se bahar rakha hai
  void login(String phonenumber) {
    if (phonenumber.length == 10) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Otpscreen(phonenumber: phonenumber)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a valid 10-digit phone number"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 80),
            const Center(
              child: Text(
                "Enter your phone number",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF07C751),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "WhatsApp will need to verify your phone number. Carrier charges may apply.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.black87),
            ),
            const Text(
              "What’s my number?",
              style: TextStyle(fontSize: 15, color: Color(0xFF3AA3C2)),
            ),
            const SizedBox(height: 30),

            // Dropdown Fix: setState sahi se lagaya hai
            DropdownButtonFormField<String>(
              value: selectedCountry,
              items:
                  countryList.map((String country) {
                    return DropdownMenuItem<String>(
                      value: country,
                      child: Text(country),
                    );
                  }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedCountry = newValue!;
                });
              },
              decoration: const InputDecoration(
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF06BC2D)),
                ),
              ),
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                const SizedBox(
                  width: 50,
                  child: TextField(
                    readOnly: true, // +91 change nahi hoga manual
                    decoration: InputDecoration(
                      hintText: "+91",
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF06BC2D)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Phone number",
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF06BC2D)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      floatingActionButton: Uihelper.CustomButton(
        callback: () {
          login(phoneController.text);
        },
        Buttonname: "NEXT",
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
