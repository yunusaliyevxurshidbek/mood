import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/light_mode.dart';

class Step3 extends StatefulWidget {
  const Step3({super.key, required this.age, required this.onChange});

  final int age;
  final Function(int) onChange;

  @override
  State<Step3> createState() => Step3State();
}

class Step3State extends State<Step3> {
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
              "We’d like to know more about you.",
              textAlign: TextAlign.center,
              style: GoogleFonts.urbanist(
                  fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(
            height: 0.5.sh,
            width: 1.sw,
            child: CupertinoPicker(
              itemExtent: 60.0,
              scrollController: controller,
              backgroundColor: Colors.transparent,
              onSelectedItemChanged: (int index) {
                widget.onChange(index + 5);
              },
              children: List<Widget>.generate(96, (i) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Text(
                      "${i + 5}",
                      style: GoogleFonts.urbanist(
                          height: 1.5,
                          color: widget.age == i + 5
                              ? LightMode.main
                              : Colors.black,
                          fontSize: (widget.age == i + 4 || widget.age == i + 6)
                              ? 28.sp
                              : (widget.age == i + 3 || widget.age == i + 7)
                                  ? 24.sp
                                  : (widget.age == i + 2 || widget.age == i + 8)
                                      ? 20.sp
                                      : (widget.age == i + 1 ||
                                              widget.age == i + 9)
                                          ? 16.sp
                                          : 32.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                          widget.age == i + 5 ? " years" : "             ",
                          style: GoogleFonts.urbanist(
                              fontSize: 18.sp, fontWeight: FontWeight.w500)),
                    )
                  ],
                );
              }).toList(),
            ),
          )
        ],
      ),
    );
  }
}
