import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/volume/volume_cubit.dart';
import '../../../../data/models/ringtone_model.dart';

class RingtoneListPage extends StatefulWidget {
  final Ringtone? selectedRingtone;

  const RingtoneListPage({Key? key, this.selectedRingtone}) : super(key: key);

  @override
  _RingtoneListPageState createState() => _RingtoneListPageState();
}

class _RingtoneListPageState extends State<RingtoneListPage> {
  final List<Ringtone> ringtones = [
    Ringtone(name: "Classic", fileName: "ringtone_1"),
    Ringtone(name: "Rock", fileName: "ringtone_2"),
    Ringtone(name: "Default", fileName: "notification_sound"),
  ];

  final AudioPlayer _audioPlayer = AudioPlayer();
  String? _playingRingtone;

  void _playRingtone(Ringtone ringtone) async {
    if (_playingRingtone == ringtone.name) {
      await _audioPlayer.stop();
      setState(() {
        _playingRingtone = null;
      });
    } else {
      final volume = context.read<VolumeCubit>().state;
      await _audioPlayer.setVolume(volume);

      await _audioPlayer
          .play(AssetSource('ringtones/${ringtone.fileName}.mp3'));

      setState(() {
        _playingRingtone = ringtone.name;
      });
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Select Ringtone",
          style: GoogleFonts.urbanist(
            fontSize: 24.sp,
            fontWeight: FontWeight.w600,
            color: context.colors.onPrimaryContainer,
          ),
        ),
        backgroundColor: context.colors.onSecondary,
      ),
      body: Padding(
        padding:
            EdgeInsetsDirectional.symmetric(horizontal: 16.w, vertical: 8.h),
        child: ListView.separated(
          itemCount: ringtones.length,
          separatorBuilder: (_, __) =>
              Divider(color: context.colors.dividerLight),
          itemBuilder: (context, index) {
            final ringtone = ringtones[index];
            final isSelected = widget.selectedRingtone?.name == ringtone.name;

            return ListTile(
              leading: IconButton(
                icon: Icon(
                  _playingRingtone == ringtone.name
                      ? Icons.pause_circle
                      : Icons.play_circle,
                  color: context.colors.primary,
                ),
                onPressed: () => _playRingtone(ringtone),
              ),
              title: Text(
                ringtone.name,
                style: GoogleFonts.urbanist(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: isSelected
                      ? context.colors.primary
                      : context.colors.scrim,
                ),
              ),
              trailing: isSelected
                  ? Icon(Icons.check, color: context.colors.primary)
                  : null,
              onTap: () {
                Navigator.pop(context, ringtone);
              },
            );
          },
        ),
      ),
    );
  }
}
