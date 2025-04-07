import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/presentation/blocs/auth/auth_bloc.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/sign_in/signin_bloc.dart';
import 'package:mood_tracker/presentation/blocs/sign_up/signup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/splash/splash_bloc.dart';
import 'package:mood_tracker/presentation/pages/auth/auth.dart';
import 'core/constants/app_colors.dart';
import 'core/router.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/check_user_login.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp( MainApp());
}

class MainApp extends StatelessWidget {
  final authRepository = AuthRepositoryLogin();
  MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(AuthRepositoryLogin()),
        ),

        BlocProvider(create: (context) => AuthBloc(authRepository)),

        BlocProvider<SplashBloc>(
          create: (BuildContext context) => SplashBloc(),
        ),
        BlocProvider(
            create: (BuildContext context) => SignInBloc(authRepository: AuthRepositoryImpl()) ),
        BlocProvider(create: (BuildContext context) => SetupBloc()),

      ],
      child: ScreenUtilInit(
          designSize: const Size(430, 932),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return MaterialApp.router(
              routerConfig: router,
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: ThemeMode.light,
            );
          }),
    );
  }
}
