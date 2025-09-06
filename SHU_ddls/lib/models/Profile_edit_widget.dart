import 'package:flutter/material.dart';

class SelectTextItem extends StatefulWidget {
  final String? iconName;
  final String? title;
  final String? content;
  final TextAlign? textAlign;
  final TextStyle? titleStyle;
  final TextStyle? contentStyle;
  final double? height;
  final bool? isShowArrow; // 是否显示右侧箭头
  final String? imageName; // 左侧图片名字 不传则不显示图片
  final String?
      changingText; // The specialized text indicting the use for the statefulwidget
  final String? changingIcon; // The icon for the statefulwidget
  final VoidCallback? onTap; // 添加点击回调

  SelectTextItem({
    Key? key,
    this.iconName,
    this.title,
    this.content = "",
    this.textAlign = TextAlign.start,
    this.titleStyle,
    this.contentStyle,
    this.height,
    this.isShowArrow = true,
    this.imageName,
    this.changingText,
    this.changingIcon,
    this.onTap,
  }) : super(key: key);

  @override
  _SelectTextItemState createState() => _SelectTextItemState();
}

class _SelectTextItemState extends State<SelectTextItem>
    with TickerProviderStateMixin {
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
          onTap: widget.onTap,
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
                widget.imageName == null
                    ? Container()
                    : Image.asset(
                        '${widget.imageName}',
                        width: 22,
                        height: 22,
                      ),
                widget.iconName == null
                    ? Container()
                    : Icon(
                        IconsMap[widget.iconName], // 根据 iconName 获取图标
                        color: Color(0xFF333333),
                        size: 14.0,
                      ),
                Text(
                  widget.title ?? '',
                  style: widget.titleStyle ??
                      TextStyle(
                        color: Color(0xFF333333),
                        fontSize: 14.0,
                      ),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 16, right: 16),
                    child: Text(
                      widget.content ?? '',
                      textAlign: widget.textAlign,
                      overflow: TextOverflow.ellipsis,
                      style: widget.contentStyle ??
                          TextStyle(
                            fontSize: 14.0,
                            color: Color(0xFFCCCCCC),
                          ),
                    ),
                  ),
                ),
                // IconButton(
                //   icon: Icon(Icons.arrow_forward_ios),
                //   onPressed: () {
                //     setState(() {
                //       _showInputField = !_showInputField;
                //     });
                //   },
                // ),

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
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: widget.changingText,
                    ),
                  ),
                ),
                // IconButton(
                //   icon: Icon(Icons.check),
                //   iconSize: 20.0,
                //   onPressed: () {
                //     setState(() {
                //       _showInputField = false;
                //     });
                //     // 可选：添加点击事件
                //   },
                // ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _showInputField = false;
                    });
                    // 可选：添加点击事件
                  },                  
                  child: Text('确认'),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// 创建一个 Map 用于将 iconName 映射到 Icons 库中的图标
const Map<String, IconData> IconsMap = {
  'account_circle': Icons.account_box,
  'phone': Icons.phone,
  'favorite': Icons.favorite,
  'email': Icons.email,
  'cache': Icons.cached,
  'report': Icons.report,
  '>':Icons.arrow_forward_ios,
// 你可以在这里添加更多的图标映射
};
