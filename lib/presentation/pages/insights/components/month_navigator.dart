import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class MonthNavigator extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onMonthChanged;

  const MonthNavigator(
      {required this.selectedDate, required this.onMonthChanged, super.key});

  String getMonthYear() {
    return DateFormat("MMMM, y").format(selectedDate);
  }

  void previousMonth() =>
      onMonthChanged(DateTime(selectedDate.year, selectedDate.month - 1));
  void nextMonth() =>
      onMonthChanged(DateTime(selectedDate.year, selectedDate.month + 1));

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: previousMonth,
          child: SvgPicture.asset("assets/icons/arrow_left.svg",
              height: 20, width: 20),
        ),
        Text(
          getMonthYear(),
          style: GoogleFonts.urbanist(
              fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
        GestureDetector(
          onTap: nextMonth,
          child: SvgPicture.asset("assets/icons/arrow_right.svg",
              height: 20, width: 20),
        ),
      ],
    );
  }
}
