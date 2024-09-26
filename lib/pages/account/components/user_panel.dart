import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class UserPanel extends StatelessWidget {
  const UserPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.push("/profile");
      },
      child: Container(
        width: 1.sw,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: const Color(0xffffffff),
            borderRadius: BorderRadius.circular(8)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  color: const Color(0xff616161)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    "Andrew Ainsley",
                    style: GoogleFonts.urbanist(
                        fontSize: 14.sp,
                        color: const Color(0xff212121),
                        fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "andrew.ainsley@yourdomain.com",
                    style: GoogleFonts.urbanist(
                        fontSize: 10.sp,
                        color: const Color(0xff616161),
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.keyboard_arrow_right,
              size: 24.sp,
            ),
          ],
        ),
      ),
    );
  }
}
