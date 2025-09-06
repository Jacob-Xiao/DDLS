import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../sub_myplan_sub/Spot_search_page.dart';
import '../Plan_making_page.dart';

String Spot_name_confirmed = '';

class SpotdetailPage_sub extends StatefulWidget {
  @override
  _SpotdetailPage_subState createState() => _SpotdetailPage_subState();
}

class _SpotdetailPage_subState extends State<SpotdetailPage_sub> {

  final List<String> imgList = [
    'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80',
    'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0?ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80',
    'https://images.unsplash.com/photo-1439396087961-98bc12c21176?ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80'
  ];  // 后端传回的搜索数据（图片地址）

  final String spotdetail = 'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx';
// 后端传回的搜索数据（文本）

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Spot Details'),
      ),
      body:Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              autoPlay: true,
              aspectRatio: 2.0,
              enlargeCenterPage: true,
            ),
            items: imgList
                .map((item) => Container(
                      margin: EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 5,
                              blurRadius: 7,
                              offset: Offset(0, 3),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.blueAccent,
                            width: 2,
                          )),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.network(item,
                            fit: BoxFit.cover, width: 1000),
                      ),
                    ))
                .toList(),
            ),
          Container(
            padding: EdgeInsets.all(8.0), // 添加内边距
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.blue, // 边框颜色
                width: 2.0, // 边框宽度
              ),
              borderRadius: BorderRadius.circular(5.0), // 设置圆角
            ),
            child: Text(
              spotdetail, // 文本内容
              style: TextStyle(fontSize: 16.0), // 文本样式
            ),
          ),
          TextButton(
            onPressed: () {
              Spot_name_confirmed = Spotname_search;  // 本文件全局变量，由Spot_search_page.dart传来，传至Plan_making_page.dart
              spot_checked_list.add({'title': Spot_name_confirmed});
              // 在这里编写按下按钮时的处理逻辑
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PlanmakingPage_sub()),
              );            
            },
            child: Text('确认添加'),
          ),
        ],
      ),
    );
  }
}