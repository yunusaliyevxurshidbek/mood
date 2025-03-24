import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/light_mode.dart';
import 'package:mood_tracker/pages/account/widgets/upgrade_plan/pages/upgrade_plan.dart';

class SubscriptionBanner extends StatelessWidget {
  const SubscriptionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(6),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => UpgradePlan()),
        );      },
      child: Container(
        height: 84,
        width: 1.sw - 48,
        padding: const EdgeInsets.only(top: 12, left: 12, bottom: 12, right: 16),
        decoration: BoxDecoration(
            color: LightMode.main, borderRadius: BorderRadius.circular(6)),
        child: Row(
          children: <Widget>[
            SvgPicture.asset(
              "assets/icons/banner_back.svg",
              height: 60,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    "Upgrade Plan Now!",
                    style: GoogleFonts.urbanist(
                        fontSize: 14.sp,
                        color: const Color(0xffFFFFFF),
                        fontWeight: FontWeight.w600),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      "Enjoy all the benefits and explore more possibilities",
                      style: GoogleFonts.urbanist(
                          fontSize: 8.sp,
                          color: const Color(0xffFFFFFF),
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
