import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/presentation/blocs/calendar/calendar_bloc.dart';
import 'package:mood_tracker/presentation/blocs/calendar/calendar_state.dart';

import '../../../data/models/insight_models/average_daily_mood_model.dart';
import '../../blocs/calendar/calendar_event.dart';

class YearInPixelsPage extends StatefulWidget {
  final DateTime initialYear;

  const YearInPixelsPage({Key? key, required this.initialYear})
      : super(key: key);

  @override
  _YearInPixelsPageState createState() => _YearInPixelsPageState();
}

class _YearInPixelsPageState extends State<YearInPixelsPage> {
  late DateTime _currentYear;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _currentYear = widget.initialYear;
    _pageController = PageController(initialPage: 0);
    _loadYearData(_currentYear.year);
  }

  void _loadYearData(int year) {
    context.read<CalendarBloc>().add(LoadCurrentYearMoodData(year: year));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CalendarBloc, MoodDataState>(
      builder: (context, state) {
        final List<AverageDailyMoodModel> moodList =
            state is MoodDataLoaded ? state.moods : [];
        final moodMap = {for (var m in moodList) m.date: m.mood};

        return Container(
          width: MediaQuery.of(context).size.width - 48,
          height: MediaQuery.of(context).size.height,
          margin: const EdgeInsetsDirectional.symmetric(
              horizontal: 24, vertical: 20),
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
                  IconButton(
                    icon: Icon(Icons.keyboard_arrow_left, size: 28.sp),
                    onPressed: () => _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                  ),
                  Text(
                    "${_currentYear.year}",
                    style: GoogleFonts.urbanist(
                      color: const Color(0xff212121),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.keyboard_arrow_right, size: 28.sp),
                    onPressed: () => _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: Divider(color: Color(0xffEEEEEE)),
              ),

              //! months:
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  '',
                  'J',
                  'F',
                  'M',
                  'A',
                  'M',
                  'J',
                  'J',
                  'A',
                  'S',
                  'O',
                  'N',
                  'D'
                ]
                    .map((m) => SizedBox(
                          width: 20,
                          height: 22,
                          child: Text(
                            m,
                            style: GoogleFonts.urbanist(
                              fontSize: 12.sp,
                              color: const Color(0xff616161),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ))
                    .toList(),
              ),

              //! year_grid
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: 10,
                  onPageChanged: (index) {
                    final newYear = DateTime(widget.initialYear.year + index);
                    setState(() => _currentYear = newYear);
                    _loadYearData(newYear.year);
                  },
                  itemBuilder: (context, _) => _buildYearGrid(moodMap),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Divider(color: Color(0xffEEEEEE)),
              ),

              //! moods_count:
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children:
                    List.generate(5, (i) => _buildMoodLegendItem(i, moodList)),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Text(
                  "Tap mood to see more details",
                  style: GoogleFonts.urbanist(
                    fontSize: 12.sp,
                    color: const Color(0xff616161),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildYearGrid(Map<String, String> moodMap) {
    const columns = 13;
    const rows = 31;
    return GridView.builder(
      padding: const EdgeInsets.only(top: 5, bottom: 10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        childAspectRatio: 0.6,
      ),
      itemCount: columns * rows,
      itemBuilder: (context, index) {
        final row = index ~/ columns;
        final col = index % columns;
        if (col == 0) {
          return _buildDayNumber(row + 1);
        }
        final month = col;
        final day = row + 1;
        final dateKey = DateFormat('yyyy-MM-dd')
            .format(DateTime(_currentYear.year, month, day));
        final mood = moodMap[dateKey] ?? 'None';
        final color = _moodColor(mood);
        return Container(
          margin: const EdgeInsets.only(bottom: 4, right: 4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
        );
      },
    );
  }

  Color _moodColor(String mood) {
    switch (mood) {
      case 'Bad':
        return const Color(0xFFF44336);
      case 'Not Good':
        return const Color(0xFFFF9800);
      case 'Okay':
        return const Color(0xFFFFC107);
      case 'Good':
        return const Color(0xFF8BC34A);
      case 'Great':
        return const Color(0xFF4CAF50);
      default:
        return Colors.grey.shade200;
    }
  }

  Widget _buildDayNumber(int day) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.only(bottom: 8),
      child: Text(
        '$day',
        style: GoogleFonts.urbanist(
          fontSize: 12.sp,
          color: const Color(0xff616161),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildMoodLegendItem(int index, List<AverageDailyMoodModel> moods) {
    const moodKeys = ['Bad', 'Not Good', 'Okay', 'Good', 'Great'];
    final key = moodKeys[index];
    final count = moods.where((m) => m.mood == key).length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            '$count',
            style: GoogleFonts.urbanist(
              fontSize: 14.sp,
              color: const Color(0xff212121),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SvgPicture.asset(
          'assets/pack/1_${index + 1}.svg',
          width: 48,
        ),
      ],
    );
  }
}
