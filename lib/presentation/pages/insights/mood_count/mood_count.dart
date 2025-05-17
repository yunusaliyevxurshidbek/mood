import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/mood_count/mood_count_bloc.dart';
import 'package:mood_tracker/presentation/blocs/mood_count/mood_count_state.dart';
import 'package:mood_tracker/presentation/pages/insights/mood_count/mood_count_tab1.dart';
import '../../../../core/services/log_service.dart';
import '../../../blocs/mood_count/mood_count_event.dart';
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

class _MoodCountState extends State<MoodCount> with TickerProviderStateMixin {
  DateTime selectedDate = DateTime.now();
  late TabController _topTabController;
  late TabController _tabController;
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

  void _changeWeek(DateTime newDate, BuildContext context) {
    setState(() {
      selectedDate = newDate;
    });
    context.read<MoodCountBloc>().add(LoadMoodCountData(
        selectedDate: selectedDate, selectedTabIndex: selectedTabIndex));
    LogService.w('Building chart with date: $selectedDate');
  }

  void _changeMonth(DateTime newDate, BuildContext context) {
    setState(() {
      selectedDate = newDate;
    });
    context.read<MoodCountBloc>().add(LoadMoodCountData(
        selectedDate: selectedDate, selectedTabIndex: selectedTabIndex));
    LogService.w('Building chart with date: $selectedDate');
  }

  void _changeYear(DateTime newDate, BuildContext context) {
    setState(() {
      selectedDate = newDate;
    });
    context.read<MoodCountBloc>().add(LoadMoodCountData(
        selectedDate: selectedDate, selectedTabIndex: selectedTabIndex));
    LogService.w('Building chart with date: $selectedDate');
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MoodCountBloc()
        ..add(LoadMoodCountData(
          selectedDate: selectedDate,
          selectedTabIndex: selectedTabIndex,
        )),
      child: Builder(builder: (context) {
        return BlocBuilder<MoodCountBloc, MoodCountBlocState>(
            builder: (context, state) {
          if (state is MoodCountLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is MoodCountLoaded) {
            return _buildMoodCount(context);
          } else if (state is MoodCountError) {
            return Center(child: Text("Xatolik: ${state.message}"));
          }
          return const SizedBox();
        });
      }),
    );
  }

  Widget _buildMoodCount(BuildContext context) {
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
                        margin: const EdgeInsetsDirectional.symmetric(
                            horizontal: 2),
                        height: 32,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? context.colors.primary
                              : context.colors.onSecondary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 12),
                        child: SvgPicture.asset(
                          iconPaths[index],
                          color: isSelected
                              ? context.colors.onPrimary
                              : context.colors.component,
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
                        color: isSelected
                            ? context.colors.primary
                            : context.colors.onSecondary,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        labels[index],
                        style: GoogleFonts.urbanist(
                            color: isSelected
                                ? context.colors.onPrimary
                                : context.colors.scrim,
                            fontWeight: FontWeight.w600,
                            fontSize: 15.sp),
                      ),
                    ),
                  );
                }),
                onTap: (index) {
                  setState(() {
                    selectedTabIndex = index;
                  });
                  context.read<MoodCountBloc>().add(LoadMoodCountData(
                        selectedDate: selectedDate,
                        selectedTabIndex: selectedTabIndex,
                      ));
                }),
          ),

          //! week_navigator
          getNavigatorWidget(context),

          //! tab_bar_pages:
          SizedBox(
            height: 400,
            child: TabBarView(
              controller: _topTabController,
              children: [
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

  Widget getNavigatorWidget(BuildContext context) {
    switch (selectedTabIndex) {
      case 0: // Weekly
        return WeekNavigator(
          selectedDate: selectedDate,
          onWeekChanged: (newDate) => _changeWeek(newDate, context),
        );
      case 1: // Monthly
        return MonthNavigator(
          selectedDate: selectedDate,
          onMonthChanged: (newDate) => _changeMonth(newDate, context),
        );
      case 2: // Yearly
        return YearNavigator(
          selectedDate: selectedDate,
          onYearChanged: (newDate) => _changeYear(newDate, context),
        );
      default:
        return Center(
          child: Text(
            "Overall",
            style: GoogleFonts.urbanist(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: context.colors.scrim,
            ),
          ),
        );
    }
  }
}
