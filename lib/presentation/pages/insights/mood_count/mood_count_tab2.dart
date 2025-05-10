import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../blocs/mood_count/mood_count_bloc.dart';
import '../../../blocs/mood_count/mood_count_state.dart';
import '../charts/radar_chart.dart';
import '../components/insight_shimmer_loading.dart';

class MoodCountTab2 extends StatefulWidget {
  const MoodCountTab2({super.key});

  @override
  State<MoodCountTab2> createState() => _MoodCountTab2State();
}

class _MoodCountTab2State extends State<MoodCountTab2> {
  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<MoodCountBloc,MoodCountBlocState>(
        builder: (context,state) {
          if(state is MoodCountLoading) {
            return insightShimmerLoading(context);
          } else if(state is MoodCountLoaded) {
            return RadarChartPage(moodData:state.moodList);
          } else if(state is MoodCountError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        }
    );
  }
}
