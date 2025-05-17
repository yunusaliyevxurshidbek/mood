import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/charts/mood_stability_circle_progress.dart';

class MoodStability extends StatelessWidget {
  const MoodStability({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: context.colors.onPrimary),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Mood Stability",
            style: GoogleFonts.urbanist(
              color: context.colors.scrim,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          Divider(
            thickness: 1,
            color: context.colors.dividerLight,
          ),
          const SizedBox(height: 150, child: MoodStabilityCircleProgress()),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "The higher the score, the more stable you are.",
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w400,
                  color: context.colors.greyScale700,
                  fontSize: 14.sp,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
