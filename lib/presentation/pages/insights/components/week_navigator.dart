import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

class WeekNavigator extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onWeekChanged;

  const WeekNavigator({
    Key? key,
    required this.selectedDate,
    required this.onWeekChanged,
  }) : super(key: key);

  String getWeekRange() {
    DateTime startOfWeek = selectedDate.subtract(Duration(days: selectedDate.weekday - 1));
    DateTime endOfWeek = startOfWeek.add(const Duration(days: 6));
    String formattedStart = DateFormat("MMM d").format(startOfWeek);
    String formattedEnd = DateFormat("MMM d, y").format(endOfWeek);
    return "$formattedStart - $formattedEnd";
  }

  void previousWeek() => onWeekChanged(selectedDate.subtract(const Duration(days: 7)));

  void nextWeek() => onWeekChanged(selectedDate.add(const Duration(days: 7)));

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: previousWeek,
          child: SvgPicture.asset("assets/icons/arrow_left.svg", height: 20, width: 20),
        ),
        Text(
          getWeekRange(),
          style: GoogleFonts.urbanist(fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
        GestureDetector(
          onTap: nextWeek,
          child: SvgPicture.asset("assets/icons/arrow_right.svg", height: 20, width: 20),
        ),
      ],
    );
  }
}
