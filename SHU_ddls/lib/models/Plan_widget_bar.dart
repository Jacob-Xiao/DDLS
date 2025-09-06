import 'package:flutter/material.dart';

// class CustomItem extends StatelessWidget {
class CustomItem extends StatefulWidget {
  // bool _isExpanded = false;
  @override
  _CustomItemState createState() => _CustomItemState();
  // @override
  // Widget build(BuildContext context) {
  //   return _CustomItemState();
  // }
}
class _CustomItemState extends State<CustomItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: Stack(
        children: [
          Container(
            height: 80,
            color: Colors.teal,
            alignment: Alignment.bottomCenter,
            child: Text(
              '词条标题',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
          _isExpanded ? Container() : Container(height: 0),
          _isExpanded
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 120,
                      color: Colors.teal,
                      alignment: Alignment.topCenter,
                      child: Text(
                        '词条详细内容',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ],
                )
              : Container()
        ],
      ),
    );
  }
}


