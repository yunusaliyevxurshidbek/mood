import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/average_daily_mood/average_daily_bloc.dart';
import 'package:mood_tracker/presentation/blocs/average_daily_mood/average_daily_event.dart';
import 'package:mood_tracker/presentation/pages/insights/charts/average_daily_mood_bar_chart.dart';
import 'package:mood_tracker/presentation/pages/insights/components/insight_shimmer_loading.dart';

import '../../../blocs/average_daily_mood/average_daily_state.dart';

class AverageDailyMood extends StatelessWidget {
  const AverageDailyMood({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: context.colors.onPrimary),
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
          Divider(
            thickness: 1,
            color: context.colors.dividerLight,
          ),
          SizedBox(
              height: 200,
              child: BlocProvider(
                  create: (_) =>
                      AverageDailyBloc()..add(LoadCurrentWeekMoodData()),
                  child: BlocBuilder<AverageDailyBloc, AverageDailyState>(
                    builder: (context, state) {
                      if (state is AverageDailyLoaded) {
                        return AverageMoodChart(moods: state.moodList);
                      } else if (state is AverageDailyError) {
                        return Text('Error: ${state.message}');
                      } else if (state is AverageDailyLoading) {
                        return insightShimmerLoading(context);
                      } else {
                        return Container();
                      }
                    },
                  ))),
        ],
      ),
    );
  }
}
