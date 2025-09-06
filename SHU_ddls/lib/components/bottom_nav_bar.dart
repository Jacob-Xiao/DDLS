import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottomNavBar extends StatelessWidget {
  void Function(int)? onTabChange;
  MyBottomNavBar({
    super.key,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white, // 背景颜色
          borderRadius: BorderRadius.circular(20), // 边框圆角
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5), // 阴影颜色
              spreadRadius: 1,
              blurRadius: 5,
              offset: Offset(0, 3), // 阴影位置
            ),
          ],
        ),
        child: GNav(
            padding:
                EdgeInsets.symmetric(horizontal: 12, vertical: 0.1), // 内边距调整
            onTabChange: (value) => onTabChange!(value),
            color: const Color.fromARGB(255, 99, 126, 141), // 其他非活跃文本颜色保持不变
            activeColor: Colors.black, // 活跃文本颜色保持不变
            tabBackgroundColor: Color.fromARGB(255, 160, 160, 160), // 标签背景颜色
            tabs: [
              GButton(
                icon: Icons.home,
                text: 'Home',
                gap: 8, // 图标与文本的间隔
                textStyle: TextStyle(color: Colors.black), // "Home"文本颜色设置为黑色
              ),
              GButton(
                icon: Icons.map,
                text: 'My Plans',
                gap: 8, // 图标与文本的间隔
                textStyle: TextStyle(color: Colors.black), // "My Plans"文本颜色设置为黑色
              ),
              GButton(
                icon: Icons.man_4_outlined,
                text: 'Profile',
                gap: 8, // 图标与文本的间隔
                textStyle: TextStyle(color: Colors.black), // "Profile"文本颜色设置为黑色
              ),
            ]));
  }
}
