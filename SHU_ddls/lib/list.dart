import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';


Dio dio = new Dio();


class HomeList extends StatefulWidget{
  HomeList({Key? key, required this.mt}):super(key: key);
  final String mt;

  @override
  _HomeListState createState() {

    // TODO: implement createState
    return new _HomeListState();
  }

}

class _HomeListState extends State<HomeList>{
  int page = 1;
  int page_size = 10;
  var mlist = [];
  var total = [];

  @override
  void initState(){
    super.initState();
    getlist();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Text('Home Page'+widget.mt);
  }
 
  getlist() async {
    int offset = (page - 1) * page_size;
    var response = await dio.get('https://www.zaiwen.top/api/v2/movie/${widget.mt}?start=$offset&count=$page_size');
    var result = response.data;
    print(result);

    setState(() {
      mlist = result['subjects'];
      total = result['total'];
    });
  }
}

// getting data from the local API for python
Future<int> fetchFrameNumber() async {
  String url = 'http://localhost:8000/get_frame_number';  // Flask服务器端点

  // 发送GET请求
  http.Response response = await http.get(Uri.parse(url));

  // 根据响应状态码处理结果
  if (response.statusCode == 200) {
    Map<String, dynamic> data = json.decode(response.body);
    int frameNumber = data['frame_number'];
    return frameNumber;  // 返回从Python脚本获取的frame_number
  } else {
    throw Exception('Failed to load frame number');
  }
}