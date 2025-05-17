import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../core/constants/light_mode.dart';

class Personalizing extends StatefulWidget {
  const Personalizing({super.key});

  @override
  State<Personalizing> createState() => _PersonalizingState();
}

class _PersonalizingState extends State<Personalizing>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(_controller)
      ..addListener(() {
        setState(() {});
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          context.push("/");
        }
      });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.8.sh,
      width: 1.sw,
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Column(
            children: <Widget>[
              Text(
                "Setting up your \npersonalized page...",
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(
                    fontSize: 24.sp, fontWeight: FontWeight.w700),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  "Almost ready!",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.urbanist(
                      fontSize: 14.sp, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          CircularPercentIndicator(
            radius: 120.0,
            lineWidth: 20.0,
            animation: false,
            percent: _animation.value,
            center: Text(
              "${(_animation.value * 100).toStringAsFixed(1)}%",
              style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.bold, fontSize: 40.sp),
            ),
            circularStrokeCap: CircularStrokeCap.round,
            progressColor: LightMode.main,
            backgroundColor: const Color(0xffEEEEEE),
          ),
          Text(
            "We are customizing Mood just for you.",
            textAlign: TextAlign.center,
            style: GoogleFonts.urbanist(
                fontSize: 14.sp, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
