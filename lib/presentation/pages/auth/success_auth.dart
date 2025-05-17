import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/light_mode.dart';
import '../../widgets/custom_button.dart';

class SuccessAuth extends StatelessWidget {
  const SuccessAuth({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 120,
              height: 120,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                  color: LightMode.main,
                  borderRadius: BorderRadius.circular(120)),
              child: Stack(
                children: <Widget>[
                  Positioned(
                      left: 0,
                      right: 0,
                      top: 25,
                      bottom: 0,
                      child: SvgPicture.asset(
                        "assets/icons/phone.svg",
                      )),
                  Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      top: 25,
                      child: Container(
                        alignment: Alignment.center,
                        child: Container(
                          width: 27,
                          height: 27,
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              color: LightMode.main,
                              borderRadius: BorderRadius.circular(27)),
                          child: SvgPicture.asset(
                            "assets/icons/user_active.svg",
                            colorFilter: const ColorFilter.mode(
                                Colors.white, BlendMode.srcIn),
                          ),
                        ),
                      ))
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 5, top: 15),
              child: Text(
                "You're All Set!",
                style: GoogleFonts.urbanist(
                    fontSize: 24.sp, fontWeight: FontWeight.w600),
              ),
            ),
            Text(
              "Your password has been successfully updated.",
              style: GoogleFonts.urbanist(
                  color: Colors.black.withOpacity(0.5),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding:
            const EdgeInsetsDirectional.only(start: 24, end: 24, bottom: 36),
        child: GestureDetector(
          onTap: () {
            context.go("/");
          },
          child: const CustomButton(
            text: "Go to Homepage",
            bgColor: LightMode.main,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
