import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/core/services/log_service.dart';

import '../../../core/services/select_day_format_date.dart';
import '../../blocs/daily_activity/daily_activity_bloc.dart';
import '../../blocs/daily_activity/daily_activity_event.dart';

class SelectDateBottomSheet extends StatefulWidget {
  @override
  _DatePickerBottomSheetState createState() => _DatePickerBottomSheetState();
}

class _DatePickerBottomSheetState extends State<SelectDateBottomSheet> {
  DateTime _selectedDate = DateTime.now();
  DateTime _currentMonth = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 24, vertical: 8),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Column(
        spacing: 16,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(),
          Text(
            'Select Date',
            style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: context.colors.scrim,
            ),
          ),

          Divider(
            thickness: 1,
            color: context.colors.dividerLight,
          ),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.colors.onPrimary,
              border: Border.all(width: 1, color: context.colors.dividerLight),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              spacing: 15,
              children: [
                // month_year:
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(100),
                      onTap: () {
                        _changeMonth(-1);
                      },
                      child: SvgPicture.asset(
                        "assets/icons/arrow_left.svg",
                        color: context.colors.scrim,
                      ),
                    ),
                    Text(
                      '${_getMonthName(_currentMonth.month)}, ${_currentMonth.year}',
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                        color: context.colors.scrim,
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(100),
                      onTap: () {
                        _changeMonth(1);
                      },
                      child: SvgPicture.asset(
                        "assets/icons/arrow_right2.svg",
                        color: context.colors.scrim,
                      ),
                    ),
                  ],
                ),

                // weekdays:
                Row(
                  children: ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su']
                      .map((day) => Expanded(
                            child: Center(
                              child: Text(
                                day,
                                style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18.sp,
                                  color: context.colors.scrim,
                                ),
                              ),
                            ),
                          ))
                      .toList(),
                ),

                // calendar:
                Column(
                  children: _buildCalendar(),
                ),
              ],
            ),
          ),

          // buttons:
          Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // cancel_button:
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(100),
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 20, vertical: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: context.colors.onSecondary,
                    ),
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.urbanist(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: context.colors.primary,
                      ),
                    ),
                  ),
                ),
              ),

              // continue_button:
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(100),
                  onTap: () {
                    // _selectedDate bu UI’da tanlangan DateTime
                    final sel = _selectedDate;
                    if (sel == null) return;

                    // yil‑oy‑kun qismini oling
                    final picked = DateTime(sel.year, sel.month, sel.day);

                    // BLoC’ga yuboring (agar kerak bo‘lsa)
                    context.read<DailyActivityBloc>().add(DateSelected(picked));
                    LogService.i("Selected Date: $picked");

                    // FeelingSelection sahifasiga push qiling,
//    bu gal ham DateTime obyekt va teg bilan
                    context.go(
                      "/feeling_selection",
                      extra: <String, dynamic>{
                        'selectedDate': picked,
                        'tag':
                            'picked', // o‘zingiz xohlagan matn, masalan “that”
                      },
                    );
                  },
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 20, vertical: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: context.colors.primary,
                    ),
                    child: Text(
                      'Continue',
                      style: GoogleFonts.urbanist(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: context.colors.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }

  List<Widget> _buildCalendar() {
    List<Widget> rows = [];
    List<DateTime> days = _getDaysInMonth(_currentMonth);

    for (int i = 0; i < days.length; i += 7) {
      List<DateTime> week =
          days.sublist(i, i + 7 > days.length ? days.length : i + 7);

      while (week.length < 7) {
        week.add(DateTime(0));
      }

      rows.add(
        Row(
          children: week.map((day) => _buildDayCell(day)).toList(),
        ),
      );
    }

    return rows;
  }

  Widget _buildDayCell(DateTime day) {
    if (day.year == 0) {
      return const Expanded(
        child: SizedBox.shrink(),
      );
    }

    bool isCurrentMonth = day.month == _currentMonth.month;
    bool isSelected = _selectedDate.day == day.day &&
        _selectedDate.month == day.month &&
        _selectedDate.year == day.year;

    return Expanded(
      child: GestureDetector(
        onTap: isCurrentMonth ? () => _selectDate(day) : null,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: isSelected ? context.colors.primary : Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '${day.day}',
              style: GoogleFonts.urbanist(
                color: isCurrentMonth
                    ? (isSelected
                        ? context.colors.onPrimary
                        : context.colors.scrim)
                    : context.colors.textLight,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _selectDate(DateTime day) {
    setState(() {
      _selectedDate = day;
    });
  }

  void _changeMonth(int delta) {
    setState(() {
      _currentMonth = DateTime(
        _currentMonth.year,
        _currentMonth.month + delta,
        1,
      );
    });
  }

  String _getMonthName(int month) {
    return [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ][month - 1];
  }

  List<DateTime> _getDaysInMonth(DateTime month) {
    List<DateTime> days = [];

    DateTime firstDay = DateTime(month.year, month.month, 1);

    int weekday = firstDay.weekday;

    if (weekday > 1) {
      DateTime prevMonth = DateTime(month.year, month.month - 1, 1);
      int daysInPrevMonth = DateTime(month.year, month.month, 0).day;
      for (int i = daysInPrevMonth - (weekday - 2); i <= daysInPrevMonth; i++) {
        days.add(DateTime(prevMonth.year, prevMonth.month, i));
      }
    }

    int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    for (int i = 1; i <= daysInMonth; i++) {
      days.add(DateTime(month.year, month.month, i));
    }

    int totalCells = days.length >= 35 ? 42 : 35;
    if (days.length < totalCells) {
      DateTime nextMonth = DateTime(month.year, month.month + 1, 1);
      for (int i = 1; i <= totalCells - days.length; i++) {
        days.add(DateTime(nextMonth.year, nextMonth.month, i));
      }
    }

    return days;
  }
}
