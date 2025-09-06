import 'package:animate_do/animate_do.dart';
import 'package:cutiecam_v1/login.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'login.dart';
import 'config.dart';

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  bool _isLoading = false;

  // 显示错误弹窗
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('注册错误'),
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

  // 添加注册函数
  // 添加注册函数
  Future<void> registerWithEmailPassword() async {
    if (passwordController.text == confirmPasswordController.text) {
      setState(() {
        _isLoading = true;
      });
      try {
        final response = await http.post(
          Uri.parse('${AppConfig.baseURL}/register'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'User_id': emailController.text,
            'User_phone': phoneController.text,
            'User_password': passwordController.text,
            'confirm_password': confirmPasswordController.text,
          }),
        );

        if (response.statusCode == 201) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('注册已完成，请前往登录页面进行登录'),
              duration: Duration(seconds: 1),
            ),
          );
          Future.delayed(Duration(seconds: 1), () {
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => LoginPage()));
          });
        } else {
          final responseData = jsonDecode(response.body);
          String message;
          switch (responseData['error_code']) {
            case 'missing_fields':
              message = '请输入完整的信息。';
              break;
            case 'password_mismatch':
              message = '两次输入的密码不一致。';
              break;
            case 'user_exists':
              message = '用户ID已存在。';
              break;
            case 'internal_error':
            default:
              message = '内部错误，请稍后再试。';
              break;
          }
          _showErrorDialog(message);
        }
      } catch (e) {
        _showErrorDialog('注册时发生错误: $e');
      } finally {
        setState(() {
          _isLoading = false; // 结束加载时设置为 false
        });
      }
    } else {
      _showErrorDialog('两次输入的密码不一致');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 40),
          height: MediaQuery.of(context).size.height - 50,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Column(
                children: <Widget>[
                  FadeInUp(
                      duration: Duration(milliseconds: 1000),
                      child: Text("注册",
                          style: TextStyle(
                              fontSize: 30, fontWeight: FontWeight.bold))),
                  SizedBox(height: 20),
                  FadeInUp(
                      duration: Duration(milliseconds: 1200),
                      child: Text("注册新账号，别担心，这是免费的",
                          style: TextStyle(
                              fontSize: 15, color: Colors.grey[700]))),
                ],
              ),
              Column(
                children: <Widget>[
                  FadeInUp(
                      duration: Duration(milliseconds: 1200),
                      child:
                          makeInput(label: "账号", controller: emailController)),
                  FadeInUp(
                      duration: Duration(milliseconds: 1300),
                      child:
                          makeInput(label: "手机号", controller: phoneController)),
                  FadeInUp(
                      duration: Duration(milliseconds: 1400),
                      child: makeInput(
                          label: "密码",
                          obscureText: true,
                          controller: passwordController)),
                  FadeInUp(
                      duration: Duration(milliseconds: 1500),
                      child: makeInput(
                          label: "确认密码",
                          obscureText: true,
                          controller: confirmPasswordController)),
                ],
              ),
              FadeInUp(
                duration: Duration(milliseconds: 1600),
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
                    height: 60,
                    onPressed: _isLoading
                        ? null
                        : registerWithEmailPassword, // 如果正在加载则禁用按钮
                    color: Color.fromARGB(255, 232, 117, 75),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50)),
                    child: _isLoading
                        ? CircularProgressIndicator(
                            color: const Color.fromARGB(
                                255, 90, 90, 90)) // 显示加载指示器
                        : Text("注册",
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 18)),
                  ),
                ),
              ),
              FadeInUp(
                duration: Duration(milliseconds: 1700),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text("已经拥有一个账号了？"),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginPage()));
                      },
                      child: Text(" 登录",
                          style: TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 18)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget makeInput(
      {String? label,
      bool obscureText = false,
      TextEditingController? controller}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label!,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: Colors.black87)),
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
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
