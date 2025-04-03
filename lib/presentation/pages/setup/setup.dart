import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/presentation/pages/setup/personalizing.dart';
import 'package:mood_tracker/presentation/pages/setup/name.dart';
import 'package:mood_tracker/presentation/pages/setup/gender.dart';
import 'package:mood_tracker/presentation/pages/setup/birthday.dart';
import 'package:mood_tracker/presentation/pages/setup/emoji_theme.dart';
import 'package:mood_tracker/presentation/pages/setup/color_palette.dart';
import 'package:mood_tracker/presentation/pages/setup/record_type.dart';
import 'package:mood_tracker/presentation/pages/setup/reminder_time.dart';
import 'package:mood_tracker/presentation/pages/setup/hear_about.dart';
import '../../../core/constants/light_mode.dart';
import '../../widgets/custom_button.dart';
import 'components/indicator.dart';


class Setup extends StatefulWidget {
  const Setup({super.key});

  @override
  State<Setup> createState() => _SetupState();
}

class _SetupState extends State<Setup> {
  int currentPage = 0;
  int age = 25;
  int hour = 8;
  int minute = 0;

  void _nextPage() {
    if (currentPage <= 7) {
      setState(() {
        currentPage++;
      });
    }
  }

  void _previousPage() {
    if (currentPage > 0) {
      setState(() {
        currentPage--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: currentPage < 8
          ? AppBar(
        surfaceTintColor: Colors.transparent,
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
            onPressed: _previousPage,
          ),
        ),
      )
          : AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 20),
        child: [
          const Name(),
          const Gender(),
          Birthday(
            age: age,
            onChange: (value) => setState(() {
              age = value;
            }),
          ),
          const EmojiTheme(),
          const ColorPalette(),
          const RecordType(),
          ReminderTime(
            hour: hour,
            minute: minute,
            onChangeHour: (val) => setState(() {
              hour = val;
            }),
            onChangeMinute: (val) => setState(() {
              minute = val;
            }),
          ),
          const HearAbout(),
          const Personalizing()
        ][currentPage],
      ),
      bottomNavigationBar: currentPage < 8
          ? Container(
        padding: const EdgeInsets.only(left: 24, right: 24, bottom: 36),
        child: GestureDetector(
          onTap: _nextPage,
          child: CustomButton(
            text: currentPage == 7 ? "Finish" : "Continue",
            bgColor: LightMode.main,
            color: Colors.white,
          ),
        ),
      )
          : const SizedBox(),
    );
  }
}

