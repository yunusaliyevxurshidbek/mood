import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:mood_tracker/app/auth/auth_bloc.dart';
import 'package:mood_tracker/constants/light_mode.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<AuthBloc>(context).add(AuthCheck());
    return Scaffold(
      backgroundColor: LightMode.main,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: BlocConsumer<AuthBloc, AuthState>(builder: (context, state) {
        return Container(
          height: 1.sh,
          width: 1.sw,
          alignment: Alignment.center,
          padding: EdgeInsets.only(top: 0.15.sh),
          child: Image.asset(
            "assets/logo.png",
            width: 0.6.sw,
          ),
        );
      }, listener: (context, state) {
        if (state is AppInitialed) {
          context.replace("/auth");
        } else if (state is AppInitial) {
          context.replace("/splash");
        }
      }),
      bottomNavigationBar: Container(
        height: 0.3.sh,
        alignment: Alignment.center,
        child: LoadingAnimationWidget.beat(size: 36, color: Colors.white),
      ),
    );
  }
}
