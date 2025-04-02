import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/presentation/pages/setup/personalizing.dart';
import 'package:mood_tracker/presentation/pages/setup/step1.dart';
import 'package:mood_tracker/presentation/pages/setup/step2.dart';
import 'package:mood_tracker/presentation/pages/setup/step3.dart';
import 'package:mood_tracker/presentation/pages/setup/step4.dart';
import 'package:mood_tracker/presentation/pages/setup/step5.dart';
import 'package:mood_tracker/presentation/pages/setup/step6.dart';
import 'package:mood_tracker/presentation/pages/setup/step7.dart';
import 'package:mood_tracker/presentation/pages/setup/step8.dart';

import '../../../core/constants/light_mode.dart';
import '../../widgets/custom_button.dart';
import 'components/indicator.dart';


class Setup extends StatefulWidget {
  const Setup({super.key});

  @override
  State<Setup> createState() => _SetupState();
}

class _SetupState extends State<Setup> {
  int currentPage = 8;
  int age = 25;
  int hour = 8;
  int minute = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: currentPage < 8
          ? AppBar(
              backgroundColor: Colors.transparent,
              centerTitle: true,
              title: Indicator(
                page: currentPage,
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 24),
                  child: Text(
                    "${currentPage + 1} / 8",
                    style: GoogleFonts.urbanist(
                        fontSize: 14.sp, fontWeight: FontWeight.w600),
                  ),
                )
              ],
              leading: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => {},
                ),
              ),
            )
          : AppBar(
              backgroundColor: Colors.transparent,
            ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 20),
        child: [
          const Step1(),
          const Step2(),
          Step3(
            age: age,
            onChange: (value) => setState(() {
              age = value;
            }),
          ),
          const Step4(),
          const Step5(),
          const Step6(),
          Step7(
            hour: hour,
            minute: minute,
            onChangeHour: (val) => setState(() {
              hour = val;
            }),
            onChangeMinute: (val) => setState(() {
              minute = val;
            }),
          ),
          const Step8(),
          const Personalizing()
        ][currentPage],
      ),
      bottomNavigationBar: currentPage < 8
          ? Container(
              padding: const EdgeInsets.only(left: 24, right: 24, bottom: 36),
              child: CustomButton(
                text: currentPage == 7 ? "Finish" : "Continue",
                bgColor: LightMode.main,
                color: Colors.white,
              ),
            )
          : const SizedBox(),
    );
  }
}
