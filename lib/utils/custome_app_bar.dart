import 'package:flutter/material.dart';

class CustomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    Widget buildAuthButtuon(String title, VoidCallback onTap, {Color? color}) {
      return InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Color.fromARGB(255, 79, 216, 236)),
            color: color,
          ),
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    return Material(
      elevation: 10,
      child: Container(
        // height: 100,
        padding: EdgeInsets.only(left: 20, right: 20, top: 50, bottom: 20),
        color: Color.fromARGB(255, 28, 52, 56),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.menu, color: Colors.white, size: 25),
            Image.asset('assets/images/logo_with_name.png', width: 100),
            buildAuthButtuon("Sign In", () {}),
            buildAuthButtuon(
              "Register",
              () {},
              color: Color.fromARGB(255, 79, 216, 236),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight * 1.5);
}
