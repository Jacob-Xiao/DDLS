import 'package:flutter/material.dart';


class LogoutWidget extends StatelessWidget {
  const LogoutWidget({
    Key? key,
    this.onTap,
    // required this.route,
  }): super(key: key);

  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {    
    return GestureDetector(
      onTap: this.onTap,
      child:Container(
        height: 40.0,
        decoration:  BoxDecoration(
          border: Border(
            //下面的分割线 width 这个参数应该是控制分割线高度的
            bottom: Divider.createBorderSide(context, color: Color(0xFFEEEEEE),width: 2)
          )
        ),
        child:Center(
          child: Text(
            "退出登录", 
            style: TextStyle(color: Color.fromARGB(255, 239, 58, 58), fontSize: 16.0), // 新文本样式
          ),
        ),
      ),
    );
  }
}



