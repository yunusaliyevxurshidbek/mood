import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/light_mode.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/email_input.dart';
import '../../widgets/password_input.dart';
import '../../widgets/social_button.dart';


class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  bool isChecked = false;
  String email = "";
  String password = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(true),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 24.sp, right: 24.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "Join Mood. Today ✨",
              style: GoogleFonts.urbanist(
                  fontSize: 24.sp, fontWeight: FontWeight.w600),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Start tracking your moods and earn achievement badges.",
                style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                    color: Colors.black.withOpacity(0.5)),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            EmailInput(
              onChanged: (text) {
                setState(() {
                  email = text;
                });
              },
            ),
            const SizedBox(
              height: 15,
            ),
            PasswordInput(
              onChanged: (text) {
                setState(() {
                  password = text;
                });
              },
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Checkbox(
                      onChanged: (checked) {
                        setState(() {
                          isChecked = checked ?? false;
                        });
                      },
                      value: isChecked,
                      checkColor: Colors.white,
                      activeColor: LightMode.main,
                    ),
                    Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              isChecked = !isChecked;
                            });
                          },
                          child: Text(
                            "I agree to Mood ",
                            style: GoogleFonts.urbanist(
                                color: Colors.black,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500),
                          ),
                        )),
                  ],
                ),
                Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        context.push("/terms");
                      },
                      child: Text(
                        "Terms & Conditions.",
                        style: GoogleFonts.urbanist(
                            color: LightMode.main,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ))
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  "Already have an account? ",
                  style: GoogleFonts.urbanist(
                      fontSize: 14.sp, fontWeight: FontWeight.w500),
                ),
                Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        context.push("/sign_in");
                      },
                      child: Text(
                        "Sign in",
                        style: GoogleFonts.urbanist(
                            color: LightMode.main,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ))
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    "or continue with",
                    style: GoogleFonts.urbanist(
                        color: Colors.black.withOpacity(0.5),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                const Expanded(child: Divider()),
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                SocialButton(
                  width: 80,
                  bgColor: Colors.transparent,
                  onClick: () {},
                  icon: "assets/images/google.png",
                ),
                const SizedBox(
                  width: 10,
                ),
                SocialButton(
                  width: 80,
                  bgColor: Colors.transparent,
                  onClick: () {},
                  icon: "assets/images/apple.png",
                ),
                const SizedBox(
                  width: 10,
                ),
                SocialButton(
                  width: 80,
                  bgColor: Colors.transparent,
                  onClick: () {},
                  icon: "assets/images/facebook.png",
                )
              ],
            )
          ],
        ),
      ),
      bottomNavigationBar: GestureDetector(
        onTap: (){
          context.push("/");
        },
        child: Container(
          padding: const EdgeInsets.only(left: 24, right: 24, bottom: 36),
          child: const CustomButton(
            text: "Sign Up",
            bgColor: LightMode.main,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
