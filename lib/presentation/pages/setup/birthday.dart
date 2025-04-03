import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../core/constants/light_mode.dart';

class Birthday extends StatefulWidget {
  const Birthday({super.key, required this.age, required this.onChange});

  final int age;
  final Function(int) onChange;

  @override
  State<Birthday> createState() => BirthdayState();
}

class BirthdayState extends State<Birthday> {
  late FixedExtentScrollController controller;

  @override
  void initState() {
    super.initState();
    controller = FixedExtentScrollController(initialItem: widget.age - 5);
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text(
            "How old are you?",
            textAlign: TextAlign.center,
            style: GoogleFonts.urbanist(
                fontSize: 24.sp, fontWeight: FontWeight.w700),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 20),
            child: Text(
              "We'd like to know more about you.",
              textAlign: TextAlign.center,
              style: GoogleFonts.urbanist(
                  fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(
            height: 0.5.sh,
            width: 1.sw,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CupertinoPicker(
                  itemExtent: 60.0,
                  scrollController: controller,
                  backgroundColor: Colors.transparent,
                  onSelectedItemChanged: (int index) {
                    widget.onChange(index + 5);
                  },
                  children: List<Widget>.generate(96, (i) {
                    return Center(
                      child: Text(
                        "${i + 5}",
                        style: GoogleFonts.urbanist(
                          height: 1.5,
                          color: widget.age == i + 5 ? LightMode.main : Colors.black,
                          fontSize: (widget.age == i + 4 || widget.age == i + 6)
                              ? 28.sp
                              : (widget.age == i + 3 || widget.age == i + 7)
                              ? 24.sp
                              : (widget.age == i + 2 || widget.age == i + 8)
                              ? 20.sp
                              : (widget.age == i + 1 || widget.age == i + 9)
                              ? 16.sp
                              : 32.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    );
                  }),
                ),
                // "years" text positioned to the right of center
                Positioned(
                  left: MediaQuery.of(context).size.width / 2,
                  child: Text(
                    "years",
                    style: GoogleFonts.urbanist(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: context.colors.scrim,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}