import 'package:flutter/material.dart';

class Uihelper {
  static CustomButton({
    required VoidCallback callback,
    required String Buttonname,
  }) {
    return SizedBox(
      width: 350,
      height: 45,
      child: ElevatedButton(
        onPressed: () {
          callback();
        },
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        child: Text(
          Buttonname,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  static Customtext({
    required String text,
    required double height,
    Color? color,
    FontWeight? fontweight,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: height,
        color: color ?? Colors.black,
        fontWeight: fontweight,
      ),
    );
  }

  static Customcontainer({required TextEditingController controller}) {}
}

CustomContainer(TextEditingController controller) {
  return Container(
    height: 40,
    width: 40,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      color: Color(0xFF090909),
    ),
    child: TextField(
      controller: controller,
      decoration: InputDecoration(border: InputBorder.none),
    ),
  );
}
