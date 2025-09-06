import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../models/Plan_widget_bar.dart';

// class DraggableItems extends StatefulWidget {
//   @override
//   _DraggableItemsState createState() => _DraggableItemsState();
// }

// class _DraggableItemsState extends State<DraggableItems> {
//   final List<CustomItem> _items = [];

//   @override
//   Widget build(BuildContext context) {
//     return CustomMultiChildLayout(
//       // delegate: ,
//       Alignment.center,
//       Axis.vertical,
//       children: _items.map((item) => Draggable(
//         data: item,
//         child: item,
//       )).toList(),
//     );
//   }
// }


class DraggableItems extends StatefulWidget {
  @override
  _DraggableItemsState createState() => _DraggableItemsState();
}

class _DraggableItemsState extends State<DraggableItems> {
  final List<CustomItem> _items = [];

  @override
  Widget build(BuildContext context) {
    return CustomMultiChildLayout(
      delegate: CustomMultiChildLayoutDelegate(),
      // alignment: Alignment.center,
      // axis: Axis.vertical,
      children: _items
          .map((item) => Draggable(
        data: item,
        child: item,
        feedback: item,
        // feedbackBuilder: (BuildContext context, Widget child) {
        //   // 可以在这里定义反馈的构建函数
        //   return child;
        // },
      ))
          .toList(),
    );
  }
}


