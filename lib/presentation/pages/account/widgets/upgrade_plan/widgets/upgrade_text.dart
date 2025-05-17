import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class UpgradeText extends StatelessWidget {
  const UpgradeText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        //1:
        Row(
          spacing: 10,
          children: [
            SvgPicture.asset(
              "assets/icons/confirm.svg",
              height: 12,
              width: 12,
            ),
            Text(
              "Ad-free experience.",
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w500,
                fontSize: 15.sp,
                color: Color(0xFF212121),
              ),
            )
          ],
        ),

        //2:
        Row(
          spacing: 10,
          children: [
            SvgPicture.asset(
              "assets/icons/confirm.svg",
              height: 12,
              width: 12,
            ),
            Expanded(
              child: Text(
                "Unlock and unlimited access to all premium contents.",
                softWrap: true,
                overflow: TextOverflow.visible,
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w500,
                  fontSize: 15.sp,
                  color: const Color(0xFF212121),
                ),
              ),
            ),
          ],
        ),

        //3:
        Row(
          spacing: 10,
          children: [
            SvgPicture.asset(
              "assets/icons/confirm.svg",
              height: 12,
              width: 12,
            ),
            Text(
              "Advanced insights and mood chart.",
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w500,
                fontSize: 15.sp,
                color: Color(0xFF212121),
              ),
            )
          ],
        ),

        //4:
        Row(
          spacing: 10,
          children: [
            SvgPicture.asset(
              "assets/icons/confirm.svg",
              height: 12,
              width: 12,
            ),
            Text(
              "Sync data across multiple devices.",
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w500,
                fontSize: 15.sp,
                color: Color(0xFF212121),
              ),
            )
          ],
        ),

        //5:
        Row(
          spacing: 10,
          children: [
            SvgPicture.asset(
              "assets/icons/confirm.svg",
              height: 12,
              width: 12,
            ),
            Expanded(
              child: Text(
                "Early access to new features and beta tests.",
                softWrap: true,
                overflow: TextOverflow.visible,
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w500,
                  fontSize: 15.sp,
                  color: Color(0xFF212121),
                ),
              ),
            )
          ],
        ),

        //6:
        Row(
          spacing: 10,
          children: [
            SvgPicture.asset(
              "assets/icons/confirm.svg",
              height: 12,
              width: 12,
            ),
            Text(
              "Priority customer support.",
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w500,
                fontSize: 15.sp,
                color: Color(0xFF212121),
              ),
            )
          ],
        ),
      ],
    );
  }
}
