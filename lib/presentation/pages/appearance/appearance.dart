import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/appearance/widget/appearance_widget.dart';

class AppAppearance extends StatefulWidget {
  const AppAppearance({super.key});

  @override
  State<AppAppearance> createState() => _AppAppearanceState();
}

class _AppAppearanceState extends State<AppAppearance> {
  callAccountPage() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onSecondary,
      appBar: AppBar(
        backgroundColor: context.colors.onSecondary,
        title: Text(
          "App Appearance",
          style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              color: const Color(0xff212121),
              height: 1.4,
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: Padding(
          padding:
              const EdgeInsetsDirectional.only(start: 24, top: 15, bottom: 15),
          child: GestureDetector(
            onTap: () {
              callAccountPage();
            },
            child: SvgPicture.asset(
              "assets/icons/arrow_left_long.svg",
              height: 28,
              width: 28,
            ),
          ),
        ),
      ),
      body: const SingleChildScrollView(
        child: Padding(
            padding:
                EdgeInsetsDirectional.symmetric(horizontal: 24, vertical: 8),
            child: AppearanceWidget()),
      ),
    );
  }
}
