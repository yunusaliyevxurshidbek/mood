import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/daily_activity/daily_activity_bloc.dart';
import 'package:mood_tracker/presentation/blocs/daily_activity/daily_activity_event.dart';
import 'package:mood_tracker/presentation/blocs/daily_activity/daily_activity_state.dart';
import 'package:mood_tracker/presentation/pages/record_daily_activity/widgets/emojis_loaded.dart';
import 'package:mood_tracker/presentation/pages/record_daily_activity/widgets/shimmer_loading.dart';

import '../../blocs/feeling_seelction/feeling_selection_bloc.dart';
import '../../blocs/feeling_seelction/feeling_selection_event.dart';

class DailyActivity extends StatefulWidget {
  const DailyActivity({super.key});

  @override
  State<DailyActivity> createState() => _DailyActivityState();
}

class _DailyActivityState extends State<DailyActivity> {
  @override
  void initState() {
    super.initState();
    context.read<DailyActivityBloc>().add(LoadCategories());
  }

  @override
  Widget build(BuildContext context) {
    final moodBloc = context.read<FeelingSelectionBloc>();
    final selectedMood =
        context.watch<FeelingSelectionBloc>().state.selectedMood;

    return Scaffold(
      backgroundColor: context.colors.onSecondary,
      appBar: AppBar(
        backgroundColor: context.colors.onSecondary,
        surfaceTintColor: context.colors.onSecondary,
        leading: GestureDetector(
          onTap: () => context.pop(context),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SvgPicture.asset(
              "assets/icons/remove.svg",
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "What have you done?",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w700,
                    fontSize: 25.sp,
                    color: context.colors.scrim,
                  ),
                ),
                SizedBox(height: 20.h),
                Expanded(
                  child: BlocBuilder<DailyActivityBloc, DailyActivityState>(
                    builder: (context, state) {
                      final List<String> defaultCategory = ["Emotions", "Work"];

                      if (state is DailyActivityLoading) {
                        return buildShimmerLoading(defaultCategory, context);
                      } else if (state is DailyActivityError) {
                        return Center(
                          child: Text("Error: ${state.error}"),
                        );
                      } else if (state is DailyActivityLoaded) {
                        return buildCategoriesList(state, context);
                      }

                      return const SizedBox();
                    },
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 24, vertical: 16),
              color: context.colors.onPrimary,
              child: BlocConsumer<DailyActivityBloc, DailyActivityState>(
                listener: (context, state) {
                  if (state is DailyActivityLoaded &&
                      state.saveSuccess == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Your mood & emojis saved!")),
                    );
                  } else if (state is DailyActivityLoaded &&
                      state.saveError != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Error: ${state.saveError}")),
                    );
                  }
                },
                builder: (context, state) {
                  final isSaving =
                      state is DailyActivityLoaded && state.isSaving;

                  return GestureDetector(
                    onTap: () {
                      context
                          .read<DailyActivityBloc>()
                          .add(const SaveSelectedEmojis());
                      moodBloc.add(
                          SaveMoodToFirestore(DateTime.now(), selectedMood));
                      context.push("/addmoredetails");
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 30),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(1000),
                        color: isSaving
                            ? context.colors.primary.withOpacity(0.7)
                            : context.colors.primary,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isSaving)
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: context.colors.onPrimary,
                              ),
                            )
                          else
                            Text(
                              "Continue",
                              style: GoogleFonts.urbanist(
                                fontWeight: FontWeight.w700,
                                color: context.colors.onPrimary,
                                fontSize: 14.sp,
                              ),
                            ),
                          if (isSaving) const SizedBox(width: 10),
                          if (isSaving)
                            Text(
                              "Saving...",
                              style: GoogleFonts.urbanist(
                                fontWeight: FontWeight.w700,
                                color: context.colors.onPrimary,
                                fontSize: 14.sp,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
