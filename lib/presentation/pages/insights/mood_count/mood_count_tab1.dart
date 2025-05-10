import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mood_tracker/presentation/blocs/mood_count/mood_count_bloc.dart';
import 'package:mood_tracker/presentation/blocs/mood_count/mood_count_state.dart';
import 'package:mood_tracker/presentation/pages/insights/charts/gauge_chart.dart';
import 'package:mood_tracker/presentation/pages/insights/components/insight_shimmer_loading.dart';

class MoodCountTab1 extends StatefulWidget {
  const MoodCountTab1({super.key});

  @override
  State<MoodCountTab1> createState() => _MoodCountTab1State();
}

class _MoodCountTab1State extends State<MoodCountTab1> {
  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<MoodCountBloc,MoodCountBlocState>(
      builder: (context,state) {
        if(state is MoodCountLoading) {
          return insightShimmerLoading(context);
        } else if(state is MoodCountLoaded) {
          return GaugeChart(moodData:state.moodList);
        } else if(state is MoodCountError) {
          return Center(child: Text(state.message));
        }
        return const SizedBox();
      }
    );
  }
}
