import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/presentation/pages/calendar/year_in_pixels_page.dart';
import '../../../core/constants/light_mode.dart';
import 'monthly_calendar_page.dart';

class Calendar extends StatefulWidget {
  const Calendar({super.key});

  @override
  State<Calendar> createState() => _CalendarState();
}

class _CalendarState extends State<Calendar>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: _buildAppBar(),
      body: TabBarView(
        controller: _tabController,
        children: [
          MonthlyCalendarPage(initialMonth: DateTime.now()),
          YearInPixelsPage(initialYear: DateTime.now()),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xffF5F5F5),
      leading: Padding(
        padding:
            const EdgeInsetsDirectional.only(start: 20, top: 10, bottom: 5),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Image.asset("assets/logo_white.png"),
        ),
      ),
      centerTitle: true,
      title: Text(
        "Calendar",
        style: GoogleFonts.urbanist(
          fontSize: 18.sp,
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 24),
          child: InkWell(
            child: SvgPicture.asset("assets/icons/dots.svg"),
          ),
        )
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SizedBox(
          width: MediaQuery.of(context).size.width - 48,
          child: TabBar(
            indicatorColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            dividerHeight: 0,
            padding: EdgeInsets.zero,
            labelPadding: EdgeInsets.zero,
            onTap: (value) => setState(() => currentIndex = value),
            controller: _tabController,
            tabs: [
              _buildTab("Monthly", 0),
              _buildTab("Year in Pixels", 1),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String text, int index) {
    return Tab(
      child: Container(
        width: (MediaQuery.of(context).size.width - 48) / 2,
        height: 42,
        decoration: BoxDecoration(
          color: currentIndex == index ? LightMode.main : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: GoogleFonts.urbanist(
            fontSize: 14.sp,
            color:
                currentIndex == index ? Colors.white : const Color(0xff212121),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
