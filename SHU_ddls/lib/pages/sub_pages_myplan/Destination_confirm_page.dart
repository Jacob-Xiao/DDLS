import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../sub_pages_myplan/Plan_making_page.dart';

class DestinationConfirmPage_sub extends StatefulWidget {

  @override
  _DestinationConfirmPage_subState createState() => _DestinationConfirmPage_subState();
}

class _DestinationConfirmPage_subState extends State<DestinationConfirmPage_sub> {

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
        title: Text('选择目的地'),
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
                      hintText: '搜索目的地',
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
                      // title: Text(data[index]['title']),
                      // trailing: IconButton(
                      //   icon: Icon(Icons.arrow_right_alt_rounded),
                      //   onPressed: () {
                      //     print(title);
                      //     Navigator.push(
                      //       context,
                      //       MaterialPageRoute(builder: (context) => PlanmakingPage_sub()),
                      //     );    
                      //   },
                      // ),
                      trailing: Icon(Icons.keyboard_arrow_right_outlined),
                      onTap:(){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => PlanmakingPage_sub()),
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