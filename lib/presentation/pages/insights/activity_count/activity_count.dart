import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/components/best_worst.dart';

import '../../../../data/models/insight_models/activity_count_model.dart';

class ActivityCount extends StatelessWidget {
   ActivityCount({super.key});

  final List<ActivityCountItem> activities = [
    ActivityCountItem(emoji: '📅', label: 'Meeting', value: 201),
    ActivityCountItem(emoji: '📚', label: 'Classes', value: 197),
    ActivityCountItem(emoji: '🏋️‍♂️', label: 'Exercise', value: 183),
    ActivityCountItem(emoji: '💤', label: 'Nap', value: 175),
    ActivityCountItem(emoji: '🌻', label: 'Gardening', value: 160),
    ActivityCountItem(emoji: '🥗', label: 'Dinner', value: 152),
    ActivityCountItem(emoji: '✈️', label: 'Traveling', value: 141),
    ActivityCountItem(emoji: '👨‍👩‍👦', label: 'Family', value: 138),
    ActivityCountItem(emoji: '🛁', label: 'Self-Care', value: 126),
    ActivityCountItem(emoji: '⏳', label: 'Focus Time', value: 119),
    ActivityCountItem(emoji: '☀️', label: 'Sunny', value: 112),
    ActivityCountItem(emoji: '🏃‍♂️', label: 'Running', value: 105),
  ];


  @override
  Widget build(BuildContext context) {
     return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
          color: context.colors.onPrimary,
          borderRadius: BorderRadius.circular(8.r)
      ),
       child: Column(
         spacing: 10,
         children: [
           //! top_part:
           Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               Text(
                 "Activity Count",
                 style: GoogleFonts.urbanist(
                   color: context.colors.scrim,
                   fontSize: 16.sp,
                   fontWeight: FontWeight.bold,
                 ),
               ),
               Container(
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(100),
                   color: context.colors.onPrimary,
                   border: Border.all(width: 1,color: context.colors.border),
                 ),
                 child: Padding(
                   padding: const EdgeInsets.all(10),
                   child: Row(
                     spacing: 10,
                     children: [
                       Text("All Activities",style: GoogleFonts.urbanist(
                         fontWeight: FontWeight.w600,
                         color: context.colors.scrim,
                         fontSize: 12.sp,
                       ),),
                       SvgPicture.asset(
                         "assets/icons/arrow_down.svg"
                       )
                     ],
                   ),
                 ),
               ),
             ],
           ),
           Divider(thickness: 1,color: context.colors.dividerLight,),

           //! activities_grid:
           GridView.builder(
             shrinkWrap: true,
             physics: const NeverScrollableScrollPhysics(),
             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
               crossAxisCount: 4,
               crossAxisSpacing: 5,
               mainAxisSpacing: 10,
               childAspectRatio: 0.85,
             ),
             itemCount: activities.length,
             itemBuilder: (context, index) {
               final item = activities[index];
               return Column(
                 children: [
                   Stack(
                     clipBehavior: Clip.none,
                     children: [
                       Container(
                         padding: const EdgeInsets.all(8),
                         decoration: BoxDecoration(
                           shape: BoxShape.circle,
                           border: Border.all(
                             color: context.colors.border,
                             width: 1,
                           ),
                         ),
                         child: Text(item.emoji, style:  const TextStyle(fontSize: 26)),
                       ),
                       Positioned(
                         top: -7,
                         right: -7,
                         child: Container(
                           padding:const EdgeInsets.all(8),
                           decoration: BoxDecoration(
                             borderRadius: BorderRadius.circular(100),
                             color: context.colors.primary,
                           ),
                           child: Text(
                             item.value.toString(),
                             style:  GoogleFonts.urbanist(
                                 color: context.colors.onPrimary,
                                 fontSize: 12.sp,
                                 fontWeight: FontWeight.w500,
                             ),
                           ),
                         ),
                       ),
                     ],
                   ),
                   Text(
                     item.label,
                     style:  GoogleFonts.urbanist(
                       fontWeight: FontWeight.w500,
                       color: context.colors.greyScale,
                       fontSize: 15.sp
                     ),
                     textAlign: TextAlign.center,
                     maxLines: 1,
                     overflow: TextOverflow.ellipsis,
                   )
                 ],
               );
             },
           ),

           const SizedBox(height: 5),

           //! shom_more:
           Center(
             child:Text("Show more...",style: GoogleFonts.urbanist(
               fontWeight: FontWeight.w600,
               color: context.colors.primary,
               fontSize: 16.sp
             ),)
           ),
         ],
       ),
    );
  }
}