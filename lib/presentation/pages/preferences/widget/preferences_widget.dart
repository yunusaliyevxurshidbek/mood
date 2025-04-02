import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

class PreferencesWidget extends StatefulWidget {
  const PreferencesWidget({super.key});

  @override
  State<PreferencesWidget> createState() => _PreferencesWidgetState();
}

class _PreferencesWidgetState extends State<PreferencesWidget> {
  bool isSwitched = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        spacing: 20,
        children: [
          // 1:
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: context.colors.onPrimary,
            ),
            child: Column(
              spacing: 15,
              children: [
                // 1:
                Row(
                  spacing: 10,
                  children: [
                    Text("Health Connect",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),),
                    const Spacer(),
                    SvgPicture.asset(
                      "assets/icons/arrow_right.svg",
                      height: 20,
                      width: 20,
                      color: context.colors.scrim,
                    )
                  ],
                ),

                // 2:
                Row(
                  spacing: 10,
                  children: [
                    Text("App Logo",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),),
                    const Spacer(),
                    SvgPicture.asset(
                      "assets/icons/arrow_right.svg",
                      height: 20,
                      width: 20,
                      color: context.colors.scrim,
                    )
                  ],
                ),

                // 3:
                Row(
                  spacing: 10,
                  children: [
                    Text("Widget)",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),),
                    const Spacer(),
                    SvgPicture.asset(
                      "assets/icons/arrow_right.svg",
                      height: 20,
                      width: 20,
                      color: context.colors.scrim,
                    )
                  ],
                ),
              ],
            ),
          ),


          // 2:
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: context.colors.onPrimary,
            ),
            child: Column(
              spacing: 15,
              children: [
                // 1:
                Row(
                  spacing: 10,
                  children: [
                    Text("First Day of Week",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),),
                    const Spacer(),
                    Text("Monday",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 18.sp,
                      color: context.colors.scrim,
                    ),),
                    SvgPicture.asset(
                      "assets/icons/arrow_right.svg",
                      height: 20,
                      width: 20,
                      color: context.colors.scrim,
                    )
                  ],
                ),

                // 2:
                Row(
                  spacing: 10,
                  children: [
                    Text("Time Format",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),),
                    const Spacer(),
                    Text("System Default",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 18.sp,
                      color: context.colors.scrim,
                    ),),
                    SvgPicture.asset(
                      "assets/icons/arrow_right.svg",
                      height: 20,
                      width: 20,
                      color: context.colors.scrim,
                    )
                  ],
                ),

                // 3:
                Row(
                  spacing: 10,
                  children: [
                    Text("Day Reset Time",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),),
                    const Spacer(),
                    Text("00:00 AM",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 18.sp,
                      color: context.colors.scrim,
                    ),),
                    SvgPicture.asset(
                      "assets/icons/arrow_right.svg",
                      height: 20,
                      width: 20,
                      color: context.colors.scrim,
                    )
                  ],
                ),
              ],
            ),
          ),

          // 3:
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: context.colors.onPrimary,
            ),
            child: Column(
              spacing: 15,
              children: [
                // 1:
                Row(
                  spacing: 10,
                  children: [
                    Text("Restart All Progress",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),),
                    const Spacer(),
                    SvgPicture.asset(
                      "assets/icons/arrow_right.svg",
                      height: 20,
                      width: 20,
                      color: context.colors.scrim,
                    )
                  ],
                ),

                // 2:
                Row(
                  spacing: 10,
                  children: [
                    Text("Clear Cache",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),),
                    const Spacer(),
                    Text("45.8 MB",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 18.sp,
                      color: context.colors.scrim,
                    ),),
                    SvgPicture.asset(
                      "assets/icons/arrow_right.svg",
                      height: 20,
                      width: 20,
                      color: context.colors.scrim,
                    )
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}