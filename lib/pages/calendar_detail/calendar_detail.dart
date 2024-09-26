import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/pages/home/components/mood_list_item.dart';

class CalendarDetail extends StatelessWidget {
  const CalendarDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xffF5F5F5),
        leading: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.close,
              color: const Color(0xff212121),
              size: 28.sp,
            )),
        centerTitle: true,
        title: Text(
          "Details",
          style: GoogleFonts.urbanist(
              fontSize: 20.sp, fontWeight: FontWeight.w600),
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(
          children: <Widget>[MoodListItem()],
        ),
      ),
    );
  }
}
