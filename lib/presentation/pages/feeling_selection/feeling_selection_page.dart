import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

import 'bmi_chart/gauges_chart.dart';

class FeelingSelectionPage extends StatefulWidget {
  const FeelingSelectionPage({super.key});

  @override
  State<FeelingSelectionPage> createState() => _FeelingSelectionPageState();
}

class _FeelingSelectionPageState extends State<FeelingSelectionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        leading: Padding(
          padding: const EdgeInsets.all(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(100),
            onTap: (){
              context.go("/home");
            },
            child: SvgPicture.asset(
              "assets/icons/remove.svg",
            ),
          ),
        ),
        title: Text("Dec 18",style: GoogleFonts.urbanist(
          fontWeight: FontWeight.w600,
          color: context.colors.scrim,
          fontSize: 20.sp
        ),),
        centerTitle: true,
      ),
      body:  Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                // main_text:
                Text("How do you feel that day?",style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w700,
                  color: context.colors.scrim,
                  fontSize: 25.sp,
                ),),

                // chart:
                 BMIScreen(),


              ],
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              color: context.colors.onPrimary,
              child: GestureDetector(
                onTap: () {
                  // TODO:
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1000),
                    color: context.colors.primary,
                  ),
                  child: Text(
                    "I feel Good!",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      color: context.colors.onPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      )

    );
  }
}
