import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AverageDailyMood extends StatelessWidget {
  const AverageDailyMood({super.key});

  @override
  Widget build(BuildContext context) {
     return Container(
      width: 1.sw - 48,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
          color: const Color(0xffFFFFFF), borderRadius: BorderRadius.circular(6)),
    );
  }
}