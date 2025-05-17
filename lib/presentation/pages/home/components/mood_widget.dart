import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/services/today_time_picker.dart';

class MoodWidget extends StatelessWidget {
  const MoodWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        const thatText = "today";
        final formattedDate = todayFormatDate(DateTime.now());

        context.go("/feeling_selection_page", extra: {
          "tag": thatText,
          'selectedDate': formattedDate,
        });
      },
      child: Container(
        width: 1.sw,
        height: 120,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8), color: Colors.white),
        padding: const EdgeInsetsDirectional.only(
            start: 20, end: 20, top: 12, bottom: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              "How do you feel today?",
              style: GoogleFonts.urbanist(
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w600),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                SvgPicture.asset("assets/pack/1_1.svg"),
                SvgPicture.asset("assets/pack/1_2.svg"),
                SvgPicture.asset("assets/pack/1_3.svg"),
                SvgPicture.asset("assets/pack/1_4.svg"),
                SvgPicture.asset("assets/pack/1_5.svg")
              ],
            )
          ],
        ),
      ),
    );
  }
}
