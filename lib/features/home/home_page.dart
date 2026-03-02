import 'package:auto_swift_1/core/components/custom_container.dart';
import 'package:auto_swift_1/core/components/custom_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(toolbarHeight: 0, backgroundColor: Colors.white),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/logo/art_work.jpg'),
                ),
                CustomText(
                  text: 'Sudan , London',
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
                Icon(CupertinoIcons.circle_grid_3x3),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                CustomText(
                  text: 'Hello, ',
                  fontSize: 40,
                  color: Colors.grey.shade400,
                ),
                CustomText(text: 'Welcome ', fontSize: 40),
              ],
            ),
            CustomText(
              text: 'Choose Your Ideal Car',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
            SizedBox(height: 20),
            Row(
              children: List.generate((10), (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                  child: CustomContainer(
                    color: Colors.black,
                    
                    child: CustomText(text: 'BMW', color: Colors.white),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
