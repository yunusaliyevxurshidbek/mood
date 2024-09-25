import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/constants/light_mode.dart';

class Step7 extends StatefulWidget {
  const Step7(
      {super.key,
      required this.hour,
      required this.minute,
      required this.onChangeHour,
      required this.onChangeMinute});

  final int hour;
  final int minute;
  final Function(int) onChangeHour;
  final Function(int) onChangeMinute;

  @override
  State<Step7> createState() => Step7State();
}

class Step7State extends State<Step7> {
  late FixedExtentScrollController controller;
  late FixedExtentScrollController controller2;

  @override
  void initState() {
    super.initState();

    controller = FixedExtentScrollController(initialItem: widget.hour);
    controller2 = FixedExtentScrollController(initialItem: widget.minute);
  }

  @override
  void dispose() {
    super.dispose();

    controller.dispose();
    controller2.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text(
            "Set daily reminder time",
            textAlign: TextAlign.center,
            style: GoogleFonts.urbanist(
                fontSize: 24.sp, fontWeight: FontWeight.w700),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 20),
            child: Text(
              "Stay consistent with your tracking. Choose a time for daily reminders.",
              textAlign: TextAlign.center,
              style: GoogleFonts.urbanist(
                  color: const Color(0xff616161),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SizedBox(
                height: 0.5.sh,
                width: 0.3.sw,
                child: CupertinoPicker(
                  itemExtent: 60.0,
                  scrollController: controller,
                  backgroundColor: Colors.transparent,
                  onSelectedItemChanged: (int index) {
                    widget.onChangeHour(index);
                  },
                  children: List<Widget>.generate(23, (i) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Text(
                          "$i",
                          style: GoogleFonts.urbanist(
                              height: 1.5,
                              color: widget.hour == i
                                  ? LightMode.main
                                  : Colors.black,
                              fontSize:
                                  (widget.hour == i - 1 || widget.hour == i + 1)
                                      ? 28.sp
                                      : (widget.hour == i - 2 ||
                                              widget.hour == i + 2)
                                          ? 24.sp
                                          : (widget.hour == i - 3 ||
                                                  widget.hour == i + 3)
                                              ? 20.sp
                                              : (widget.hour == i - 4 ||
                                                      widget.hour == i + 4)
                                                  ? 16.sp
                                                  : 32.sp,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(":",
                    style: GoogleFonts.urbanist(
                        height: 1.5,
                        color: LightMode.main,
                        fontSize: 32.sp,
                        fontWeight: FontWeight.bold)),
              ),
              SizedBox(
                height: 0.5.sh,
                width: 0.3.sw,
                child: CupertinoPicker(
                  itemExtent: 60.0,
                  scrollController: controller2,
                  backgroundColor: Colors.transparent,
                  onSelectedItemChanged: (int index) {
                    widget.onChangeMinute(index);
                  },
                  children: List<Widget>.generate(59, (i) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Text(
                          "$i",
                          style: GoogleFonts.urbanist(
                              height: 1.5,
                              color: widget.minute == i
                                  ? LightMode.main
                                  : Colors.black,
                              fontSize: (widget.minute == i - 1 ||
                                      widget.minute == i + 1)
                                  ? 28.sp
                                  : (widget.minute == i - 2 ||
                                          widget.minute == i + 2)
                                      ? 24.sp
                                      : (widget.minute == i - 3 ||
                                              widget.minute == i + 3)
                                          ? 20.sp
                                          : (widget.minute == i - 4 ||
                                                  widget.minute == i + 4)
                                              ? 16.sp
                                              : 32.sp,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 30),
            child: Text(
              "You can always change this later.",
              textAlign: TextAlign.center,
              style: GoogleFonts.urbanist(
                  color: const Color(0xff616161),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
