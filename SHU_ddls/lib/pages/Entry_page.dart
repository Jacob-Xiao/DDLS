import 'package:cutiecam_v1/components/bottom_nav_bar.dart';
import 'package:cutiecam_v1/const.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'Home_page.dart';
import 'profile_page.dart';
import 'MyPlan_page.dart';
import 'package:cutiecam_v1/login.dart';
import 'package:cutiecam_v1/signup.dart';
//import '/list.dart';

class EntryPage extends StatefulWidget {
  const EntryPage({Key? key}) : super(key: key);

  @override
  State<EntryPage> createState() => _EntryPageState();
}

class _EntryPageState extends State<EntryPage> {
  int _selectedIndex = 0;
  void navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = [
    HomePage(),
    MyplanPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      bottomNavigationBar: Container(
        height:
            80, // Set a fixed height for the bottom navigation bar container
        padding: EdgeInsets.symmetric(vertical: 0.1), // 添加垂直方向的内部填充
        decoration: BoxDecoration(
          color: Colors.white, // 可以设置装饰的背景颜色
          boxShadow: [
            BoxShadow(
              blurRadius: 5,
              color: Colors.black12,
              spreadRadius: 1,
            ),
          ],
        ),
        child: MyBottomNavBar(
          onTabChange: (index) => navigateBottomBar(index),
        ),
      ),
      body: _pages[_selectedIndex],
    );
  }
}
