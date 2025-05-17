import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/presentation/pages/record_daily_activity/daily_activity.dart';
import '../../../../core/constants/light_mode.dart';
import '../../../../core/services/log_service.dart';
import '../../../blocs/daily_activity/daily_activity_bloc.dart';
import '../../../blocs/daily_activity/daily_activity_event.dart';
import '../../feeling_selection/feeling_selection_page.dart';
import '../../select_date/select_date_bottom_sheet.dart';
import '../../splash/components/clip_shadow.dart';
import 'add_mood_dialog_shape.dart';

class AddMoodButton extends StatefulWidget {
  const AddMoodButton({super.key});

  @override
  State<AddMoodButton> createState() => _AddMoodButtonState();
}

class _AddMoodButtonState extends State<AddMoodButton> {
  bool isMenuOpen = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        if (isMenuOpen)
          Container(
            width: 200,
            height: 140,
            margin: const EdgeInsets.only(bottom: 10),
            child: ClipShadowPath(
              shadow: Shadow(
                  blurRadius: 24.0, color: LightMode.black1.withOpacity(0.12)),
              clipper: AddMoodDialogShape(),
              child: Container(
                width: 200,
                height: 140,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24)),
                  color: Colors.white,
                ),
                padding: const EdgeInsetsDirectional.only(
                    start: 24, end: 24, top: 10, bottom: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    GestureDetector(
                      onTap: () {
                        final today = DateTime.now();
                        final selectedDate =
                            DateTime(today.year, today.month, today.day);

                        context
                            .read<DailyActivityBloc>()
                            .add(DateSelected(selectedDate));
                        LogService.i("Today: $selectedDate");

                        context.go(
                          "/feeling_selection",
                          extra: <String, dynamic>{
                            'selectedDate': selectedDate,
                            'tag': "today",
                          },
                        );
                      },
                      child: Row(
                        children: <Widget>[
                          SvgPicture.asset(
                            "assets/icons/sun.svg",
                            width: 24,
                          ),
                          Padding(
                            padding:
                                const EdgeInsetsDirectional.only(start: 10),
                            child: Text(
                              "Today",
                              style: GoogleFonts.urbanist(
                                  fontSize: 14.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                            ),
                          )
                        ],
                      ),
                    ),
                    const Divider(),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isMenuOpen = false;
                        });

                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (context) => SelectDateBottomSheet(),
                        );
                      },
                      child: Row(
                        children: <Widget>[
                          SvgPicture.asset(
                            "assets/icons/calendar.svg",
                            width: 24,
                            colorFilter: const ColorFilter.mode(
                                Colors.black, BlendMode.srcIn),
                          ),
                          Padding(
                            padding:
                                const EdgeInsetsDirectional.only(start: 10),
                            child: Text(
                              "Select Date",
                              style: GoogleFonts.urbanist(
                                  fontSize: 14.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        FloatingActionButton(
          backgroundColor: LightMode.main,
          tooltip: 'Increment',
          onPressed: () {
            setState(() {
              isMenuOpen = !isMenuOpen;
            });
          },
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
          child: const Icon(Icons.add, color: Colors.white, size: 28),
        )
      ],
    );
  }
}
