import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/components/custom_button.dart';
import 'package:mood_tracker/constants/light_mode.dart';

class SubscriptionBanner extends StatelessWidget {
  const SubscriptionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 1.sw,
        height: 120,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: LinearGradient(
                begin: Alignment.centerLeft,
                stops: const [0.4, 0.9],
                colors: [LightMode.main, LightMode.main.withOpacity(0.5)])),
        child: Stack(
          children: <Widget>[
            Positioned(
                top: 10,
                left: 10,
                child: SvgPicture.asset(
                  "assets/icons/banner1.svg",
                  height: 100,
                )),
            Positioned(
                right: 0,
                left: 0,
                top: 40,
                child: SvgPicture.asset(
                  "assets/icons/banner1.svg",
                  height: 70,
                )),
            Positioned(
                right: 5,
                top: 5,
                child: SvgPicture.asset(
                  "assets/icons/banner1.svg",
                  height: 110,
                )),
            Positioned(
              top: -10,
              bottom: 10,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[SvgPicture.asset("assets/icons/quen.svg")],
              ),
            ),
            Positioned(
                top: 15,
                left: 24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      "Upgrade Premium!",
                      style: GoogleFonts.urbanist(
                          fontSize: 16.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w700),
                    ),
                    Text(
                      "Enjoy all the benefits",
                      style: GoogleFonts.urbanist(
                          fontSize: 12.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomButton(
                      text: "Upgrade",
                      width: 80,
                      height: 30,
                      textSize: 12.sp,
                      color: LightMode.main,
                    )
                  ],
                ))
          ],
        ));
  }
}
