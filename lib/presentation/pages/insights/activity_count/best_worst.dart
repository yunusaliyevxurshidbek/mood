import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/data/models/insight_models/best_activities_model.dart';
import 'package:mood_tracker/data/models/insight_models/worst_activities_model.dart';

class BestWorst extends StatelessWidget {
  BestWorst({super.key});

  final List<BestActivitiesModel> bests = [
    BestActivitiesModel(emoji: '✈️', label: 'Traveling', value: 141),
    BestActivitiesModel(emoji: '👨‍👩‍👦', label: 'Family', value: 138),
    BestActivitiesModel(emoji: '🛁', label: 'Self-Care', value: 126),
    BestActivitiesModel(emoji: '⏳', label: 'Focus Time', value: 119),
    BestActivitiesModel(emoji: '☀️', label: 'Sunny', value: 112),
    BestActivitiesModel(emoji: '🏃‍♂️', label: 'Running', value: 105),
    BestActivitiesModel(emoji: '📅', label: 'Meeting', value: 201),
    BestActivitiesModel(emoji: '📚', label: 'Classes', value: 197),
    BestActivitiesModel(emoji: '🏋️‍♂️', label: 'Exercise', value: 183),
    BestActivitiesModel(emoji: '💤', label: 'Nap', value: 175),
    BestActivitiesModel(emoji: '🌻', label: 'Gardening', value: 160),
    BestActivitiesModel(emoji: '🥗', label: 'Dinner', value: 152),
  ];

  final List<WorstActivitiesModel> worsts = [
    WorstActivitiesModel(emoji: '📌', label: 'Deadline', value: 141),
    WorstActivitiesModel(emoji: '📝', label: 'Exams', value: 138),
    WorstActivitiesModel(emoji: '🤒', label: 'Ilnesses', value: 126),
    WorstActivitiesModel(emoji: '🌃', label: 'Late Night', value: 119),
    WorstActivitiesModel(emoji: '☀️', label: 'Sunny', value: 112),
    WorstActivitiesModel(emoji: '🏃‍♂️', label: 'Running', value: 105),
    WorstActivitiesModel(emoji: '📅', label: 'Meeting', value: 201),
    WorstActivitiesModel(emoji: '📚', label: 'Classes', value: 197),
    WorstActivitiesModel(emoji: '🏋️‍♂️', label: 'Exercise', value: 183),
    WorstActivitiesModel(emoji: '💤', label: 'Nap', value: 175),
    WorstActivitiesModel(emoji: '🌻', label: 'Gardening', value: 160),
    WorstActivitiesModel(emoji: '🥗', label: 'Dinner', value: 152),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          //! top_part:
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Best & Worst",
                style: GoogleFonts.urbanist(
                  color: context.colors.scrim,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                spacing: 5,
                children: [
                  Text("View more",style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    color: context.colors.greyScale700,
                    fontSize: 14.sp,
                  ),),
                  SvgPicture.asset(
                      "assets/icons/arrow_right.svg",
                      color: context.colors.greyScale700,
                  )
                ],
              ),
            ],
          ),
          Divider(thickness: 1,color: context.colors.dividerLight,),

          //! feeling_good:
          Text.rich(
            TextSpan(
              text: "When you were feeling",
              style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w600,
                  fontSize: 15.sp,
                  color: context.colors.scrim
              ),
              children: [
                TextSpan(
                  text: " good...",
                  style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      color: context.colors.primary,
                  ),
                )
              ],
            ),

          ),

          const SizedBox(height: 5,),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 5,
              mainAxisSpacing: 10,
              childAspectRatio: 0.85,
            ),
            itemCount: 4,
            itemBuilder: (context, index) {
              final item = bests[index];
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

          const SizedBox(height: 5,),


          //! feeling_down:
          Text.rich(
            TextSpan(
              text: "When you were feeling",
              style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w600,
                  fontSize: 15.sp,
                  color: context.colors.scrim
              ),
              children: [
                TextSpan(
                  text: " down...",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 15.sp,
                    color: context.colors.alert,
                  ),
                )
              ],
            ),

          ),

          const SizedBox(height: 5,),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 5,
              mainAxisSpacing: 10,
              childAspectRatio: 0.85,
            ),
            itemCount: 4,
            itemBuilder: (context, index) {
              final item = worsts[index];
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
                            color: context.colors.alert,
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

        ],
      ),
    );
  }
}
