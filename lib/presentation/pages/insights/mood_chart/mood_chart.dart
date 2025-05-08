import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/presentation/pages/insights/mood_chart/mood_chart_tab2.dart';
import 'package:mood_tracker/presentation/pages/insights/mood_chart/mood_chart_tab3.dart';
import '../../../blocs/mood_chart/mood_chart_bloc.dart';
import '../../../blocs/mood_chart/mood_chart_event.dart';
import '../../../blocs/mood_chart/mood_chart_state.dart';
import '../components/month_navigator.dart';
import '../components/week_navigator.dart';
import '../components/year_navigator.dart';
import 'mood_chart_tab1.dart';

class MoodChart extends StatefulWidget {
  const MoodChart({super.key});

  @override
  State<MoodChart> createState() => MoodChartState();
}

class MoodChartState extends State<MoodChart> with TickerProviderStateMixin {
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

  void _changeWeek(DateTime newDate,BuildContext context) {
    setState(() {
      selectedDate = newDate;
    });
    context.read<MoodChartBloc>().add(LoadMoodData(
      selectedDate: selectedDate,
      selectedTabIndex: selectedTabIndex
    ));
    LogService.i('Building chart with date: $selectedDate');
  }

  void _changeMonth(DateTime newDate,BuildContext context) {
    setState(() {
      selectedDate = newDate;
    });
    context.read<MoodChartBloc>().add(LoadMoodData(
        selectedDate: selectedDate,
        selectedTabIndex: selectedTabIndex
    ));
  }

  void _changeYear(DateTime newDate,BuildContext context) {
    setState(() {
      selectedDate = newDate;
    });
    context.read<MoodChartBloc>().add(LoadMoodData(
        selectedDate: selectedDate,
        selectedTabIndex: selectedTabIndex
    ));
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MoodChartBloc()..add(LoadMoodData(
        selectedDate: selectedDate,
        selectedTabIndex: selectedTabIndex,
      )),
      child: Builder(
        builder: (context) {
          return BlocBuilder<MoodChartBloc, MoodChartBlocState>(
            builder: (context, state) {
              if (state is MoodChartLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is MoodChartLoaded) {
                return Container(
                  decoration: BoxDecoration(
                      color: context.colors.onPrimary,
                      borderRadius: BorderRadius.circular(6.r)
                  ),
                  child: Column(
                    spacing: 10,
                    children: [
                      Container(
                        width: 1.sw - 48,
                        padding: const EdgeInsets.only(
                          left: 16, right: 16, top: 16,),
                        decoration: BoxDecoration(
                            color: const Color(0xffFFFFFF),
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(6.r),
                                topRight: Radius.circular(6.r)
                            )),
                        child: Column(
                          spacing: 5,
                          children: <Widget>[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  "Mood Chart",
                                  style: GoogleFonts.urbanist(
                                    color: const Color(0xff212121),
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Container(
                                  width: 156,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6),
                                    color: context.colors.onSecondary,
                                  ),
                                  child: Row(
                                    children: List.generate(3, (index) {
                                      final isSelected = _topTabController
                                          .index == index;
                                      final iconPaths = [
                                        "assets/icons/chart1.svg",
                                        "assets/icons/chart2.svg",
                                        "assets/icons/chart3.svg"
                                      ];
                                      return Expanded(
                                        child: GestureDetector(
                                          onTap: () =>
                                              _topTabController.animateTo(index),
                                          child: Container(
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 2),
                                            height: 32,
                                            decoration: BoxDecoration(
                                              color: isSelected ? context.colors
                                                  .primary : context.colors
                                                  .onSecondary,
                                              borderRadius: BorderRadius.circular(
                                                  6),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 6, horizontal: 12),
                                            child: SvgPicture.asset(
                                              iconPaths[index],
                                              color: isSelected ? context.colors
                                                  .onPrimary : context.colors
                                                  .component,
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                )
                              ],
                            ),

                            const Divider(
                              color: Color(0xffEEEEEE),
                            ),
                          ],
                        ),
                      ),

                      //! timer_tab_bar:
                      Container(
                        height: 42,
                        width: 1.sw - 80,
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
                            final labels = [
                              'Weekly',
                              'Monthly',
                              'Yearly',
                              'Lifetime'
                            ];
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
                                      fontSize: 15.sp
                                  ),
                                ),
                              ),
                            );
                          }),
                          onTap: (index) {
                            setState(() {
                              selectedTabIndex = index;
                            });
                            context.read<MoodChartBloc>().add(LoadMoodData(
                              selectedDate: selectedDate,
                              selectedTabIndex: selectedTabIndex,
                            ));
                          }


                        ),
                      ),

                      //! week_navigator:
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: getNavigatorWidget(context),
                      ),

                      SizedBox(
                        height: 280,
                        child: TabBarView(
                          controller: _topTabController,
                          children: [
                            MoodChartTab1(),
                            MoodChartTab2(),
                            MoodChartTab3(),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              } else if (state is MoodChartError) {
                return Center(child: Text("Xatolik: ${state.message}"));
              }
              return const SizedBox();
            },
          );
        },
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
