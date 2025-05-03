import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/charts/average_daily_mood_bar_chart.dart';

class AverageDailyMood extends StatelessWidget {
  const AverageDailyMood({super.key});

  @override
  Widget build(BuildContext context) {
     return Container(
       width: double.infinity,
       padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 16),
       decoration: BoxDecoration(
         borderRadius: BorderRadius.circular(8.r),
         color: context.colors.onPrimary
       ),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           Text(
             "Average Daily Mood",
             style: GoogleFonts.urbanist(
               color: context.colors.scrim,
               fontSize: 16.sp,
               fontWeight: FontWeight.bold,
             ),
           ),
           Divider(thickness: 1,color: context.colors.dividerLight,),
           SizedBox(
             height: 200,
               child: AverageMoodChart()
           ),
         ],
       ),
     );
  }
}