import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/light_mode.dart';
import 'package:mood_tracker/pages/account/account.dart';
import 'package:mood_tracker/pages/calendar/calendar.dart';
import 'package:mood_tracker/pages/home/home.dart';
import 'package:mood_tracker/pages/insights/insights.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

const pages = [Home(), Insights(), Calendar(), Account()];

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  currentIndex == 0
                      ? "assets/icons/home_active.svg"
                      : "assets/icons/home.svg",
                  colorFilter: ColorFilter.mode(
                      currentIndex == 0
                          ? LightMode.main
                          : Colors.black.withOpacity(0.4),
                      BlendMode.srcIn),
                ),
                label: 'Home',
                backgroundColor: Colors.white),
            BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  currentIndex == 1
                      ? "assets/icons/insights_active.svg"
                      : "assets/icons/insights.svg",
                  colorFilter: ColorFilter.mode(
                      currentIndex == 1
                          ? LightMode.main
                          : Colors.black.withOpacity(0.4),
                      BlendMode.srcIn),
                ),
                label: 'Insights',
                backgroundColor: Colors.white),
            BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  currentIndex == 2
                      ? "assets/icons/calendar_active.svg"
                      : "assets/icons/calendar.svg",
                  colorFilter: ColorFilter.mode(
                      currentIndex == 2
                          ? LightMode.main
                          : Colors.black.withOpacity(0.4),
                      BlendMode.srcIn),
                ),
                label: 'Calendar',
                backgroundColor: Colors.white),
            BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  currentIndex == 3
                      ? "assets/icons/user_active.svg"
                      : "assets/icons/user.svg",
                  colorFilter: ColorFilter.mode(
                      currentIndex == 3
                          ? LightMode.main
                          : Colors.black.withOpacity(0.4),
                      BlendMode.srcIn),
                ),
                label: 'Account',
                backgroundColor: Colors.white),
          ],
          type: BottomNavigationBarType.fixed,
          currentIndex: currentIndex,
          selectedItemColor: LightMode.main,
          selectedLabelStyle: GoogleFonts.urbanist(
              fontSize: 12.sp,
              color: LightMode.main,
              fontWeight: FontWeight.w600),
          iconSize: 40,
          showUnselectedLabels: true,
          backgroundColor: Colors.white,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          elevation: 5),
    );
  }
}
