import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/core/services/current_time_picker.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/presentation/blocs/feeling_seelction/feeling_selection_bloc.dart';
import 'package:mood_tracker/presentation/blocs/feeling_seelction/feeling_selection_event.dart';
import 'bmi_chart/gauges_chart.dart';

class FeelingSelectionPage extends StatefulWidget {
  const FeelingSelectionPage({Key? key}) : super(key: key);

  @override
  _FeelingSelectionPageState createState() => _FeelingSelectionPageState();
}

class _FeelingSelectionPageState extends State<FeelingSelectionPage> {
  String selectedText = 'Okay';

  Color _getButtonColor(String text, BuildContext context) {
    switch (text) {
      case 'Bad':
        return const Color(0xFFF54336);
      case 'Not Good':
        return const Color(0xFFFF981F);
      case 'Okay':
        return const Color(0xFFFFC02D);
      case 'Good':
        return const Color(0xFF8BC255);
      case 'Great':
        return const Color(0xFF4AAF57);
      default:
        return context.colors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final moodBloc = context.read<FeelingSelectionBloc>();
    final selectedMood =
        context.watch<FeelingSelectionBloc>().state.selectedMood;

    final data = GoRouterState.of(context).extra as Map<String, dynamic>?;
    final rawDate = data?['selectedDate'] as DateTime?;
    final tag = data?['tag'] as String? ?? '';
    final currentTime = DateFormat.Hm().format(DateTime.now());

    String dateLabel = '';
    if (rawDate != null) {
      final now = DateTime.now();
      final isToday = rawDate.year == now.year &&
          rawDate.month == now.month &&
          rawDate.day == now.day;
      final fmt = DateFormat('MMM d').format(rawDate);
      dateLabel =
          isToday ? 'Today, $fmt' : DateFormat('MMM d, y').format(rawDate);
    }

    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        leading: Padding(
          padding: const EdgeInsets.all(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(100),
            onTap: () => context.go('/'),
            child: SvgPicture.asset('assets/icons/remove.svg'),
          ),
        ),
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15,
          children: [
            Row(
              spacing: 5,
              children: [
                Text(
                  dateLabel,
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    color: context.colors.scrim,
                    fontSize: 20.sp,
                  ),
                ),
                SvgPicture.asset(
                  "assets/icons/calendar.svg",
                  color: context.colors.scrim,
                ),
              ],
            ),
            Row(
              spacing: 5,
              children: [
                Text(
                  "$currentTime",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    color: context.colors.scrim,
                    fontSize: 20.sp,
                  ),
                ),
                SvgPicture.asset(
                  "assets/icons/clock.svg",
                  color: context.colors.scrim,
                ),
              ],
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 24, vertical: 8),
            child: SingleChildScrollView(
              child: Column(
                spacing: 20,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'How do you feel $tag day?',
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      color: context.colors.scrim,
                      fontSize: 25.sp,
                    ),
                  ),
                  BMIScreen(
                    onSelectedTextChanged: (text) {
                      moodBloc.add(MoodSelected(text));
                      setState(() => selectedText = text);
                    },
                  ),
                ],
              ),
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
              child: GestureDetector(
                onTap: () {
                  context.push('/daily_activity');
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1000),
                    color: _getButtonColor(selectedText, context),
                  ),
                  child: Text(
                    'I feel $selectedText',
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
      ),
    );
  }
}
