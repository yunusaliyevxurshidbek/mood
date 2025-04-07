import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/presentation/blocs/auth/auth_bloc.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/sign_in/signin_bloc.dart';
import 'package:mood_tracker/presentation/blocs/sign_up/signup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/splash/splash_bloc.dart';
import 'package:mood_tracker/presentation/blocs/theme_cubit.dart';
import 'package:mood_tracker/presentation/pages/auth/auth.dart';
import 'core/constants/app_colors.dart';
import 'core/router.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/check_user_login.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MainApp());

  final dispatcher = WidgetsBinding.instance.platformDispatcher;
  LogService.e("Initial brightness: ${dispatcher.platformBrightness}");

  dispatcher.onPlatformBrightnessChanged = () {
    LogService.w("System brightness changed to: ${dispatcher.platformBrightness}");
  };
}


class MainApp extends StatelessWidget {
  final authRepository = AuthRepositoryLogin();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc(authRepository)),
        BlocProvider(create: (_) => SplashBloc()),
        BlocProvider(create: (_) => SignInBloc(authRepository: AuthRepositoryImpl())),
        BlocProvider(create: (_) => SetupBloc()),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, child) {
          return Builder(
            builder: (context) {
              final brightness = context.watch<ThemeCubit>().state;
              print("Current theme mode: $brightness");

              return MaterialApp.router(
                routerConfig: router,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: brightness == Brightness.dark
                    ? ThemeMode.dark
                    : ThemeMode.light,
              );
            },
          );
        },
      ),
    );
  }
}
