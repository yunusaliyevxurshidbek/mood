import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'expandable_container.dart';
import 'faq_filter.dart';

class FaqWidget extends StatefulWidget {
  const FaqWidget({super.key});

  @override
  State<FaqWidget> createState() => _FaqWidgetState();
}

class _FaqWidgetState extends State<FaqWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: 15,
        children: [
          // search_field:
          Container(
            padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.w, vertical: 10.h),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: context.colors.onPrimary,
            ),
            child: Row(
              spacing: 5,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 12.w, end: 8.w),
                  child: SvgPicture.asset(
                    "assets/icons/search.svg",
                    height: 25.h,
                    width: 25.w,
                    color: context.colors.textLight,
                  ),
                ),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Search",
                      hintStyle: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w400,
                        fontSize: 18.sp,
                        color: context.colors.textLight,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // filter_buttons:
          const FaqFilterButtons(),

          // containers:
          ExpandableContainer(
            title: "What is Lumio?",
            info: "Lumio is a mood tracking app that helps you monitor your "
                "emotions, log activities, and gain insights into your mental well-being.",
          ),
          ExpandableContainer(
            title: "How does Lumio work?",
            info:
                "Lumio is a mood tracking app that helps you monitor your emotions, log activities, and gain insights into your mental well-being.",
          ),
          ExpandableContainer(
            title: "Is Lumio free to use?",
            info:
                "Lumio is a mood tracking app that helps you monitor your emotions, log activities, and gain insights into your mental well-being.",
          ),
          ExpandableContainer(
            title: "Can I use Lumio offline?",
            info:
                "Lumio is a mood tracking app that helps you monitor your emotions, log activities, and gain insights into your mental well-being.",
          ),
          ExpandableContainer(
            title: "Is my data secure with Lumio?",
            info:
                "Lumio is a mood tracking app that helps you monitor your emotions, log activities, and gain insights into your mental well-being.",
          ),
          ExpandableContainer(
            title: "Can I export my Lumio data?",
            info:
                "Lumio is a mood tracking app that helps you monitor your emotions, log activities, and gain insights into your mental well-being.",
          ),
        ],
      ),
    );
  }
}
