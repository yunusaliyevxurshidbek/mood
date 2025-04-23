import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/presentation/blocs/add_more_details/more_details_bloc.dart';
import 'package:mood_tracker/presentation/blocs/auth/auth_bloc.dart';
import 'package:mood_tracker/presentation/blocs/daily_activity/daily_activity_bloc.dart';
import 'package:mood_tracker/presentation/blocs/forgot_password/forgot_bloc.dart';
import 'package:mood_tracker/presentation/blocs/personal_info/personal_info_cubit.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/sign_in/signin_bloc.dart';
import 'package:mood_tracker/presentation/blocs/sign_up/signup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/splash/splash_bloc.dart';
import 'package:mood_tracker/presentation/pages/record_daily_activity/add_more_details.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_colors.dart';
import 'core/router.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/check_user_login.dart';
import 'core/services/theme_mode_type.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final themeManager = ThemeManager();

  await themeManager.loadThemePreference();

  runApp(
    ChangeNotifierProvider(
      create: (context) => themeManager,
      child:  MainApp(),
    ),
  );
}


class MainApp extends StatelessWidget {
  final authRepository = AuthRepositoryLogin();


  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc(authRepository)),
        BlocProvider(create: (_) => SplashBloc()),
        BlocProvider(create: (_) => SignInBloc(authRepository: AuthRepositoryImpl())),
        BlocProvider(create: (_) => SignUpBloc(authRepository: AuthRepositoryImpl())),
        BlocProvider(create: (_) => SetupBloc()),
        BlocProvider(create: (_) => ForgotPasswordBloc()),
        BlocProvider(create: (_) => PersonalInfoCubit()..fetchUserData()),

      ],
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, child) {
          return MaterialApp.router(
            routerConfig: router,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            // themeMode: themeManager.materialThemeMode,
            themeMode: ThemeMode.light,
          );
        },
      ),
    );
  }
}
