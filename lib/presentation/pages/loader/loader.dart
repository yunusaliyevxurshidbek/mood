import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:mood_tracker/core/services/is_first_launch.dart';
import '../../../core/constants/light_mode.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';


class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightMode.main,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: FutureBuilder<bool>(
        future: IsFirstLaunch.getFirstTime(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return _buildLoadingUI();
          }

          final isFirstTime = snapshot.data!;

          return BlocListener<AuthBloc, AuthState>(
            listener: (context, state) async {
              if (isFirstTime) {
                await IsFirstLaunch.setFirstTime(false);
                context.go("/splash");
                return;
              }

              if (state is Authenticated) {
                final userId = state.user.uid;
                final userDoc = await FirebaseFirestore.instance
                    .collection("users")
                    .doc(userId)
                    .get();

                final name = userDoc.data()?['name'] ?? "";

                if (name.isEmpty) {
                  context.go("/setup");
                } else {
                  context.go("/");
                }
              } else if (state is UnAuthenticated) {
                context.go("/auth");
              }
            },
            child: _buildLoadingUI(),
          );
        },
      ),
      bottomNavigationBar: Container(
        height: 0.3.sh,
        alignment: Alignment.center,
        child: LoadingAnimationWidget.beat(size: 36, color: Colors.white),
      ),
    );
  }

  Widget _buildLoadingUI() {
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
  }
}
