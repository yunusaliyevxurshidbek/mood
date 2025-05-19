import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/constants/light_mode.dart';
import '../../../core/services/is_first_launch.dart';

class Loader extends StatefulWidget {
  const Loader({super.key});

  @override
  State<Loader> createState() => _LoaderState();
}

class _LoaderState extends State<Loader> {
  @override
  void initState() {
    super.initState();
    _handleNavigation();
  }

  Future<void> _handleNavigation() async {
    await Future.delayed(const Duration(milliseconds: 1500));

    final isFirstTime = await IsFirstLaunch.getFirstTime();

    if (isFirstTime) {
      await IsFirstLaunch.setFirstTime(false);
      if (context.mounted) context.go("/splash");
      return;
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      if (context.mounted) context.go("/auth");
      return;
    }

    final userDoc = await FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .get();

    final name = userDoc.data()?['name'];

    if (name == null) {
      if (context.mounted) context.go("/setup");
    } else {
      if (context.mounted) context.go("/task_input");   //! /
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightMode.main,
      body: _buildLoadingUI(),
      bottomNavigationBar: Container(
        height: 0.3.sh,
        alignment: Alignment.center,
        child: LoadingAnimationWidget.beat(
          size: 36,
          color: Colors.white,
        ),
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
