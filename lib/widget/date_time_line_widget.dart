import 'package:flutter/material.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';

class DateTimeLineWidget extends StatefulWidget {
  final Function(DateTime) onDateChange;
  final DateTime initialDate;
  final int daysCount;
  final DateTime Function(int index)? dateGenerator;

  const DateTimeLineWidget({
    super.key,
    required this.onDateChange,
    required this.initialDate,
    this.daysCount = 30,
    this.dateGenerator,
  });

  @override
  State<DateTimeLineWidget> createState() => _DateTimeLineWidgetState();
}

class _DateTimeLineWidgetState extends State<DateTimeLineWidget> {
  late DateTime selectedDate;

  @override

  void initState() {
    super.initState();
    selectedDate = widget.initialDate;
  }

  @override
  Widget build(BuildContext context) {
    return EasyDateTimeLine(
      initialDate: widget.initialDate,
      onDateChange: (selectedDate) {
        setState(() {
          this.selectedDate = selectedDate;
        });
        widget.onDateChange(selectedDate);
      },
      activeColor: Colors.blue,
      dayProps: EasyDayProps(
        dayStructure: DayStructure.dayStrDayNum,
        borderColor: Colors.grey,
        width: 64,
        height: 80,
        landScapeMode: false,
      ),
      headerProps: EasyHeaderProps(
        showHeader: false,
        monthPickerType: MonthPickerType.dropDown,
      ),
      timeLineProps: EasyTimeLineProps(
        hPadding: 16,
        separatorPadding: 8,
      ),
    );
  }
}
