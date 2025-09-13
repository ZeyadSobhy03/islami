import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/core/di/di.dart';
import 'package:islami/core/noti.dart';
import 'package:islami/core/routes/route_manger.dart';
import 'package:islami/islami_app.dart';
import 'package:islami/presentation/main_layout/tabs/quran/cubit/most_recent_cubit.dart';
import 'package:islami/presentation/main_layout/tabs/radio/presentation/view_model/radio_view_model/radio_view_model.dart';
import 'package:islami/presentation/main_layout/tabs/radio/presentation/view_model/reciters_view_model/reciters_view_model.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/view_model/prey_time_view_model.dart';
import 'package:islami/presentation/onBoarding/local/local.dart';
import 'core/time_zone.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  configureDependencies();
  await setupTimeZone();
  await NotificationServices().initialNotification();
  final isOnBoardingCompleted = await LocalStorage.isOnBoardingCompleted();


  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => MostRecentCubit(),),
        BlocProvider(
          create:
              (context) => getIt<PreyTimeCubit>(),
        ),
        BlocProvider(
          create:
              (context) => getIt<RadioCubit>(),
        ),
        BlocProvider(
          create:
              (context) => getIt<RecitersCubit>(),
        ),
      ],
      child: IslamiApp(
        initialRoute: isOnBoardingCompleted
            ? RouteManger.home
            : RouteManger.onBoardingPages,
      ),
    ),
  );
}
