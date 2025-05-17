import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../account.dart';
import '../widgets/confetti_widget.dart';
import '../widgets/upgrade_text.dart';

class SuccessPage extends StatefulWidget {
  const SuccessPage({super.key});

  @override
  State<SuccessPage> createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.only(
          start: 24, top: 60, bottom: 10),
      color: Color(0xFFFFFFFF),
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              spacing: 10,
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  width: 70,
                  height: 70,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFFF981F), // exception:
                  ),
                  child: ClipOval(
                    child: SvgPicture.asset(
                      'assets/icons/crown.svg',
                    ),
                  ),
                ),
                Text(
                  "Congratulations!",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF212121),
                    fontSize: 25.sp,
                  ),
                ),
                Text(
                  "You've Unlocked One Year Pro Subscriptions",
                  style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w400,
                      fontSize: 15.sp,
                      color: Color(0xFF424242)),
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  "Benefits Unlocked:",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF212121),
                    fontSize: 18.sp,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(bottom: 8.0),
                  child: UpgradeText(),
                ),
                Divider(
                  thickness: 1,
                  color: Color(0xFFEEEEEE),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Your subscription will automatically renew \n "
                      "annually unless canceled. Manage your \n subscription "
                      "in your account settings.",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF424242),
                        fontSize: 15.sp,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 24, vertical: 16),
              color: Color(0xFFFFFFFF),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Account()),
                  );
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1000),
                    color: Color(0xFF81B44F),
                  ),
                  child: Text(
                    "Start Exploring Premium Features",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFFFFFFF),
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const ConfettiWidgetCustom(),
        ],
      ),
    );
  }
}
