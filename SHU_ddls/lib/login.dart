import 'package:animate_do/animate_do.dart';
import 'package:cutiecam_v1/signup.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'pages/Entry_page.dart';
import 'models/GlobalData.dart';
import 'config.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  bool _isLoading = false;

  // 显示错误弹窗
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('登录错误'),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            child: Text('确定'),
            onPressed: () {
              Navigator.of(ctx).pop();
            },
          )
        ],
      ),
    );
  }

  // 显示忘记密码弹窗
  void _showForgotPasswordDialog() {
    final TextEditingController userIdController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController newPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('忘记密码'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(
              controller: userIdController,
              decoration: InputDecoration(labelText: '账号'),
            ),
            TextField(
              controller: phoneController,
              decoration: InputDecoration(labelText: '手机号'),
            ),
            TextField(
              controller: newPasswordController,
              decoration: InputDecoration(labelText: '新密码'),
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
              final response = await http.post(
                Uri.parse('${AppConfig.baseURL}/forgot_password'),
                headers: {'Content-Type': 'application/json'},
                body: jsonEncode({
                  'User_id': userIdController.text,
                  'User_phone': phoneController.text,
                  'New_password': newPasswordController.text,
                }),
              );

              if (response.statusCode == 200) {
                Navigator.of(ctx).pop();
                _showErrorDialog('密码已成功修改，请重新登录。');
              } else {
                final responseData = jsonDecode(response.body);
                _showErrorDialog(responseData['message']);
              }
            },
          ),
        ],
      ),
    );
  }

  // 登录函数
  Future<void> login() async {
    if (_isLoading) return; // 如果正在加载，阻止重复提交
    setState(() {
      _isLoading = true; // 开始加载时，设置_loading为true
    });
    try {
      final response = await http.post(
        Uri.parse('${AppConfig.baseURL}/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'User_id': userController.text,
          'User_password': passController.text,
        }),
      );

      if (response.statusCode == 200) {
        // 保存 user_id 到全局变量
        GlobalData().setUserId(userController.text);
        final responseData = jsonDecode(response.body);
        GlobalData().setUserPhone(responseData['user_phone']);
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => EntryPage()));
      } else {
        final responseData = jsonDecode(response.body);
        String message;
        switch (responseData['error_code']) {
          case 'missing_fields':
            message = '请输入账号和密码。';
            break;
          case 'invalid_credentials':
            message = '账号或密码错误。';
            break;
          case 'internal_error':
          default:
            message = '内部错误，请稍后再试。';
            break;
        }
        _showErrorDialog(message);
      }
    } catch (e) {
      _showErrorDialog('登录时发生错误: $e');
    } finally {
      setState(() {
        _isLoading = false; // 完成加载后，设置_loading为false
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color.fromARGB(255, 76, 203, 210),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color.fromARGB(255, 76, 203, 210),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            size: 20,
            color: Colors.black,
          ),
        ),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      Text(
                        "登录",
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "登录到您的账号",
                        style: TextStyle(
                            fontSize: 15, color: Color.fromARGB(255, 0, 0, 0)),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: <Widget>[
                        makeInput(label: "账号", controller: userController),
                        makeInput(
                            label: "密码",
                            obscureText: true,
                            controller: passController),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Container(
                        padding: EdgeInsets.only(top: 3, left: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          border: Border(
                            bottom: BorderSide(color: Colors.black),
                            top: BorderSide(color: Colors.black),
                            left: BorderSide(color: Colors.black),
                            right: BorderSide(color: Colors.black),
                          ),
                        ),
                        child: MaterialButton(
                          minWidth: double.infinity,
                          onPressed: _isLoading ? null : login, // 如果正在加载，则禁用按钮
                          height: 60,
                          color: const Color.fromARGB(255, 232, 117, 75),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50)),
                          child: _isLoading
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text("登录",
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18)),
                        )),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text("还没有账号吗？"),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SignupPage()));
                        },
                        child: Text(
                          " 注册",
                          style: TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 18),
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: _showForgotPasswordDialog,
                    child: Text(
                      "忘记密码？",
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Colors.red),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget makeInput(
      {required String label,
        bool obscureText = false,
        TextEditingController? controller}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: TextStyle(
              fontSize: 15, fontWeight: FontWeight.w400, color: Colors.black87),
        ),
        SizedBox(height: 5),
        TextField(
          controller: controller,
          obscureText: obscureText,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade400)),
            border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade400)),
          ),
          onSubmitted: (value) { // 添加这一行
            login(); // 执行登录操作
          },
          textInputAction: label == "密码" ? TextInputAction.done : TextInputAction.next, // 控制键盘动作
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
