import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../sub_myplan_sub/Spot_detail_page.dart';

String Spotname_search = ''; // 全局变量

class SpotsearchPage_sub extends StatefulWidget {
  @override
  _SpotsearchPage_subState createState() => _SpotsearchPage_subState();
}

class _SpotsearchPage_subState extends State<SpotsearchPage_sub> {

  List<Map<String, String>> data = [
    {'title': '词条标题 1'},
    {'title': '词条标题 2'},
    //... 更多的词条数据
  ];  // 后端传回的搜索数据（词条）

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(''),
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // 创建搜索框部分
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Container(
                  width: 250.0,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: '搜索景点',
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {
                    // 将搜索框内容返回后端
                  },
                ),
              ],
            ),
            
            // 创建词条列表部分
            Expanded(
              child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (BuildContext context, int index) {
                  if (data[index] != null) {
                    final Map<String, dynamic> item = data[index];
                    final String? title = item['title'];
                    if (title != null) {
                    return ListTile(
                      title: Text(title),
                      trailing: Icon(Icons.keyboard_arrow_right_outlined),
                      onTap:(){
                        // print(title);
                        Spotname_search = title;  // 本文件全局变量，传Spot_detail_page.dart
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SpotdetailPage_sub()),
                        );   
                      },
                    );
                    }
                  } 
                }
              )
            ),
          ],
        ),
      ),
    );
  }
}