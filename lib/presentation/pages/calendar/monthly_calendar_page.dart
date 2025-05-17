import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../blocs/calendar/calendar_bloc.dart';
import '../../blocs/calendar/calendar_event.dart';
import '../../blocs/calendar/calendar_state.dart';

class MonthlyCalendarPage extends StatefulWidget {
  final DateTime initialMonth;

  const MonthlyCalendarPage({super.key, required this.initialMonth});

  @override
  State<MonthlyCalendarPage> createState() => _MonthlyCalendarPageState();
}

class _MonthlyCalendarPageState extends State<MonthlyCalendarPage> {
  late DateTime _currentMonth;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _currentMonth = widget.initialMonth;
    _pageController = PageController(
      initialPage: (_currentMonth.year - 2024) * 12 + _currentMonth.month - 1,
    );
    context
        .read<CalendarBloc>()
        .add(LoadCurrentMonthMoodData(date: _currentMonth));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width - 48,
      margin:
          const EdgeInsetsDirectional.symmetric(horizontal: 24, vertical: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          //! timer_navigation:
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () => _pageController.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                ),
                child: Icon(Icons.keyboard_arrow_left, size: 28.sp),
              ),
              Text(
                "${DateFormat('MMMM').format(_currentMonth)}, ${_currentMonth.year}",
                style: GoogleFonts.urbanist(
                  color: const Color(0xff212121),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              InkWell(
                onTap: () => _pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                ),
                child: Icon(Icons.keyboard_arrow_right, size: 28.sp),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(color: Color(0xffEEEEEE)),
          ),

          //! week_days:
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                  .map((day) => SizedBox(
                        width: (MediaQuery.of(context).size.width - 80) / 7,
                        child: Text(
                          day,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.urbanist(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),

          //! calendar_grid:
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                final yearOffset = index ~/ 12;
                final monthIndex = index % 12;
                final newMonth = DateTime(2024 + yearOffset, monthIndex + 1, 1);

                setState(() => _currentMonth = newMonth);

                context
                    .read<CalendarBloc>()
                    .add(LoadCurrentMonthMoodData(date: newMonth));
              },
              itemCount: 12 * 10,
              itemBuilder: (context, pageIndex) => _buildCalendar(
                DateTime(_currentMonth.year, (pageIndex % 12) + 1, 1),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              "Tap mood to see more details",
              style: GoogleFonts.urbanist(
                fontSize: 12.sp,
                color: const Color(0xff616161),
                fontWeight: FontWeight.w500,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCalendar(DateTime month) {
    final firstDay = DateTime(month.year, month.month, 1);
    final lastDay = DateTime(month.year, month.month + 1, 0);
    final daysInMonth = lastDay.day;
    final startWeekday = firstDay.weekday;

    return BlocBuilder<CalendarBloc, MoodDataState>(
      builder: (context, state) {
        final moods = state is MoodDataLoaded ? state.moods : [];
        final moodMap = {for (var m in moods) m.date: m};

        return GridView.builder(
          padding: EdgeInsets.zero,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 0.5,
          ),
          itemCount: daysInMonth + startWeekday - 1 + 7 - lastDay.weekday,
          itemBuilder: (context, index) {
            if (index < startWeekday - 1) {
              return _buildInactiveDay(
                lastDay.subtract(Duration(days: startWeekday - index - 2)).day,
              );
            }

            final day = index - startWeekday + 2;
            final date = DateTime(month.year, month.month, day);
            final mood = moodMap[DateFormat('yyyy-MM-dd').format(date)]?.mood;

            return _buildDayCell(day.toString(), mood);
          },
        );
      },
    );
  }

  Widget _buildDayCell(String day, String? mood) {
    return InkWell(
      onTap: () {},
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 4, right: 4),
            child: _getMoodIcon(mood),
          ),
          Text(
            day,
            style: GoogleFonts.urbanist(
              color: const Color(0xff212121),
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInactiveDay(int day) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 4),
          child: SvgPicture.asset("assets/icons/mood_placeholder.svg"),
        ),
        Text(
          "$day",
          style: GoogleFonts.urbanist(
            color: const Color(0xffBDBDBD),
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }

  Widget _getMoodIcon(String? mood) {
    switch (mood?.toLowerCase()) {
      case 'bad':
        return SvgPicture.asset("assets/pack/1_1.svg");
      case 'not good':
        return SvgPicture.asset("assets/pack/1_2.svg");
      case 'okay':
        return SvgPicture.asset("assets/pack/1_3.svg");
      case 'good':
        return SvgPicture.asset("assets/pack/1_4.svg");
      case 'great':
        return SvgPicture.asset("assets/pack/1_5.svg");
      default:
        return SvgPicture.asset("assets/icons/mood_placeholder.svg");
    }
  }
}
