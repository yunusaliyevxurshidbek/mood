import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/daily_reminder/widget/ringtone_list_page.dart';
import 'package:mood_tracker/presentation/pages/daily_reminder/widget/volume_slider.dart';
import '../../../../data/models/ringtone_model.dart';
import '../../../blocs/ringtone/ringtone_cubit.dart';
import '../../../blocs/ringtone/ringtone_state.dart';
import 'alarm_widget.dart';



class ReminderWidget extends StatefulWidget {
  const ReminderWidget({super.key});

  @override
  State<ReminderWidget> createState() => _ReminderWidgetState();
}

class _ReminderWidgetState extends State<ReminderWidget> {
  bool isSwitched = true;
  bool isTurned = false;

  TimeOfDay? _selectedTime;
  String selectedRingtone = "Default";


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RingtoneCubit(),
      child: Column(
        spacing: 20,
        children: [
          // 1:
          Column(
            children: [
              Row(
                spacing: 10,
                children: [
                  Text("Daily Log Reminder",style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                    color: context.colors.scrim,
                  ),),
                  const Spacer(),
                  Transform.scale(
                    scale: 0.7,
                    child: Switch(
                      value: isSwitched,
                      onChanged: (value) {
                        setState(() {
                          isSwitched = value;
                        });
                      },
                      activeColor: context.colors.onPrimary,
                      activeTrackColor: context.colors.primary,
                    ),
                  ),
                ],
              ),

              Divider(
                thickness: 1,
                color: context.colors.dividerLight,
              ),
            ],
          ),


          // 2:
          InkWell(
            onTap: () async {
              TimeOfDay? pickedTime = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificationTimerPage()),
              );

              if (pickedTime != null) {
                setState(() {
                  _selectedTime = pickedTime;
                });
              }
            },
            child: Row(
              children: [
                Text(
                  "Reminder Time",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                    color: context.colors.scrim,
                  ),
                ),
                const Spacer(),
                Text(
                  _selectedTime != null ? _selectedTime!.format(context) : "09:00 AM",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                    color: context.colors.scrim,
                  ),
                ),
                SvgPicture.asset(
                  "assets/icons/arrow_right.svg",
                  height: 20,
                  width: 20,
                  color: context.colors.scrim,
                )
              ],
            ),
          ),


          // 3:
          InkWell(
            onTap: () async {
              final selected = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RingtoneListPage()),
              );

              if (selected != null && selected is Ringtone) {
                setState(() {
                  selectedRingtone = selected.name;
                });
              }
            },

            child: BlocBuilder<RingtoneCubit,RingtoneState>(
              builder: (context,state) {
                return Row(
                  spacing: 10,
                  children: [
                    Text("Ringtone",style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),),
                    const Spacer(),
                    Text(selectedRingtone,style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 18.sp,
                      color: context.colors.scrim,
                    ),),
                    SvgPicture.asset(
                      "assets/icons/arrow_right.svg",
                      height: 20,
                      width: 20,
                      color: context.colors.scrim,
                    )
                  ],
                );
              },
            ),
          ),


          // 4:
          Row(
            spacing: 10,
            children: [
              SvgPicture.asset(
                "assets/icons/mute.svg",
                height: 20,
                width: 20,
                color: context.colors.scrim,
              ),
              const Expanded(
                child: Align(
                  alignment: Alignment.center,
                  child: VolumeSlider(),
                ),
              ),
              SvgPicture.asset(
                "assets/icons/sound.svg",
                height: 20,
                width: 20,
                color: context.colors.scrim,
              )
            ],
          ),

          // 5:
          Row(
            spacing: 10,
            children: [
              Text("Vibration",style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w600,
                fontSize: 20.sp,
                color: context.colors.scrim,
              ),),
              const Spacer(),
              Transform.scale(
                scale: 0.7,
                child: Switch(
                  value: isTurned,
                  onChanged: (value) {
                    setState(() {
                      isTurned = value;
                    });
                  },
                  activeColor: context.colors.onPrimary,
                  activeTrackColor: context.colors.primary,
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}
