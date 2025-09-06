import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../pages/sub_pages_myplan/Plan_making_page.dart';
import '../pages/sub_pages_myplan/sub_myplan_sub/Confirmed_check_page.dart';
import '../pages/sub_pages_myplan/sub_myplan_sub/Spot_search_page.dart';
import '../pages/sub_pages_myplan/sub_myplan_sub/Commute_select_page.dart';

class PlanWidget_test extends StatefulWidget {
  final String? title;
  final TextAlign? textAlign;
  final TextStyle? titleStyle;
  final TextStyle? contentStyle;
  final double? height;

  PlanWidget_test({
    Key? key,
    this.title,
    this.textAlign = TextAlign.start,
    this.titleStyle,
    this.contentStyle,
    this.height,
  }) : super(key: key);

  @override
  _PlanWidget_testState createState() => _PlanWidget_testState();
}

class _PlanWidget_testState extends State<PlanWidget_test> with TickerProviderStateMixin {
  bool _showInputField = false; // 控制输入栏的显示状态
  late AnimationController _controller; // 动画控制器

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    // Setting the orignal angel of the IconButton(90^).
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleInputField() {
    setState(() {
      _showInputField = !_showInputField;
      if (_showInputField) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }
// The functions above(_toggleInputField) are responsible for controlling the state of the IconButton(dynamical rotating).

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: (){
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SpotdetailCheckPage_sub()),
              );
          },
          child: Container(
            height: widget.height ?? 50.0,
            margin: EdgeInsets.only(left: 16, right: 16),
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border(
                // 下面的分割线 width 这个参数应该是控制分割线高度的
                bottom: Divider.createBorderSide(context,
                    color: Color(0xFFEEEEEE), width: 1),
              ),
            ),
            child: Row(
              children: <Widget>[
                Icon(
                  Icons.card_travel, // 根据 iconName 获取图标
                  color: Color(0xFF333333),
                  size: 14.0,
                ),
                Text(
                  widget.title ?? '',
                  style: widget.titleStyle ??
                    TextStyle(
                      color: Color(0xFF333333),
                      fontSize: 20.0,
                    ),
                ),
                AnimatedRotation(
                  turns: _showInputField ? 0.25 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child: IconButton(
                    icon: Icon(Icons.arrow_forward_ios),
                    iconSize: 20.0,
                    onPressed:
                        _toggleInputField, // If clicked, rotate the IconButton for 90^.
                  ),
                ),
              ],
            ),
          ),
        ),
        // If clicked, there appears a padding that allows you to input something.

        if (_showInputField)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.edit),
                  iconSize: 20.0,
                  tooltip: '编辑',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SpotsearchPage_sub()),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.delete),
                  iconSize: 20.0,
                  tooltip: '删除',
                  onPressed: () {
                    setState(() {
                      exist = false;
                    });
                    // Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),

        GestureDetector(
          onTap: (){
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CommuteSelectPage_sub()),
              );
          },
          child: Container(
            height: widget.height ?? 50.0,
            margin: EdgeInsets.only(left: 16, right: 16),
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border(
                // 下面的分割线 width 这个参数应该是控制分割线高度的
                bottom: Divider.createBorderSide(context,
                    color: Color(0xFFEEEEEE), width: 1),
              ),
            ),
            child: Row(
              children: <Widget>[
                Icon(
                  Icons.route,
                  color: Color(0xFF333333),
                  size: 30.0,
                ),
              ],
            ),
          ),
        ),
      ],      
    );
  }
}

// 创建一个 Map 用于将 iconName 映射到 Icons 库中的图标
const Map<String, IconData> IconsMap = {
  'Spot': Icons.card_travel_rounded,
  'Delete': Icons.delete,
  'Edit': Icons.edit,
  'Check': Icons.check,
  '>': Icons.arrow_forward_ios,
// 你可以在这里添加更多的图标映射
};
