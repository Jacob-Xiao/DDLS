import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:table_calendar/table_calendar.dart';
import '../sub_pages_myplan/Destination_confirm_page.dart';


class DateSelectingPage_sub extends StatefulWidget {
  @override
  _DateSelectingPage_subState createState() => _DateSelectingPage_subState();
}

class _DateSelectingPage_subState extends State<DateSelectingPage_sub> {
  
  // CalendarController _calendarController;
  PageController? _calendarController;
  
  DateTime? _selectedDate1;
  DateTime? _selectedDate2;
  DateTime _Date1 = DateTime.now();
  DateTime _Date2 = DateTime.now();


  @override
  void initState() {
    super.initState();
    // _calendarController = CalendarController();
    _calendarController = PageController();
  }

  @override
  void dispose() {
    // _calendarController.dispose();
    super.dispose();
  }

  void _onDaySelected(DateTime selectedDate, DateTime focusedDay) {
    setState(() {
      if (_selectedDate1 == null && _selectedDate2 == null) {
        _selectedDate1 = selectedDate;
        _Date1 = selectedDate;
      } else if (_selectedDate2 == null && _selectedDate1 != null) {
        _selectedDate2 = selectedDate;
        _Date2 = selectedDate;
        if (_Date1.compareTo(_Date2) > 0){
          final temp = _selectedDate1;
          _selectedDate1 = _selectedDate2;
          _selectedDate2 = temp;
              }
      } else {
        _selectedDate1 = selectedDate;
        _selectedDate2 = null;
        _Date1 = selectedDate;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('选择出行日期'),
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2024, 1, 1), // Add the firstDay argument here
            lastDay: DateTime.utc(2030, 12, 31), // Add the lastDay argument here
            focusedDay: DateTime.now(),            
            // TablecalendarController: _calendarController,
            // PageController: _calendarController,
            onDaySelected: _onDaySelected, 
            selectedDayPredicate: (date) {
              return isSameDay(date, _selectedDate1) ||
                  isSameDay(date, _selectedDate2);
            },
            rangeStartDay: _selectedDate1,
            rangeEndDay: _selectedDate2,
            rangeSelectionMode: RangeSelectionMode.toggledOff,
            // focusedDay: DateTime.now(), // Add the focusedDay argument here
          ),
          SizedBox(height: 16),
          // Text(
          //   'Selected Dates:',
          //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          // ),
          // SizedBox(height: 8),
          Text(
            _selectedDate1 != null && _selectedDate2 != null
                ? '${_selectedDate1.toString().substring(0, 10)} ~ ${_selectedDate2.toString().substring(0, 10)}'
                : 'Date',
            style: TextStyle(fontSize: 24),
          ),
          TextButton(
            onPressed: () {
              // 在这里编写按下按钮时的处理逻辑
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DestinationConfirmPage_sub()),
              );            
            },
            child: Text('下一步—>'),
          ),
          // Expanded(
          //   child: TextButton(
          //     onPressed: () {
          //       // 在这里编写按下按钮时的处理逻辑
          //       Navigator.push(
          //         context,
          //         MaterialPageRoute(builder: (context) => DestinationConfirmPage_sub()),
          //       );            
          //     },
          //     child: Text('下一步—>'),
          //     style: ButtonStyle(
          //       padding: MaterialStateProperty.all<EdgeInsets>(
          //         EdgeInsets.symmetric(horizontal: 16),
          //       ),
          //       minimumSize: MaterialStateProperty.all<Size>(
          //         Size(120, 40),
          //       ),
          //     ),
          //   ),
          //   // mainAxisSize: MainAxisSize.min,
          // ),
        ],
      ),
    );
  }
}