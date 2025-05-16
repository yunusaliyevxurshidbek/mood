import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/light_mode.dart';
import '../../../core/services/log_service.dart';
import '../../../data/repositories/check_user_login.dart';
import '../../../data/repositories/save_device_info_to_firebase.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_event.dart';
import '../../blocs/auth/auth_state.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/social_button.dart';


class Auth extends StatelessWidget {
  final authRepository = AuthRepositoryLogin();
  Auth({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          backgroundColor: const Color(0xffFFFFFF),
          appBar: AppBar(
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.transparent,
          ),
          extendBodyBehindAppBar: true,
          body: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) async{
              if (state is AuthLoading) {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => const Center(child: CircularProgressIndicator()),
                );
              } else if (state is AuthSuccess) {
                   try{
                     await saveDeviceInfoToFirestore();
                     Navigator.of(context).pop();
                     ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(content: Text(state.successMessage)),
                     );
                     context.push("/setup");
                   } catch(e) {
                     LogService.e("Error: $e");
                   }
              } else if (state is AuthFailure) {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.errorMessage)),
                );
              }
            },

            child: Container(
              width: 1.sw,
              padding: const EdgeInsets.only(left: 24, right: 24, top: 30),
              child: SingleChildScrollView(
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        Image.asset(
                          "assets/logo_white.png",
                          width: 0.5.sw,
                        ),
                        Text(
                          "Let's Get Started!",
                          style: GoogleFonts.urbanist(
                              color: const Color(0xff212121),
                              fontSize: 32.sp,
                              height: 1.4,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Let's dive into your account",
                          style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w400,
                            fontSize: 18.sp,
                            height: 1.4,
                            color: const Color(0xff616161),
                          ),
                        )
                      ],
                    ),
                    Column(
                      spacing: 10,
                      children: <Widget>[
                        SocialButton(
                          text: "Continue with Google",
                          bgColor: Colors.transparent,
                          onClick: () async{
                            context.read<AuthBloc>().add(GoogleSignInRequested());
                            },
                          icon: "assets/images/google.png",
                        ),

                        // SocialButton(
                        //   text: "Continue with Apple",
                        //   bgColor: Colors.transparent,
                        //   onClick: () {},
                        //   icon: "assets/images/apple.png",
                        // ),
                        // const SizedBox(
                        //   height: 10,
                        // ),
                        SocialButton(
                          text: "Continue with Facebook",
                          bgColor: Colors.transparent,
                          onClick: () async{
                            context.read<AuthBloc>().add(FacebookSignInRequested());
                            },
                          icon: "assets/images/facebook.png",
                        ),
                        SocialButton(
                          text: "Guest Mode",
                          bgColor: Colors.transparent,
                          onClick: () async{
                            context.read<AuthBloc>().add(GuestModeSignUpRequested());
                          },
                          icon: "assets/images/guest_mode.png",
                        ),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        CustomButton(
                          onClick: () {
                            context.push("/sign_up");
                          },
                          text: "Sign Up",
                          bgColor: LightMode.main,
                          color: Colors.white,
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        CustomButton(
                          onClick: () {
                            context.push("/sign_in");
                          },
                          text: "Sign In",
                          bgColor: LightMode.main.withOpacity(0.1),
                          color: LightMode.main,
                        )
                
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Container(
            alignment: Alignment.center,
            height: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                InkWell(
                  onTap: () {
                    context.push("/privacy");
                  },
                  child: Text(
                    "Privacy Policy",
                    style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff616161),
                        height: 1.6,
                        fontSize: 14.sp),
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                InkWell(
                  onTap: () {
                    context.push("/terms");
                  },
                  child: Text(
                    "Term of Service",
                    style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff616161),
                        height: 1.6,
                        fontSize: 14.sp),
                  ),
                )
              ],
            ),
          ),
        );

  }
}
