import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/components/custom_button.dart';
import 'package:mood_tracker/components/password_input.dart';
import 'package:mood_tracker/constants/light_mode.dart';

class Secure extends StatefulWidget {
  const Secure({super.key});

  @override
  State<Secure> createState() => _SecureState();
}

class _SecureState extends State<Secure> {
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
            onPressed: () => {},
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 24.sp, right: 24.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "Secure Your Account 🔒",
              style: GoogleFonts.urbanist(
                  fontSize: 24.sp, fontWeight: FontWeight.w600),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Enter a new password for your Lumio account below. Make sure it's secure and easy for you to remember.",
                style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                    color: Colors.black.withOpacity(0.5)),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            PasswordInput(
              text: "New Password",
              onChanged: (text) {},
            ),
            const SizedBox(
              height: 15,
            ),
            PasswordInput(text: "Confirm New Password", onChanged: (text) {}),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(left: 24, right: 24, bottom: 36),
        child: const CustomButton(
          text: "Save New Password",
          bgColor: LightMode.main,
          color: Colors.white,
        ),
      ),
    );
  }
}
