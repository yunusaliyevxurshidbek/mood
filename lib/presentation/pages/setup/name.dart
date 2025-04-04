import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../blocs/setup/setup_bloc.dart';
import '../../blocs/setup/setup_event.dart';
import '../../blocs/setup/setup_state.dart';
import '../../widgets/custom_input.dart';

class Name extends StatelessWidget {
  const Name({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text(
            "What should we call you?",
            textAlign: TextAlign.center,
            style: GoogleFonts.urbanist(
                fontSize: 24.sp, fontWeight: FontWeight.w700),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 20),
            child: Text(
              "First things first, enter your nickname.",
              textAlign: TextAlign.center,
              style: GoogleFonts.urbanist(
                  fontSize: 14.sp, fontWeight: FontWeight.w500),
            ),
          ),
          BlocBuilder<SetupBloc, SetupState>(
            builder: (context,state) {
              return CustomInput(
                onChanged: (value) {
                  context.read<SetupBloc>().add(NameChanged(value));
                } ,
              );
            },
          )
        ],
      ),
    );
  }
}
