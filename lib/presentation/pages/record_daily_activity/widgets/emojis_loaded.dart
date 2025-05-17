import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import '../../../blocs/daily_activity/daily_activity_bloc.dart';
import '../../../blocs/daily_activity/daily_activity_event.dart';
import '../../../blocs/daily_activity/daily_activity_state.dart';

Widget buildCategoriesList(DailyActivityLoaded state, BuildContext context) {
  return ListView.builder(
    itemCount: state.categories.length,
    itemBuilder: (context, index) {
      final category = state.categories[index];
      String capitalize(String s) => s[0].toUpperCase() + s.substring(1);
      final isExpanded = state.expandedStates[category.categoryName] ?? true;

      return Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: context.colors.onPrimary,
        ),
        child: Column(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  capitalize(category.categoryName),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                    color: context.colors.scrim,
                  ),
                ),
                const Spacer(),
                SvgPicture.asset(
                  "assets/icons/plus.svg",
                  color: context.colors.primary,
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    context.read<DailyActivityBloc>().add(
                        ToggleCategoryExpansion(
                            category.categoryName.toLowerCase()));
                  },
                  child: SvgPicture.asset(
                    isExpanded
                        ? "assets/icons/arrow_up.svg"
                        : "assets/icons/arrow_down2.svg",
                    height: 24,
                    width: 24,
                    color: context.colors.scrim,
                  ),
                ),
              ],
            ),
            if (isExpanded)
              Divider(
                thickness: 1,
                color: context.colors.dividerLight,
              ),
            if (isExpanded)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: category.emojis.length,
                itemBuilder: (context, index) {
                  final emoji = category.emojis[index];
                  final key =
                      '${category.categoryName.toLowerCase()}-${emoji.text}';
                  final isSelected = state.selectedEmojis.contains(key);

                  return InkWell(
                    borderRadius: BorderRadius.circular(100),
                    onTap: () {
                      LogService.i("Tapping emoji: $key");

                      context.read<DailyActivityBloc>().add(
                            ToggleEmojiSelection(
                                category.categoryName.toLowerCase(),
                                emoji.text),
                          );
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? context.colors.primary
                                : Colors.transparent,
                            shape: BoxShape.circle,
                            border: Border.all(
                              width: 1,
                              color: isSelected
                                  ? Colors.transparent
                                  : context.colors.dividerLight,
                            ),
                          ),
                          child: Text(
                            emoji.icon,
                            style: TextStyle(fontSize: 24.sp),
                          ),
                        ),
                        Text(
                          emoji.text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 12.sp, color: context.colors.scrim),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            const SizedBox(height: 10),
          ],
        ),
      );
    },
  );
}
