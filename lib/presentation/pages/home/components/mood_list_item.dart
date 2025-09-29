import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/presentation/pages/home/components/activity_item.dart';

class MoodListItem extends StatelessWidget {
  const MoodListItem({super.key});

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
                    "assets/pack/1_1.svg",
                    height: 60,
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.sp),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          "Bad",
                          style: GoogleFonts.urbanist(
                              fontSize: 16.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w700),
                        ),
                        Text(
                          "Dec 21 • 21:24 PM",
                          style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w500),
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
                ActivityItem(
                  text: "😌 Calm",
                ),
                const ActivityItem(
                  text: "🙏 Grateful",
                ),
                const ActivityItem(
                  text: "😄 Content",
                ),
                const ActivityItem(text: "⏰ Overtime"),
                const ActivityItem(
                  text: "📝 Exams",
                ),
                const ActivityItem(
                  text: "📊 Projects",
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              "Today there was a little problem in the team, but I am good at socializing. I feel okay.",
              style: GoogleFonts.urbanist(
                  fontSize: 12.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w500),
            ),
          ),


        ],
      ),
    );
  }
}
