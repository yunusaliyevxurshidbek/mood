import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/volume/volume_cubit.dart';


class VolumeSlider extends StatelessWidget {
  const VolumeSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BlocBuilder<VolumeCubit,double>(
            builder: (context,volume) {
              return SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  thumbShape: const RoundSliderThumbShape(
                    enabledThumbRadius: 10,
                  ),
                ),
                child: Slider(
                  value: volume,
                  onChanged: (newValue) {
                    context.read<VolumeCubit>().setVolume(newValue);
                  },
                  min: 0,
                  max: 1,
                  activeColor: context.colors.primary,
                  inactiveColor:context.colors.dividerLight,
                ),
              );
            }
          ),
        ],
      ),
    );

  }
}
