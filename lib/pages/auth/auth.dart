import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/components/custom_button.dart';
import 'package:mood_tracker/components/social_button.dart';
import 'package:mood_tracker/constants/light_mode.dart';
import 'package:mood_tracker/helpers/firebase_auth.dart';

class Auth extends StatelessWidget {
  const Auth({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        width: 1.sw,
        padding: const EdgeInsets.only(left: 24, right: 24, top: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Column(
              children: <Widget>[
                Image.asset(
                  "assets/logo_white.png",
                  width: 0.5.sw,
                ),
                Text(
                  "Let's Get Started!",
                  style: GoogleFonts.urbanist(
                      color: Colors.black,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600),
                ),
                Text(
                  "Let's dive into your account",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                    color: Colors.black.withOpacity(0.5),
                  ),
                )
              ],
            ),
            Column(
              children: <Widget>[
                SocialButton(
                  text: "Continue with Google",
                  bgColor: Colors.transparent,
                  onClick: () {
                    signInWithGoogle();
                  },
                  icon: "assets/images/google.png",
                ),
                const SizedBox(
                  height: 10,
                ),
                // SocialButton(
                //   text: "Continue with Apple",
                //   bgColor: Colors.transparent,
                //   onClick: () {},
                //   icon: "assets/images/apple.png",
                // ),
                // const SizedBox(
                //   height: 10,
                // ),
                SocialButton(
                  text: "Continue with Facebook",
                  bgColor: Colors.transparent,
                  onClick: () {},
                  icon: "assets/images/facebook.png",
                )
              ],
            ),
            Column(
              children: <Widget>[
                CustomButton(
                  onClick: () {
                    context.push("/sign_up");
                  },
                  text: "Sign Up",
                  bgColor: LightMode.main,
                  color: Colors.white,
                ),
                const SizedBox(
                  height: 15,
                ),
                CustomButton(
                  onClick: () {
                    context.push("/sign_in");
                  },
                  text: "Sign In",
                  bgColor: LightMode.main.withOpacity(0.1),
                  color: LightMode.main,
                )
              ],
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        alignment: Alignment.center,
        height: 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            InkWell(
              child: Text(
                "Privacy Policy",
                style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w500,
                    color: Colors.black.withOpacity(0.5),
                    fontSize: 12.sp),
              ),
            ),
            const SizedBox(
              width: 15,
            ),
            InkWell(
              child: Text(
                "Term of Service",
                style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w500,
                    color: Colors.black.withOpacity(0.5),
                    fontSize: 12.sp),
              ),
            )
          ],
        ),
      ),
    );
  }
}
