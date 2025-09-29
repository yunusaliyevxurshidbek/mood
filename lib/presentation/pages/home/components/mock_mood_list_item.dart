import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/presentation/pages/home/components/activity_item.dart';

class MockMoodListItem extends StatelessWidget {
  const MockMoodListItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8), color: Colors.white),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: <Widget>[
                  SvgPicture.asset(
                    "assets/pack/1_4.svg", // 🔄 yangilandi
                    height: 60,
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.sp),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          "Great", // 🔄 "Bad" o'rniga
                          style: GoogleFonts.urbanist(
                            fontSize: 16.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          "Sep 02 • 09:15 AM", // 🔄 sana/vaqt o'zgardi
                          style: GoogleFonts.urbanist(
                            fontSize: 12.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              Row(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 16),
                    child: InkWell(
                      child: SvgPicture.asset("assets/icons/share.svg"),
                    ),
                  ),
                  InkWell(
                    child: SvgPicture.asset("assets/icons/dots.svg"),
                  )
                ],
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Divider(
              color: Colors.black.withOpacity(0.1),
            ),
          ),
          SizedBox(
            width: 1.sw,
            child: Wrap(
              spacing: 8.sp,
              runSpacing: 8.sp,
              children: <Widget>[
                const ActivityItem(
                  text: "💪 Motivated", // 🔄 yangilandi
                ),
                const ActivityItem(
                  text: "🎉 Excited",
                ),
                const ActivityItem(
                  text: "😎 Confident",
                ),
                const ActivityItem(
                  text: "🏃 Workout",
                ),
                const ActivityItem(
                  text: "📚 Study",
                ),
                const ActivityItem(
                  text: "💼 Work",
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              "Had a productive day, finished my tasks on time and even managed to exercise. Feeling energized and positive.", // 🔄 description yangilandi
              style: GoogleFonts.urbanist(
                fontSize: 12.sp,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

        ],
      ),
    );
  }
}
