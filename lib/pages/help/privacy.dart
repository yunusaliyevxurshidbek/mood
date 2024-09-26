import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/global.dart';

class Privacy extends StatelessWidget {
  const Privacy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xffFFFFFF),
        title: Text(
          "Privacy Policy",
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
                "Effective Date: December 19, 2024",
                style: GoogleFonts.urbanist(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff212121),
                    height: 1.4),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                child: Text(
                  'Gimpact, LLC ("Gimpact," "we," or "us") respects the privacy of its users ("you" or "your"). This Privacy Policy describes how we collect, use, disclose, and store your information when you use our mobile application, Gimpact (the "App").',
                  style: GoogleFonts.urbanist(
                      color: const Color(0xff424242),
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.6),
                ),
              ),
              Text(
                "1. Information We Collect:",
                style: GoogleFonts.urbanist(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff212121),
                    height: 1.4),
              ),
              Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  child: Column(
                    children: [
                      orderedListItem(
                          "Account Information: When you create an account, we collect your email address and a nickname you choose to use within the app."),
                      orderedListItem(
                          "Optional Information: You may optionally provide additional information such as your age and gender (demographic data)."),
                      orderedListItem(
                          "Usage Data: We collect information about your use of the App, such as your mood selections, activities tracked, and any notes you add.")
                    ],
                  )),
              Text(
                "2. How We Use Your Information:",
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
                        "We use your information to provide, operate, and maintain the App."),
                    orderedListItem(
                        "We use your information to personalize your experience and provide you with relevant insights."),
                    orderedListItem(
                        "We may use your information to send you marketing communications, but you can opt out of these at any time."),
                    orderedListItem(
                        "We may use your anonymized data for research and development purposes.")
                  ])),
              Text(
                "3. Information Sharing:",
                style: GoogleFonts.urbanist(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff212121),
                    height: 1.4),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                child: Column(
                  children: <Widget>[
                    Text(
                      'We will not share your personal information with third parties without your consent, except for the following limited circumstances:',
                      style: GoogleFonts.urbanist(
                          color: const Color(0xff424242),
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          height: 1.6),
                    ),
                    orderedListItem(
                        "Service Providers: We may share your information with third-party service providers who help us operate the App. These providers are obligated to keep your information confidential."),
                    orderedListItem(
                        "Legal Requirements: We may disclose your information if required by law or to protect the rights and safety of ourselves or others.")
                  ],
                ),
              ),
              Text(
                "4. Data Security:",
                style: GoogleFonts.urbanist(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff212121),
                    height: 1.4),
              ),
              Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  child: Column(children: <Widget>[
                    orderedListItem(
                        "We take reasonable steps to protect your information from unauthorized access, disclosure, alteration, or destruction."),
                    orderedListItem(
                        "However, no internet transmission or electronic storage is 100% secure.")
                  ])),
              Text(
                "5. Your Choices:",
                style: GoogleFonts.urbanist(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff212121),
                    height: 1.4),
              ),
              Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  child: Column(children: <Widget>[
                    orderedListItem(
                        "You can access, update, or delete your information within the App settings."),
                    orderedListItem(
                        "You can opt out of receiving marketing communications from us.")
                  ])),
              Text(
                "6. Children's Privacy:",
                style: GoogleFonts.urbanist(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff212121),
                    height: 1.4),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                child: Text(
                  'Our App is not directed to children under the age of 13. We do not knowingly collect personal information from children under 13.',
                  style: GoogleFonts.urbanist(
                      color: const Color(0xff424242),
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.6),
                ),
              ),
              Text(
                "7. Changes to this Privacy Policy:",
                style: GoogleFonts.urbanist(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff212121),
                    height: 1.4),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                child: Text(
                  'We may update this Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on our website.',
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
                  'If you have any questions about this Privacy Policy, please contact us at $defaultEmail',
                  style: GoogleFonts.urbanist(
                      color: const Color(0xff424242),
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.6),
                ),
              ),
            ],
          )),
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
