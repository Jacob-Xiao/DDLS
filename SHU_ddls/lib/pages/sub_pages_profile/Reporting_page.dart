import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../models/GlobalData.dart'; // 确保引入GlobalData正确

class ReportingPage extends StatelessWidget {
  final TextEditingController _adviceController = TextEditingController();

  Future<void> _sendFeedback(BuildContext context) async {
    String? userId = GlobalData().getUserId(); // 获取用户ID
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('未登录，无法发送反馈')),
      );
      return;
    }
    String advice = _adviceController.text;
    if (advice.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('意见不能为空')),
      );
      return;
    }

    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:5000/submit_advice'), // 替换为你的API地址
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'user_id': userId,
          'timestamp': DateTime.now().toIso8601String(),
          'advice': advice,
        }),
      );
      if (response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('您的宝贵意见已反馈，祝您使用愉快！')),
        );
        _adviceController.clear(); // 清空输入框
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('反馈提交失败，请稍后再试')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('网络异常，反馈提交失败')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('意见反馈'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              height: 450.0,
              child: TextField(
                controller: _adviceController,
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  labelText: '有什么对兜兜路书APP的意见尽管提哦',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.center,
              child: IconButton(
                icon: Icon(Icons.send),
                onPressed: () => _sendFeedback(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
