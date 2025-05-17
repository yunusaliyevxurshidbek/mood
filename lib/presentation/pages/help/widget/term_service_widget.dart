import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

class TermsServiceWidget extends StatefulWidget {
  const TermsServiceWidget({super.key});

  @override
  State<TermsServiceWidget> createState() => _TermsServiceWidgetState();
}

class _TermsServiceWidgetState extends State<TermsServiceWidget> {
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
                  'Effective Date: December 20, 2024',
                  style: GoogleFonts.urbanist(
                    fontSize: 18.sp,
                    color: context.colors.scrim,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'These Terms of Service ("Terms") govern your use of the Lumio mobile application (the "App") developed and operated by Lumio, LLC ("Lumio," "we," or "us"). By accessing or using the App, you agree to be bound by these Terms.',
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
                  '1. Use of the App',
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
                      "•  You must be at least 13 years old to use the App",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "•   You are responsible for maintaining the confidentiality of your account information and password.",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "•   You are responsible for all activity that occurs under your account.",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: context.colors.greyScale,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "•   You agree not to use the App for any illegal or unauthorized purpose.",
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
                  '2. Intellectual Property:',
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
                      "•   The App and all content contained therein, including trademarks, copyrights, and other intellectual property rights, are the property of Lumio or its licensors.",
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

            // 3:
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '3. Termination:',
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
                      "•   We may terminate your access to the App for any reason, at any time, without notice.",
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
