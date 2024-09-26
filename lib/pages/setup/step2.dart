import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/light_mode.dart';

class Step2 extends StatelessWidget {
  const Step2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topCenter,
      height: 0.6.sh,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Column(
            children: <Widget>[
              Text(
                "What is your gender?",
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(
                    fontSize: 24.sp, fontWeight: FontWeight.w700),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5, bottom: 20),
                child: Text(
                  "Help us tailor your experience.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.urbanist(
                      fontSize: 14.sp, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      Container(
                        width: 124,
                        height: 124,
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                            color: LightMode.main,
                            borderRadius: BorderRadius.circular(124)),
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          "assets/icons/man_icon.svg",
                          width: 60,
                        ),
                      ),
                      Text(
                        "Male",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.urbanist(
                            color: LightMode.main,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      Container(
                        width: 124,
                        height: 124,
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            border:
                                Border.all(width: 1, color: const Color(0xffeeeeee)),
                            borderRadius: BorderRadius.circular(124)),
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          "assets/icons/woman_icon.svg",
                          width: 60,
                        ),
                      ),
                      Text(
                        "Female",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.urbanist(
                            color: const Color(0xff212121),
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  )
                ],
              ),
              Padding(padding: const EdgeInsets.only(top: 50), child: InkWell(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: const Color(0xffe0e0e0)),
                    borderRadius: BorderRadius.circular(100)
                  ),
                  child: Text(
                        "Prefer not to say",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.urbanist(
                            color: const Color(0xff212121),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700),
                      ),
                ),
              ),)
            ],
          )
        ],
      ),
    );
  }
}
