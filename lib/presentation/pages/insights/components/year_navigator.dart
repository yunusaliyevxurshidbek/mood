import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class YearNavigator extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onYearChanged;

  const YearNavigator(
      {required this.selectedDate, required this.onYearChanged, super.key});

  String getYearRange() {
    return selectedDate.year.toString();
  }

  void previousYear() => onYearChanged(DateTime(selectedDate.year - 1));
  void nextYear() => onYearChanged(DateTime(selectedDate.year + 1));

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: previousYear,
          child: SvgPicture.asset("assets/icons/arrow_left.svg",
              height: 20, width: 20),
        ),
        Text(
          "${selectedDate.year}",
          style: GoogleFonts.urbanist(
              fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
        GestureDetector(
          onTap: nextYear,
          child: SvgPicture.asset("assets/icons/arrow_right.svg",
              height: 20, width: 20),
        ),
      ],
    );
  }
}
