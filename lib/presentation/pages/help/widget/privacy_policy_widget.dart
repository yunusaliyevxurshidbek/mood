import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

class PrivacyPolicyWidget extends StatefulWidget {
  const PrivacyPolicyWidget({super.key});

  @override
  State<PrivacyPolicyWidget> createState() => _PrivacyPolicyWidgetState();
}

class _PrivacyPolicyWidgetState extends State<PrivacyPolicyWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Column(
          spacing: 15,
          children: [
            Column(
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Effective Date: December 22, 2024',
                  style: GoogleFonts.urbanist(
                    fontSize: 18.sp,
                    color: context.colors.scrim,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'At Lumio, your privacy is important to us. This Privacy Policy explains how we collect, '
                  'use, and protect your personal information when you use our app.',
                  style: GoogleFonts.urbanist(
                    fontSize: 15.sp,
                    color: context.colors.greyScale,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            // 1:
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '1. Information We Collect',
                  style: GoogleFonts.urbanist(
                    fontSize: 18.sp,
                    color: context.colors.scrim,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Column(
                  spacing: 5,
                  children: [
                    Text(
                      "•   Personal information: When you sign up, we collect your name, email address, date of birth, "
                      "and other details you provide.",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "•   Health Data: We collect information about your menstrual cycle, symptoms, lifestyle habits, "
                      "and other health-related data to provide personalized services.",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "•   Usage Data: We collect information on how you interact with the app, including pages viewed, "
                      "features used, and time spent on the app.",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "•   Device Information: We collect data about your device, such as your device model, "
                      "operating system, and IP addres",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // 2:
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '2. How We Use Your Information',
                  style: GoogleFonts.urbanist(
                    fontSize: 18.sp,
                    color: context.colors.scrim,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Column(
                  spacing: 5,
                  children: [
                    Text(
                      "•   Personalization: We use your health data to provide personalized insights,reminders, and recommendations.Improvement: We analyze usage data ...",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    //! random_text:
                    Text(
                      "•   Health Data: We collect information about your menstrual cycle, symptoms, "
                      "lifestyle habits, and other health-related data to provide personalized services.",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "•   Usage Data: We collect information on how you interact with the app, including pages viewed, "
                      "features used, and time spent on the app.",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "•   Device Information: We collect data about your device, such as your device model, "
                      "operating system, and IP addres",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
