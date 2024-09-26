import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mood_tracker/constants/global.dart';

class Terms extends StatelessWidget {
  const Terms({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xffFFFFFF),
        title: Text(
          "Terms of Service",
          style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              color: const Color(0xff212121),
              height: 1.6,
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back,
              size: 28.sp,
            ),
            onPressed: () {
              context.pop();
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  "Effective Date: December 20, 2024",
                  style: GoogleFonts.urbanist(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff212121),
                      height: 1.4),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  child: Text(
                    'These Terms of Service ("Terms") govern your use of the Gimpact mobile application (the "App") developed and operated by Gimpact, LLC ("Gimpact," "we," or "us"). By accessing or using the App, you agree to be bound by these Terms.',
                    style: GoogleFonts.urbanist(
                        color: const Color(0xff424242),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.6),
                  ),
                ),
                Text(
                  "1. Use of the App:",
                  style: GoogleFonts.urbanist(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff212121),
                      height: 1.4),
                ),
                Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 24),
                    child: Column(children: [
                      orderedListItem(
                          "You must be at least 13 years old to use the App."),
                      orderedListItem(
                          "You are responsible for maintaining the confidentiality of your account information and password."),
                      orderedListItem(
                          "You are responsible for all activity that occurs under your account."),
                      orderedListItem(
                          "You agree not to use the App for any illegal or unauthorized purpose.")
                    ])),
                Text(
                  "2. Intellectual Property:",
                  style: GoogleFonts.urbanist(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff212121),
                      height: 1.4),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  child: Text(
                    'The App and all content contained therein, including trademarks, copyrights, and other intellectual property rights, are the property of Gimpact or its licensors.',
                    style: GoogleFonts.urbanist(
                        color: const Color(0xff424242),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.6),
                  ),
                ),
                Text(
                  "3. Termination:",
                  style: GoogleFonts.urbanist(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff212121),
                      height: 1.4),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  child: Text(
                    'We may terminate your access to the App for any reason, at any time, without notice.',
                    style: GoogleFonts.urbanist(
                        color: const Color(0xff424242),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.6),
                  ),
                ),
                Text(
                  "4. Disclaimer:",
                  style: GoogleFonts.urbanist(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff212121),
                      height: 1.4),
                ),
                 Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 24),
                    child: Column(children: [
                      orderedListItem('The App is provided "as is" and without warranties of any kind, express or implied.'),
                      orderedListItem("Gimpact disclaims all liability for any damages arising out of or related to your use of the App.")
                    ])),
                    Text(
                  "5. Limitation of Liability:",
                  style: GoogleFonts.urbanist(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff212121),
                      height: 1.4),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  child: Text(
                    'In no event shall Gimpact be liable for any indirect, incidental, consequential, or punitive damages arising out of or related to your use of the App.',
                    style: GoogleFonts.urbanist(
                        color: const Color(0xff424242),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.6),
                  ),
                ),
                Text(
                  "6. Governing Law:",
                  style: GoogleFonts.urbanist(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff212121),
                      height: 1.4),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  child: Text(
                    'These Terms shall be governed by and construed in accordance with the laws of the State of California, United States.',
                    style: GoogleFonts.urbanist(
                        color: const Color(0xff424242),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.6),
                  ),
                ),
                Text(
                  "7. Entire Agreement:",
                  style: GoogleFonts.urbanist(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff212121),
                      height: 1.4),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  child: Text(
                    'These Terms constitute the entire agreement between you and Gimpact regarding your use of the App.',
                    style: GoogleFonts.urbanist(
                        color: const Color(0xff424242),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.6),
                  ),
                ),
                 Text(
                  "8. Contact Us:",
                  style: GoogleFonts.urbanist(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff212121),
                      height: 1.4),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  child: Text(
                    'If you have any questions about these Terms, please contact us at $defaultEmail',
                    style: GoogleFonts.urbanist(
                        color: const Color(0xff424242),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.6),
                  ),
                ),
              ])),
    );
  }

  Widget orderedListItem(text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          ".   ",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Expanded(
          child: Text(text,
              style: GoogleFonts.urbanist(
                  color: const Color(0xff424242),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  height: 1.6)),
        ),
      ],
    );
  }
}
