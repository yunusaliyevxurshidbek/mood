import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class TopItem extends StatelessWidget {
  const TopItem(
      {super.key,
      required this.image,
      required this.subtitle,
      required this.title});

  final String image;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (1.sw - 72) / 3,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: const Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(6)),
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Row(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: SvgPicture.asset(
                    image,
                    height: 28,
                  ),
                ),
                Text(
                  title,
                  style: GoogleFonts.urbanist(
                      fontSize: 20.sp,
                      color: const Color(0xff212121),
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Text(
            subtitle,
            style: GoogleFonts.urbanist(
                fontSize: 8.sp,
                color: const Color(0xff616161),
                fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
