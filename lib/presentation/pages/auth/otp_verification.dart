import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(context),
          ),
        ),
      ),
      body: BlocConsumer<ForgotPasswordBloc, ForgotPasswordState>(
          listener: (context, state) {
            if (state is ForgotPasswordSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Vertification Confirmed!")),
              );
              context.push("secure",extra: widget.email);

            } else if (state is ForgotPasswordFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage)),
              );
            }
          },

        builder: (context,state) {
          return SingleChildScrollView(
            padding: EdgeInsets.only(left: 24.sp, right: 24.sp),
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
                    onCodeChanged: (String code) {},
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
                      RichText(
                          text: TextSpan(
                              text: "You can resend the code in ",
                              style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16.sp,
                                  color: Colors.black.withOpacity(0.5)),
                              children: <TextSpan>[
                            TextSpan(
                              text: "56",
                              style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16.sp,
                                  color: LightMode.main),
                            ),
                            TextSpan(
                              text: " seconds",
                              style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16.sp,
                                  color: Colors.black.withOpacity(0.5)),
                            )
                          ])),
                      const SizedBox(
                        height: 10,
                      ),
                      InkWell(
                        onTap: () {
                          context.push("/forgot");
                        },
                        child: Text(
                          "Resend code",
                          style: GoogleFonts.urbanist(
                              fontWeight: FontWeight.w600,
                              fontSize: 14.sp,
                              color: Colors.black.withOpacity(0.5)),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        }
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(left: 24, right: 24, bottom: 36),
        child: GestureDetector(
          onTap: () {
            if (otpCode.length == 4) {
              context.read<ForgotPasswordBloc>().add(
                VerifyOtpRequested(widget.email.toString(), otpCode),   //! error
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Please enter the OTP code")),
              );
            }
          },
          child: CustomButton(
            text: "Confirm OTP Code",
            bgColor: context.colors.primary,
            color: Colors.white,

          ),
        ),
      ),
    );
  }
}
