import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/daily_reminder/widget/reminder_snackbar.dart';
import 'package:mood_tracker/presentation/pages/daily_reminder/widget/ringtone_list_page.dart';
import 'package:mood_tracker/presentation/pages/daily_reminder/widget/volume_slider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../data/models/ringtone_model.dart';
import '../../../blocs/ringtone/ringtone_cubit.dart';

class ReminderWidget extends StatefulWidget {
  const ReminderWidget({super.key});

  @override
  State<ReminderWidget> createState() => _ReminderWidgetState();
}

class _ReminderWidgetState extends State<ReminderWidget> {
  final NotificationService _notificationService = NotificationService();
  late SharedPreferences _prefs;

  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  bool isSwitched = true;
  bool isTurned = false;
  Ringtone? selectedRingtone;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    _prefs = await SharedPreferences.getInstance();
    await _loadSelectedRingtone();
    await _loadSavedTime();
  }

  Future<void> _loadSelectedRingtone() async {
    final ringtoneName = _prefs.getString("selected_ringtone_name");
    final ringtoneFile = _prefs.getString("selected_ringtone_file");

    if (ringtoneName != null && ringtoneFile != null) {
      setState(() {
        selectedRingtone = Ringtone(name: ringtoneName, fileName: ringtoneFile);
      });
    } else {
      setState(() {
        selectedRingtone =
            Ringtone(name: "Default", fileName: "notification_sound");
      });
      await _saveSelectedRingtone(selectedRingtone!);
    }
  }

  Future<void> _saveSelectedRingtone(Ringtone ringtone) async {
    await _prefs.setString("selected_ringtone_name", ringtone.name);
    await _prefs.setString("selected_ringtone_file", ringtone.fileName);
    setState(() {
      selectedRingtone = ringtone;
    });
  }

  Future<void> _loadSavedTime() async {
    final hour = _prefs.getInt("reminder_hour") ?? TimeOfDay.now().hour;
    final minute = _prefs.getInt("reminder_minute") ?? TimeOfDay.now().minute;
    final isEnabled = _prefs.getBool("reminder_enabled") ?? true;

    setState(() {
      selectedTime = TimeOfDay(hour: hour, minute: minute);
      isSwitched = isEnabled;
    });

    if (isEnabled) {
      await _scheduleNotification();
    }
  }

  Future<void> _saveTime(TimeOfDay time) async {
    await _prefs.setInt("reminder_hour", time.hour);
    await _prefs.setInt("reminder_minute", time.minute);
  }

  Future<void> _saveSwitchState(bool value) async {
    await _prefs.setBool("reminder_enabled", value);
  }

  Future<void> _scheduleNotification() async {
    final DateTime scheduledDateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );
    await _notificationService.scheduleNotification(
      scheduledDateTime,
      selectedRingtone?.fileName,
    );

    if (mounted) {
      showCustomSnackBar(context, scheduledDateTime);
    }
  }

  Future<void> _selectRingtone() async {
    final selected = await Navigator.push<Ringtone>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            RingtoneListPage(selectedRingtone: selectedRingtone),
      ),
    );

    if (selected != null) {
      await _saveSelectedRingtone(selected);
      if (isSwitched) {
        await _scheduleNotification();
      }
    }
  }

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
                  Text(
                    "Daily Log Reminder",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                    ),
                  ),
                  const Spacer(),
                  Transform.scale(
                    scale: 0.7,
                    child: Switch(
                      value: isSwitched,
                      onChanged: (value) async {
                        setState(() => isSwitched = value);
                        await _saveSwitchState(value);
                        if (value)
                          await _scheduleNotification();
                        else
                          await _notificationService.cancelAllNotifications();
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
              final TimeOfDay? newTime = await showTimePicker(
                context: context,
                initialTime: selectedTime,
              );

              if (newTime != null && newTime != selectedTime) {
                setState(() => selectedTime = newTime);
                await _saveTime(newTime);
                if (isSwitched) await _scheduleNotification();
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
                  selectedTime.format(context),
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
            onTap: _selectRingtone,
            child: Row(
              spacing: 10,
              children: [
                Text(
                  "Ringtone",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                    color: context.colors.scrim,
                  ),
                ),
                const Spacer(),
                Text(
                  selectedRingtone?.name ?? "Default",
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
              Text(
                "Vibration",
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                  color: context.colors.scrim,
                ),
              ),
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
