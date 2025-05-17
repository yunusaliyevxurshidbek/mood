import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/forgot_password/forgot_bloc.dart';
import 'package:mood_tracker/presentation/blocs/forgot_password/forgot_state.dart';
import '../../blocs/forgot_password/forgot_event.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/email_input.dart';

class ForgetPassword extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgotPasswordBloc, ForgotPasswordState>(
      listener: (context, state) {
        if (state is OtpSentSuccess) {
          context.push('/otp_vertification', extra: state.email);
        } else if (state is ForgotPasswordError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: Padding(
            padding: const EdgeInsetsDirectional.only(start: 15),
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(context),
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsetsDirectional.only(start: 24.sp, end: 24.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                "Forgot Your Password? 🔑 ",
                style: GoogleFonts.urbanist(
                    fontSize: 24.sp, fontWeight: FontWeight.w600),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  "Enter the email associated with your Lumio account below. We’ll send you an OTP code to reset your password.",
                  style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                      color: Colors.black.withOpacity(0.5)),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              EmailInput(
                  controller: emailController,
                  title: "Your Registered Email",
                  onChanged: (text) {}),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsetsDirectional.only(
              start: 24, end: 24, bottom: 36),
          child: BlocBuilder<ForgotPasswordBloc, ForgotPasswordState>(
            builder: (context, state) {
              return GestureDetector(
                onTap: () {
                  context.read<ForgotPasswordBloc>().add(
                        SendOtpEvent(emailController.text.trim()),
                      );
                },
                child: CustomButton(
                  text: state is ForgotPasswordLoading
                      ? "Sending..."
                      : "Send OTP Code",
                  bgColor: context.colors.primary,
                  color: context.colors.onPrimary,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
