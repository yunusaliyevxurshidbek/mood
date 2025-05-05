import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/mood_count/mood_count_tab1.dart';
import '../components/month_navigator.dart';
import '../components/week_navigator.dart';
import '../components/year_navigator.dart';
import 'mood_count_tab2.dart';
import 'mood_count_tab3.dart';

class MoodCount extends StatefulWidget {
  const MoodCount({super.key});

  @override
  State<MoodCount> createState() => _MoodCountState();
}

class _MoodCountState extends State<MoodCount> with TickerProviderStateMixin{
  late TabController _topTabController;
  late TabController _tabController;
  DateTime selectedDate = DateTime.now();
  int selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _topTabController = TabController(length: 3, vsync: this);
    _topTabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _topTabController.dispose();
    _tabController.dispose();
    super.dispose();
  }
  void _changeWeek(DateTime newDate) {
    setState(() {
      selectedDate = newDate;
    });
  }

  void _changeMonth(DateTime newDate) {
    setState(() {
      selectedDate = newDate;
    });
  }
  void _changeYear(DateTime newDate) {
    setState(() {
      selectedDate = newDate;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.r),
        color: context.colors.onPrimary,
      ),
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //! top_tab_bar:
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Mood Count",
                style: GoogleFonts.urbanist(
                  color: const Color(0xff212121),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.r),
                  color: context.colors.onSecondary,
                ),
                child: Row(
                  children: List.generate(3, (index) {
                    final isSelected = _topTabController.index == index;
                    final iconPaths = [
                      "assets/icons/chart4.svg",
                      "assets/icons/chart5.svg",
                      "assets/icons/chart6.svg"
                    ];
                    return GestureDetector(
                      onTap: () => _topTabController.animateTo(index),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        height: 32,
                        decoration: BoxDecoration(
                          color: isSelected ? context.colors.primary : context.colors.onSecondary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                        child: SvgPicture.asset(
                          iconPaths[index],
                          color: isSelected ? context.colors.onPrimary : context.colors.component,
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),


          const Divider(color: Color(0xffEEEEEE)),


          //! timer_tab_bar:
          Container(
            height: 42,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xffF5F5F5),
              borderRadius: BorderRadius.circular(6),
            ),
            child: TabBar(
              controller: _tabController,
              isScrollable: false,
              labelPadding: EdgeInsets.zero,
              indicatorPadding: EdgeInsets.zero,
              indicatorColor: Colors.transparent,
              dividerHeight: 0,
              tabs: List.generate(4, (index) {
                final labels = ['Weekly', 'Monthly', 'Yearly', 'Lifetime'];
                final isSelected = _tabController.index == index;
                return Tab(
                  child: Container(
                    alignment: Alignment.center,
                    height: 42,
                    decoration: BoxDecoration(
                      color: isSelected ? context.colors.primary : context.colors.onSecondary,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      labels[index],
                      style: GoogleFonts.urbanist(
                          color: isSelected ? context.colors.onPrimary : context.colors.scrim,
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp
                      ),
                    ),
                  ),
                );
              }),
              onTap: (index) => setState(() {
                selectedTabIndex = index;
              }),
            ),
          ),


          //! week_navigator
          getNavigatorWidget(),


          //! tab_bar_pages:
          SizedBox(
            height: 400,
            child: TabBarView(
              controller: _topTabController,
              children: const [
                MoodCountTab1(),
                MoodCountTab2(),
                MoodCountTab3(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget getNavigatorWidget() {
    switch (selectedTabIndex) {
      case 0: // Weekly
        return WeekNavigator(
          selectedDate: selectedDate,
          onWeekChanged: _changeWeek,
        );
      case 1: // Monthly
        return MonthNavigator(
          selectedDate: selectedDate,
          onMonthChanged: _changeMonth,
        );
      case 2: // Yearly
        return YearNavigator(
          selectedDate: selectedDate,
          onYearChanged: _changeYear,
        );
      default:
        return Center(
          child: Text("Overall",style: GoogleFonts.urbanist(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: context.colors.scrim,
          ),),
        );
    }
  }
}
