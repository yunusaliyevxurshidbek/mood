import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/auth/secure.dart';

import '../../../core/constants/light_mode.dart';
import '../../blocs/forgot_password/forgot_bloc.dart';
import '../../blocs/forgot_password/forgot_event.dart';
import '../../blocs/forgot_password/forgot_state.dart';
import '../../widgets/custom_button.dart';

class OtpVerification extends StatefulWidget {
  final String? email;
  const OtpVerification({super.key, this.email});

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  String otpCode = "";
  int resendTimer = 60;
  late Timer timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    resendTimer = 60;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendTimer > 0) {
        setState(() => resendTimer--);
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgotPasswordBloc, ForgotPasswordState>(
      listener: (context, state) {
        if (state is OtpVerifiedSuccess) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Secure(
                email: widget.email,
                otp: otpCode,
              ),
            ),
          );
        } else if (state is ForgotPasswordError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: context.colors.onPrimary,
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
                "Enter OTP Code 🔐",
                style: GoogleFonts.urbanist(
                    fontSize: 24.sp, fontWeight: FontWeight.w600),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  "Check your email inbox for a message from Mood. Enter the one-time verification code below to proceed with resetting your password.",
                  style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                      color: Colors.black.withOpacity(0.5)),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                width: 1.sw,
                child: OtpTextField(
                  numberOfFields: 4,
                  borderColor: LightMode.main,
                  focusedBorderColor: LightMode.main,
                  fieldWidth: 0.25.sw - 25,
                  showFieldAsBox: true,
                  fieldHeight: 66,
                  borderRadius: BorderRadius.circular(12),
                  enabled: resendTimer > 0,
                  onCodeChanged: (String verificationCode) {
                    otpCode = verificationCode;
                  },
                  onSubmit: (String verificationCode) {
                    otpCode = verificationCode;
                  },
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                width: 1.sw,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    resendTimer > 0
                        ? RichText(
                            text: TextSpan(
                                text: "You can resend the code in ",
                                style: GoogleFonts.urbanist(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                    color: context.colors.greyScale700),
                                children: <TextSpan>[
                                TextSpan(
                                  text: "$resendTimer",
                                  style: GoogleFonts.urbanist(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.sp,
                                      color: LightMode.main),
                                ),
                                TextSpan(
                                  text: " seconds",
                                  style: GoogleFonts.urbanist(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.sp,
                                      color: context.colors.greyScale700),
                                )
                              ]))
                        : Text(
                            "Please resend code!",
                            style: GoogleFonts.urbanist(
                                fontWeight: FontWeight.w400,
                                color: context.colors.greyScale700,
                                fontSize: 16.sp),
                          ),
                    const SizedBox(
                      height: 10,
                    ),
                    InkWell(
                      onTap: resendTimer == 0
                          ? () {
                              context.push("/forgot");
                            }
                          : null,
                      child: Text(
                        "Resend code",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          color: resendTimer == 0
                              ? context.colors.primary
                              : context.colors.greyScale700,
                        ),
                      ),
                    ),
                  ],
                ),
              )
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
                if (otpCode.length == 4) {
                  context.read<ForgotPasswordBloc>().add(
                        VerifyOtpEvent(widget.email!, otpCode),
                      );
                }
              },
              child: CustomButton(
                text: state is ForgotPasswordLoading
                    ? "Confirming..."
                    : "Confirm",
                bgColor: context.colors.primary,
                color: Colors.white,
              ),
            );
          }),
        ),
      ),
    );
  }
}
