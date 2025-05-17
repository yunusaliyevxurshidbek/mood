import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/light_mode.dart';
import '../../../core/services/log_service.dart';
import '../../../data/repositories/save_device_info_to_firebase.dart';
import '../../blocs/sign_in/signin_bloc.dart';
import '../../blocs/sign_in/signin_event.dart';
import '../../blocs/sign_in/signin_state.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/email_input.dart';
import '../../widgets/password_input.dart';
import '../../widgets/social_button.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isChecked = false;
  String email = "";
  String password = "";

  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString("saved_email");
    final savedPassword = prefs.getString("saved_password");
    final rememberMe = prefs.getBool("remember_me") ?? false;

    if (rememberMe && savedEmail != null && savedPassword != null) {
      setState(() {
        emailController.text = savedEmail;
        passwordController.text = savedPassword;
        isChecked = rememberMe;
        email = savedEmail;
        password = savedPassword;
      });
    }
  }

  Future<void> _saveCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    if (isChecked) {
      await prefs.setString("saved_email", email);
      await prefs.setString("saved_password", password);
      await prefs.setBool("remember_me", true);
    } else {
      await prefs.remove("saved_email");
      await prefs.remove("saved_password");
      await prefs.setBool("remember_me", false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsetsDirectional.only(start: 15),
          child: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(true),
          ),
        ),
      ),
      body: BlocListener<SignInBloc, SignInState>(
        listener: (context, state) async {
          if (state is SignInLoading) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) =>
                  const Center(child: CircularProgressIndicator()),
            );
          } else if (state is SignInSuccess) {
            try {
              await saveDeviceInfoToFirestore();
              LogService.i("Device info saved & Navigated to loader");
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text(state.successMessage ?? "Login Successful!")),
              );
              context.go("/loader");
            } catch (e) {
              LogService.e("Error: $e");
            }
          } else if (state is SignInFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage)),
            );
            Navigator.pop(context);
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsetsDirectional.only(start: 24.sp, end: 24.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                "Welcome Back! 👋",
                style: GoogleFonts.urbanist(
                    fontSize: 24.sp, fontWeight: FontWeight.w600),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  "Continue tracking your mood and earning badges",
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
                onChanged: (text) {
                  setState(() {
                    email = text;
                  });
                },
              ),
              const SizedBox(
                height: 15,
              ),
              PasswordInput(
                controller: passwordController,
                onChanged: (text) {
                  setState(() {
                    password = text;
                  });
                },
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Checkbox(
                        onChanged: (checked) {
                          setState(() {
                            isChecked = checked ?? false;
                          });
                        },
                        value: isChecked,
                        checkColor: Colors.white,
                        activeColor: LightMode.main,
                      ),
                      Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                isChecked = !isChecked;
                              });
                            },
                            child: Text(
                              "Remember me",
                              style: GoogleFonts.urbanist(
                                  color: Colors.black,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                          )),
                    ],
                  ),
                  Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          context.push("/forgot");
                        },
                        child: Text(
                          "Forgot Password?",
                          style: GoogleFonts.urbanist(
                              color: LightMode.main,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600),
                        ),
                      ))
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  const Expanded(child: Divider()),
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.symmetric(horizontal: 10),
                    child: Text(
                      "or continue with",
                      style: GoogleFonts.urbanist(
                          color: Colors.black.withOpacity(0.5),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(
                height: 15,
              ),

              //! social_buttons:
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  SocialButton(
                    width: 80,
                    bgColor: Colors.transparent,
                    onClick: () async {
                      context
                          .read<SignInBloc>()
                          .add(const GoogleSignUpRequested());
                    },
                    icon: "assets/images/google.png",
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  SocialButton(
                    width: 80,
                    bgColor: Colors.transparent,
                    onClick: () {},
                    icon: "assets/images/apple.png",
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  SocialButton(
                    width: 80,
                    bgColor: Colors.transparent,
                    onClick: () async {
                      context
                          .read<SignInBloc>()
                          .add(const FacebookSignUpRequested());
                    },
                    icon: "assets/images/facebook.png",
                  )
                ],
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding:
            const EdgeInsetsDirectional.only(start: 24, end: 24, bottom: 36),
        child: CustomButton(
          onClick: () async {
            if (isChecked) {
              await _saveCredentials();
            }
            context.read<SignInBloc>().add(SignInRequested(
                email: emailController.text,
                password: passwordController.text));
          },
          text: "Sign In",
          bgColor: LightMode.main,
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
