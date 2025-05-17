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

class BestWorst extends StatefulWidget {
  const BestWorst({Key? key}) : super(key: key);

  @override
  _BestWorstState createState() => _BestWorstState();
}

class _BestWorstState extends State<BestWorst> {
  bool _isGoodExpanded = false;
  bool _isBadExpanded = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FilteredActivityCountBloc()..add(LoadFilteredActivities()),
      child: Container(
        padding:
            const EdgeInsetsDirectional.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: context.colors.onPrimary,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Best & Worst",
              style: GoogleFonts.urbanist(
                color: context.colors.scrim,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Divider(
              thickness: 1,
              color: context.colors.dividerLight,
            ),
            const SizedBox(height: 8),

            //! good_part:
            _buildMoodSection(
              context,
              "Good",
              context.colors.primary,
              _isGoodExpanded,
              () => setState(() => _isGoodExpanded = !_isGoodExpanded),
            ),
            const SizedBox(height: 12),

            //! bad_part:
            _buildMoodSection(
              context,
              "Bad",
              context.colors.error,
              _isBadExpanded,
              () => setState(() => _isBadExpanded = !_isBadExpanded),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodSection(
    BuildContext context,
    String mood,
    Color badgeColor,
    bool expanded,
    VoidCallback onToggle,
  ) {
    return BlocBuilder<FilteredActivityCountBloc, FilteredActivityCountState>(
      builder: (context, state) {
        if (state is FilteredActivityCountLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is FilteredActivityCountError) {
          return Text(state.message);
        }
        if (state is FilteredActivityCountLoaded) {
          final rawList = mood == "Good" ? state.goodEmojis : state.badEmojis;
          final items = _processActivities(rawList);
          final displayItems = expanded ? items : items.take(4).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  text: "When you were feeling",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 15.sp,
                    color: context.colors.scrim,
                  ),
                  children: [
                    TextSpan(
                      text: " ${mood.toLowerCase()}...",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                        color: badgeColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              _buildActivityGrid(context, displayItems, badgeColor),

              //! show_more:
              if (items.length > 4)
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: onToggle,
                    child: Text(
                      expanded ? "Show less" : "Show more",
                      style: GoogleFonts.urbanist(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: context.colors.primary,
                      ),
                    ),
                  ),
                ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  List<ActivityCountItem> _processActivities(
      List<ActivityCountModel> activities) {
    final counts = <String, int>{};
    final labels = <String, String>{};

    for (var activity in activities) {
      counts[activity.emojiIcon] = (counts[activity.emojiIcon] ?? 0) + 1;
      labels[activity.emojiIcon] = activity.emojiText;
    }

    final items = counts.entries
        .map((e) => ActivityCountItem(
              emoji: e.key,
              label: labels[e.key]!,
              value: e.value,
            ))
        .toList();

    items.sort((a, b) => b.value.compareTo(a.value));
    return items;
  }

  Widget _buildActivityGrid(
    BuildContext context,
    List<ActivityCountItem> items,
    Color badgeColor,
  ) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 6,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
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
                  child: Text(
                    item.emoji,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
                Positioned(
                  top: -6,
                  right: -6,
                  child: Container(
                    padding: const EdgeInsets.all(10),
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
            const SizedBox(height: 4),
            Text(
              item.label,
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w500,
                fontSize: 14.sp,
                color: context.colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        );
      },
    );
  }
}
