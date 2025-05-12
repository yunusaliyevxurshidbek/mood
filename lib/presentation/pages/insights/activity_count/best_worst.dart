import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/data/models/insight_models/best_activities_model.dart';
import 'package:mood_tracker/data/models/insight_models/worst_activities_model.dart';

import '../../../../data/models/insight_models/activity_count.dart';
import '../../../blocs/best_worst/best_worst_bloc.dart';
import '../../../blocs/best_worst/best_worst_event.dart';
import '../../../blocs/best_worst/best_worst_state.dart';

class BestWorst extends StatelessWidget {
  const BestWorst({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                children: [
                  Text(
                    "View more",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      color: context.colors.greyScale700,
                      fontSize: 14.sp,
                    ),
                  ),
                  SvgPicture.asset(
                    "assets/icons/arrow_right.svg",
                    color: context.colors.greyScale700,
                  )
                ],
              ),
            ],
          ),
          Divider(
            thickness: 1,
            color: context.colors.dividerLight,
          ),

          //! GOOD bloc section:
          BlocProvider(
            create: (_) => MoodFilterBloc()..add(LoadMoodActivities("Good")),
            child: _buildMoodSection(context, "Good", context.colors.primary),
          ),

          const SizedBox(height: 10),

          //! BAD bloc section:
          BlocProvider(
            create: (_) => MoodFilterBloc()..add(LoadMoodActivities("Bad")),
            child: _buildMoodSection(context, "Bad", context.colors.alert),
          ),
        ],
      ),
    );
  }

  Widget _buildMoodSection(BuildContext parentContext, String mood, Color color) {
    return Builder(
      builder: (context) => BlocBuilder<MoodFilterBloc, MoodFilterState>(
        builder: (context, state) {
          if (state is MoodFilterLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MoodFilterError) {
            return Text(state.message);
          } else if (state is MoodFilterLoaded) {
            final activities = _processActivities(state.goodActivities);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: "When you were feeling",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      color: parentContext.colors.scrim,
                    ),
                    children: [
                      TextSpan(
                        text: " ${mood.toLowerCase()}...",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          color: color,
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                _buildActivityGrid(context, activities, color),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  List<ActivityCountItem> _processActivities(List<ActivityCountModel> activities) {
    final counts = <String, int>{};
    final labels = <String, String>{};

    for (final activity in activities) {
      counts[activity.emojiIcon] = (counts[activity.emojiIcon] ?? 0) + 1;
      labels[activity.emojiIcon] = activity.emojiText;
    }

    return counts.entries
        .map((e) => ActivityCountItem(
      emoji: e.key,
      label: labels[e.key] ?? "",
      value: e.value,
    ))
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value))
      ..take(4);
  }

  Widget _buildActivityGrid(
      BuildContext context, List<ActivityCountItem> items, Color badgeColor) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 5,
        mainAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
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
                  child: Text(item.emoji, style: const TextStyle(fontSize: 26)),
                ),
                Positioned(
                  top: -7,
                  right: -7,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: badgeColor,
                    ),
                    child: Text(
                      item.value.toString(),
                      style: GoogleFonts.urbanist(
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
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w500,
                color: context.colors.greyScale,
                fontSize: 15.sp,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
          ],
        );
      },
    );
  }
}

class ActivityCountItem {
  final String emoji;
  final String label;
  final int value;

  ActivityCountItem({
    required this.emoji,
    required this.label,
    required this.value,
  });
}
