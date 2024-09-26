import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/light_mode.dart';

class MoodChart extends StatelessWidget {
  const MoodChart({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        child: Container(
          width: 1.sw - 48,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
              color: const Color(0xffFFFFFF),
              borderRadius: BorderRadius.circular(6)),
          child: Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    "Mood Chart",
                    style: GoogleFonts.urbanist(
                        color: const Color(0xff212121),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold),
                  ),
                  Container(
                    width: 156,
                    height: 32,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: const Color(0xffF5F5F5)),
                    child: TabBar(
                        dividerHeight: 0,
                        labelPadding: EdgeInsets.zero,
                        indicatorPadding: EdgeInsets.zero,
                        indicatorColor: Colors.transparent,
                        tabs: [
                          Tab(
                            child: Container(
                              width: 52,
                              height: 32,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 6, horizontal: 16),
                              decoration: BoxDecoration(
                                color: LightMode.main,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child:
                                  SvgPicture.asset("assets/icons/chart1.svg"),
                            ),
                          ),
                          Tab(
                            child: Container(
                                width: 52,
                                height: 32,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: SvgPicture.asset(
                                    "assets/icons/chart2.svg")),
                          ),
                          Tab(
                            child: Container(
                                width: 52,
                                height: 32,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: SvgPicture.asset(
                                    "assets/icons/chart3.svg")),
                          )
                        ]),
                  )
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Divider(
                  color: Color(0xffEEEEEE),
                ),
              ),
              Container(
                height: 42,
                width: 1.sw - 80,
                decoration: BoxDecoration(
                    color: const Color(0xffF5F5F5),
                    borderRadius: BorderRadius.circular(6)),
                child: const Row(
                  children: <Widget>[],
                ),
              )
            ],
          ),
        ));
  }
}
