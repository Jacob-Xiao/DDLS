import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../pages/sub_pages_myplan/DateSelecting_page.dart';


// class MyplanPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         title: Text('我的计划'),
//       ),
//       body: Center(
//         child: GestureDetector(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => DateSelectingPage_sub()),
//             );
//           },
//           child:Align(
//             alignment: Alignment(0.0,-1.0),
//             child: Container(
//             width: 400,
//             height: 100,
//             decoration: BoxDecoration(
//               color: Colors.green,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Center(
//               child: Text(
//                 '+',
//                 style: TextStyle(
//                   fontSize: 48,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ),
//           ),
//         ),
//       ),
//     );
//   }
// }


class MyplanPage extends StatefulWidget {
  const MyplanPage({Key? key}) : super(key: key);

  @override
  State<MyplanPage> createState() => _MyplanPageState();

  static MyplanPage create() {
    return MyplanPage();
  }
}

class _MyplanPageState extends State<MyplanPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('我的计划'),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DateSelectingPage_sub()),
            );
          },
          child:Align(
            alignment: Alignment(0.0,-1.0),
            child: Container(
            width: 400,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                '+',
                style: TextStyle(
                  fontSize: 48,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          ),
        ),
      ),
    );
  }
}