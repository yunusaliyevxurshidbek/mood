import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
            borderRadius: BorderRadius.circular(10)),
        child: Row(
          children: <Widget>[
            Container(
              padding: EdgeInsets.all(8),
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(width: 0.5,color:Colors.grey.withOpacity(0.2) ),
                  color: const Color(0xFFFFFFFF)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(60),
                child: SvgPicture.asset(
                  "assets/icons/user.svg",
                ),
              ),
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

            Spacer(),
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
