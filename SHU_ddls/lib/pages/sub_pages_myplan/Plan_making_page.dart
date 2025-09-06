import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../sub_pages_myplan/Destination_confirm_page.dart';
// import '../sub_pages_myplan/sub_myplan_sub/Spot_detail_page.dart';
import '../sub_pages_myplan/sub_myplan_sub/Spot_search_page.dart';
// import '../sub_pages_myplan/sub_myplan_sub/Confirmed_check_page.dart';
import '../../models/Plan_widget_test.dart';
import '../Entry_page.dart';

int signal = 0;   // 添加组件确认标识
bool exist = true;
int widgetnum = 0;  // 页面景点组件个数

List<Map<String, String>> spot_checked_list = [
    {'title': '景点 1'},
    {'title': '景点 2'},
    //... 更多的词条数据
];  // 全局变量，传Spot_detail_page.dart

class PlanmakingPage_sub extends StatefulWidget {
  @override
  _PlanmakingPage_subState createState() => _PlanmakingPage_subState();
}

class _PlanmakingPage_subState extends State<PlanmakingPage_sub> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('制定计划！'),
      ),
      body: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SpotsearchPage_sub()),
              );
            },
            child:Align(
              alignment: Alignment(0.0,-1.0),
              child: Container(
                width: 200,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    '+',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // 景点组件
          
          // exist ? PlanWidget_test(
          //   title: 'test',
          // )
          // : Text('Deleted'),


            Expanded(
              // 根据spot_checked_list创建景点模块
              child: ListView.builder(  
                itemCount: spot_checked_list.length,
                itemBuilder: (BuildContext context, int index) {
                  if (spot_checked_list[index] != null) {
                    final Map<String, dynamic> item = spot_checked_list[index];
                    final String? title = item['title'];
                    if (title != null) {
                    return PlanWidget_test(
                      // title: Text(title),
                      title: title,
                    );
                    }
                  } 
                }
              )
            ),


          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EntryPage()),
              );            
            },
            child: Text('确认'),
          ),
        ]
      ),
    );
  }
}