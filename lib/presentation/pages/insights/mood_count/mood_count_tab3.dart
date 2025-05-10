import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

import '../../../blocs/mood_count/mood_count_bloc.dart';
import '../../../blocs/mood_count/mood_count_state.dart';
import '../charts/circular_chart.dart';
import '../components/insight_shimmer_loading.dart';

class MoodCountTab3 extends StatefulWidget {
  const MoodCountTab3({super.key});

  @override
  State<MoodCountTab3> createState() => _MoodCountTab3State();
}

class _MoodCountTab3State extends State<MoodCountTab3> {


  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<MoodCountBloc,MoodCountBlocState>(
        builder: (context,state) {
          if(state is MoodCountLoading) {
            return insightShimmerLoading(context);
          } else if(state is MoodCountLoaded) {
            return CircularBarChart(moodData:state.moodList);
          } else if(state is MoodCountError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        }
    );
  }
}
