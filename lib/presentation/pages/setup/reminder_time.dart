import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/light_mode.dart';
import '../../blocs/setup/setup_bloc.dart';
import '../../blocs/setup/setup_event.dart';
import '../../blocs/setup/setup_state.dart';

class ReminderTime extends StatelessWidget {
  const ReminderTime({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SetupBloc, SetupState>(
      builder: (context, state) {
        final selectedHour = state.reminderHour ?? 0;
        final selectedMinute = state.reminderMinute ?? 0;

        final hourController =
            FixedExtentScrollController(initialItem: selectedHour);
        final minuteController =
            FixedExtentScrollController(initialItem: selectedMinute);

        return Container(
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                "Set daily reminder time",
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5, bottom: 20),
                child: Text(
                  "Stay consistent with your tracking. Choose a time for daily reminders.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.urbanist(
                    color: const Color(0xff616161),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // Hours Picker
                  SizedBox(
                    height: 0.5.sh,
                    width: 0.3.sw,
                    child: CupertinoPicker(
                      itemExtent: 60.0,
                      scrollController: hourController,
                      backgroundColor: Colors.transparent,
                      onSelectedItemChanged: (int index) {
                        context
                            .read<SetupBloc>()
                            .add(UpdateReminderHour(index));
                      },
                      children: List<Widget>.generate(24, (i) {
                        return Center(
                          child: Text(
                            "$i",
                            style: GoogleFonts.urbanist(
                              height: 1.5,
                              color: selectedHour == i
                                  ? LightMode.main
                                  : Colors.black,
                              fontSize: 32,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  // Colon separator
                  Text(
                    ":",
                    style: GoogleFonts.urbanist(
                      height: 1.5,
                      color: LightMode.main,
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Minutes Picker
                  SizedBox(
                    height: 0.5.sh,
                    width: 0.3.sw,
                    child: CupertinoPicker(
                      itemExtent: 60.0,
                      scrollController: minuteController,
                      backgroundColor: Colors.transparent,
                      onSelectedItemChanged: (int index) {
                        context
                            .read<SetupBloc>()
                            .add(UpdateReminderMinute(index));
                      },
                      children: List<Widget>.generate(60, (i) {
                        return Center(
                          child: Text(
                            "$i",
                            style: GoogleFonts.urbanist(
                              height: 1.5,
                              color: selectedMinute == i
                                  ? LightMode.main
                                  : Colors.black,
                              fontSize: 32,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }),
                    ),
                  )
                ],
              ),
              Text(
                "You can always change this later.",
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(
                  color: const Color(0xff616161),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
