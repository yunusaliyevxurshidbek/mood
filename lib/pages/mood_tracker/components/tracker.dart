import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mood_tracker/pages/mood_tracker/components/mood1.dart';
import 'package:mood_tracker/pages/mood_tracker/components/mood2.dart';
import 'package:mood_tracker/pages/mood_tracker/components/mood3.dart';
import 'package:mood_tracker/pages/mood_tracker/components/mood4.dart';
import 'package:mood_tracker/pages/mood_tracker/components/mood5.dart';

class Tracker extends StatefulWidget {
  const Tracker({super.key});

  @override
  State<Tracker> createState() => TrackerState();
}

class TrackerState extends State<Tracker> {
  double turns = 0.4;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 1.sw - 48,
      height: 0.5.sw + 20,
      child: Stack(
        children: <Widget>[
          Positioned(bottom: 20, left: 0, child: Mood1()),
          Positioned(
            left: 33,
            child: Mood2(),
            bottom: 80,
          ),
          Positioned(left: 0.5.sw - 86, bottom: 115, child: Mood3()),
          Positioned(
            right: 33,
            child: Mood4(),
            bottom: 79,
          ),
          Positioned(bottom: 20, right: 0, child: Mood5()),
          Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: AnimatedRotation(
                  turns: -0.21,
                  curve: Curves.ease,
                  alignment: Alignment.bottomCenter,
                  duration: const Duration(seconds: 1),
                  child: SvgPicture.asset(
                    "assets/icons/tracker_icon.svg",
                    height: 100,
                    width: 10,
                  ))),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                    color: Color(0xffBDBDBD),
                    borderRadius: BorderRadius.circular(60)),
              ),
            ),
          )
        ],
      ),
    );
  }
}
