import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/presentation/blocs/account_security/deactivate_bloc.dart';
import 'package:mood_tracker/presentation/blocs/auth/auth_bloc.dart';
import 'package:mood_tracker/presentation/blocs/average_daily_mood/average_daily_bloc.dart';
import 'package:mood_tracker/presentation/blocs/calendar/calendar_bloc.dart';
import 'package:mood_tracker/presentation/blocs/daily_activity/daily_activity_bloc.dart';
import 'package:mood_tracker/presentation/blocs/feeling_seelction/feeling_selection_bloc.dart';
import 'package:mood_tracker/presentation/blocs/forgot_password/forgot_bloc.dart';
import 'package:mood_tracker/presentation/blocs/internet_connection/connectivity_cubit.dart';
import 'package:mood_tracker/presentation/blocs/mood_chart/mood_chart_bloc.dart';
import 'package:mood_tracker/presentation/blocs/mood_chart/mood_chart_event.dart';
import 'package:mood_tracker/presentation/blocs/personal_info/personal_info_cubit.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/sign_in/signin_bloc.dart';
import 'package:mood_tracker/presentation/blocs/sign_up/signup_bloc.dart';
import 'package:mood_tracker/presentation/blocs/splash/splash_bloc.dart';
import 'package:mood_tracker/presentation/blocs/streaks_count/streak_count_bloc.dart';
import 'package:mood_tracker/presentation/blocs/volume/volume_cubit.dart';
import 'package:mood_tracker/presentation/pages/internet_connection/connectivity_wrapper.dart';
import 'package:mood_tracker/presentation/pages/home/home.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_colors.dart';
import 'core/router.dart';
import 'core/services/log_service.dart';
import 'core/services/notification_service.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/check_user_login.dart';
import 'core/services/theme_mode_type.dart';
import 'data/repositories/date_repository.dart';
import 'firebase_options.dart';
import 'package:timezone/data/latest.dart' as tz;

const platform = MethodChannel('com.mood.mood_tracker/update_widget');

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final themeManager = ThemeManager();
  await themeManager.loadThemePreference();

  tz.initializeTimeZones();
  await NotificationService().initialize();

  runApp(
    ChangeNotifierProvider(
      create: (context) => themeManager,
      child: MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  final authRepository = AuthRepositoryLogin();

  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);

    return RepositoryProvider(
      create: (context) => DateRepository(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => AuthBloc(authRepository)),
          BlocProvider(create: (_) => SplashBloc()),
          BlocProvider(
              create: (_) => SignInBloc(authRepository: AuthRepositoryImpl())),
          BlocProvider(
              create: (_) => SignUpBloc(authRepository: AuthRepositoryImpl())),
          BlocProvider(create: (_) => SetupBloc()),
          BlocProvider(create: (_) => ForgotPasswordBloc()),
          BlocProvider(create: (_) => PersonalInfoCubit()..fetchUserData()),
          BlocProvider(create: (_) => VolumeCubit()),
          BlocProvider(create: (_) => AverageDailyBloc()),
          BlocProvider(create: (_) => CalendarBloc()),
          BlocProvider(create: (_) => StreakCountBloc()),
          BlocProvider(create: (context) => ConnectivityCubit()),
          BlocProvider(create: (context) => AccountBloc()),
          BlocProvider(
              create: (context) => DailyActivityBloc(
                    dateRepository: context.read<DateRepository>(),
                  )),
          BlocProvider(
              create: (context) => FeelingSelectionBloc(
                    dateRepository: context.read<DateRepository>(),
                  )),
        ],
        child: ScreenUtilInit(
          designSize: const Size(430, 932),
          builder: (_, child) {
            return BlocBuilder<ConnectivityCubit, ConnectivityStatus>(
                builder: (context, connectivityState) {
              return MaterialApp.router(
                routerConfig: router,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                // themeMode: themeManager.materialThemeMode,
                themeMode: ThemeMode.light,
                builder: (context, child) {
                  return ConnectivityWrapper(child: child ?? Container());
                },
              );
            });
          },
        ),
      ),
    );
  }
}
