import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/streaks_count/streak_count_bloc.dart';
import 'package:mood_tracker/presentation/blocs/streaks_count/streak_count_state.dart';
import '../../blocs/streaks_count/streak_count_event.dart';
import 'activity_count/activity_count.dart';
import 'activity_count/best_worst.dart';
import 'components/average_daily_mood.dart';
import 'mood_chart/mood_chart.dart';
import 'components/mood_stability.dart';
import 'components/top_item.dart';
import 'mood_count/mood_count.dart';


class Insights extends StatefulWidget {
  const Insights({super.key});

  @override
  State<Insights> createState() => _InsightsState();
}

class _InsightsState extends State<Insights> {
  
  @override
  void initState() {
    super.initState();
    context.read<StreakCountBloc>().add(LoadLifeTimeDaysEvent());
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StreakCountBloc,StreakCountState>(
      builder: (context,state) {
        String lifetimeText = "-";
        int longestStreakText = 0;
        int currentStreakText = 0;

        if (state is StreakCountLoading) {
          lifetimeText = "...";
          longestStreakText = 0;
          currentStreakText = 0;
        }
        if (state is StreakCountLoaded) {
          lifetimeText = state.lifetime;
          longestStreakText = state.longestStreak;
          currentStreakText = state.currentStreak;
        }

        return Scaffold(
          backgroundColor: const Color(0xffF5F5F5),
          appBar: AppBar(
            surfaceTintColor: context.colors.onSecondary,
            backgroundColor: const Color(0xffF5F5F5),
            leading: Padding(
              padding: const EdgeInsets.only(left: 20, top: 10, bottom: 5),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset(
                  "assets/logo_white.png",
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
            centerTitle: true,
            title: Text(
              "Insights",
              style: GoogleFonts.urbanist(
                  fontSize: 18.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w600),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 24),
                child: InkWell(
                  child: SvgPicture.asset("assets/icons/dots.svg"),
                ),
              )
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
            child: Column(
              children: <Widget>[

                //! top_elements:
                 Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    TopItem(
                      title: longestStreakText.toString(),
                      subtitle: "Longest streak",
                      image: "assets/icons/spark.svg",
                    ),
                    TopItem(
                      title: currentStreakText.toString(),
                      subtitle: "Current streak",
                      image: "assets/icons/fire.svg",
                    ),
                    TopItem(
                      title:lifetimeText,
                      subtitle: "Lifetime days",
                      image: "assets/icons/calendar2.svg",
                    ),
                  ],
                ),

                //! mood_chart:
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: MoodChart(),
                ),

                //! mood_count:
                const MoodCount(),

                //! average_daily_mood:
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: AverageDailyMood(),
                ),

                //! mood_stability:
                const MoodStability(),

                //! activities_count:
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: ActivityCount(),
                ),

                //! best & worst:
                BestWorst(),
              ],
            ),
          ),
        );
      }
    );
  }
}
