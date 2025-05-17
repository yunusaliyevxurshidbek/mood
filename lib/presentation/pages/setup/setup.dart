import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/setup/personalizing.dart';
import 'package:mood_tracker/presentation/pages/setup/name.dart';
import 'package:mood_tracker/presentation/pages/setup/gender.dart';
import 'package:mood_tracker/presentation/pages/setup/birthday.dart';
import 'package:mood_tracker/presentation/pages/setup/emoji_theme.dart';
import 'package:mood_tracker/presentation/pages/setup/color_palette.dart';
import 'package:mood_tracker/presentation/pages/setup/record_type.dart';
import 'package:mood_tracker/presentation/pages/setup/reminder_time.dart';
import 'package:mood_tracker/presentation/pages/setup/hear_about.dart';
import '../../../data/repositories/save_to_firebase.dart';
import '../../blocs/setup/setup_bloc.dart';
import '../../blocs/setup/setup_event.dart';
import '../../blocs/setup/setup_state.dart';
import '../../widgets/custom_button.dart';
import 'components/indicator.dart';

class Setup extends StatelessWidget {
  const Setup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.watch<SetupBloc>().state.currentStep == 7
          ? const Color(0xfff5f5f5)
          : Colors.white,
      appBar: context.watch<SetupBloc>().state.currentStep == 8
          ? null
          : AppBar(
              surfaceTintColor: Colors.transparent,
              backgroundColor: Colors.transparent,
              centerTitle: true,
              title: BlocBuilder<SetupBloc, SetupState>(
                builder: (context, state) {
                  return Indicator(page: state.currentStep);
                },
              ),
              actions: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 24),
                  child: BlocBuilder<SetupBloc, SetupState>(
                    builder: (context, state) {
                      return Text(
                        "${state.currentStep + 1} / 8",
                        style: GoogleFonts.urbanist(
                            fontSize: 20.sp, fontWeight: FontWeight.w600),
                      );
                    },
                  ),
                )
              ],
              leading: Padding(
                padding: const EdgeInsetsDirectional.only(start: 15),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    final bloc = context.read<SetupBloc>();
                    if (bloc.state.currentStep == 0) {
                      context.pop();
                    } else {
                      bloc.add(PreviousStep());
                    }
                  },
                ),
              ),
            ),
      body: BlocBuilder<SetupBloc, SetupState>(
        builder: (context, state) {
          final bloc = context.read<SetupBloc>();
          return SingleChildScrollView(
            controller: bloc.pageController,
            padding:
                const EdgeInsetsDirectional.only(start: 24, end: 24, top: 20),
            child: [
              Name(),
              Gender(),
              Birthday(),
              EmojiTheme(),
              ColorPalette(),
              RecordType(),
              ReminderTime(),
              HearAbout(),
              Personalizing()
            ][state.currentStep],
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<SetupBloc, SetupState>(
        builder: (context, state) {
          return state.currentStep < 8
              ? Container(
                  padding: const EdgeInsetsDirectional.only(
                      start: 24, end: 24, bottom: 36),
                  child: BlocListener<SetupBloc, SetupState>(
                    listener: (context, state) {
                      if (state.errorMessage != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.errorMessage!)),
                        );
                      }
                    },
                    child: CustomButton(
                      text: state.currentStep == 7 ? "Finish" : "Continue",
                      bgColor: context.colors.primary,
                      color: context.colors.onPrimary,
                      onClick: () {
                        if (state.currentStep == 7) {
                          saveToFirebase(context);
                          context
                              .read<SetupBloc>()
                              .add(NavigateToPersonalizingPage());
                        } else {
                          if (state.name.isNotEmpty &&
                              state.errorMessage == null) {
                            context.read<SetupBloc>().add(ValidateStep());
                          } else {
                            return null;
                          }
                        }
                      },
                    ),
                  ),
                )
              : const SizedBox();
        },
      ),
    );
  }
}
