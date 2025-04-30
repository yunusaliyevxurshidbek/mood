import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MoodChartTab3 extends StatelessWidget {
  const MoodChartTab3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      color: Colors.yellow,
      height: 50,
      width: 120,
      child: const Text("Dot Chart",style: TextStyle(fontSize: 25,color: Colors.white),),
    );
  }
}