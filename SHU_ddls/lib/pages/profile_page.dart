import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../models/select_text_item.dart';
import '../models/Profile_edit_widget.dart';
import '../models/GlobalData.dart';
import '../models/Code_edit_widget.dart';
import '../pages/sub_pages_profile/Cache_page.dart';
import '../pages/sub_pages_profile/Information_page.dart';
import '../pages/sub_pages_profile/Reporting_page.dart';
import '../main.dart';
import '../models/Logout_widget.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:cutiecam_v1/config.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String? userPhone = '加载中...';

  @override
  void initState() {
    super.initState();
    _fetchUserPhone();
  }

  void _fetchUserPhone() {
    String? phone = GlobalData().getUserPhone();
    if (phone != null) {
      setState(() {
        userPhone = phone;
      });
    } else {
      setState(() {
        userPhone = '未能加载手机号';
      });
    }
  }

  void _showChangePasswordDialog(BuildContext context, String? userId) {
    final TextEditingController newPasswordController = TextEditingController();
    final TextEditingController confirmNewPasswordController =
        TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('修改密码'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(
              controller: newPasswordController,
              decoration: InputDecoration(labelText: '新密码'),
              obscureText: true,
            ),
            TextField(
              controller: confirmNewPasswordController,
              decoration: InputDecoration(labelText: '确认新密码'),
              obscureText: true,
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            child: Text('取消'),
            onPressed: () {
              Navigator.of(ctx).pop();
            },
          ),
          TextButton(
            child: Text('确定'),
            onPressed: () async {
              if (newPasswordController.text ==
                  confirmNewPasswordController.text) {
                final response = await http.post(
                  Uri.parse('${AppConfig.baseURL}/change_password'),
                  headers: {'Content-Type': 'application/json'},
                  body: jsonEncode({
                    'user_id': userId,
                    'new_password': newPasswordController.text,
                  }),
                );
                if (response.statusCode == 200) {
                  Navigator.of(ctx).pop();
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text('密码更新成功')));
                } else {
                  Navigator.of(ctx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('密码更新失败：${response.body}')));
                }
              } else {
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text('两次输入的密码不一致')));
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: null,
        title: Text('设置'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        children: <Widget>[
          AccountWidget(
            iconName: 'account_circle',
            title: '用户账号',
            // changingText: '新的账号名称',
            content: GlobalData().getUserId() ?? '未登录',
            textAlign: TextAlign.end,
            contentStyle: TextStyle(fontSize: 15, color: Color(0xFF333333)),
          ),
          CodeEditWidget(
            iconName: 'lock',
            title: '修改密码',
            onTap: () =>
                _showChangePasswordDialog(context, GlobalData().getUserId()),
            isShowArrow: false,
            iconButtonName: '>',
          ),
          SelectTextItem(
            iconName: 'phone',
            title: '手机号码',
            content: userPhone,
            changingText: '新的手机号码',
            textAlign: TextAlign.end,
            contentStyle: TextStyle(fontSize: 15, color: Color(0xFF333333)),
          ),
          ConstantTextItem(
            iconName: 'email',
            title: '消息通知',
            onTap:(){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InformationPage_sub()),
              );   
            },
            iconButtonName: '>',
          ),
          ConstantTextItem(
            iconName: 'cache',
            // height: 35,
            title: '清理缓存',
            content: '888k',
            isShowArrow: false,
            textAlign: TextAlign.end,
            contentStyle: TextStyle(fontSize: 12, color: Color(0xFF333333)),
            onTap:(){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CachePage_sub()),
              );   
            },
            iconButtonName: '>',
          ),
          ConstantTextItem(
            iconName: 'report',
            title: '意见反馈',
            content: '有什么对兜兜路书APP的意见尽管提哦',
            onTap:(){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ReportingPage()),
              );   
            },
            iconButtonName: '>',
          ),
          LogoutWidget(
            onTap:(){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Home_Page()),
              );   
            },
          ),
        ],
      ),
    );
  }
}
