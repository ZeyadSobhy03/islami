import 'package:material_ui/material_ui.dart';
import 'package:islami/presentation/main_layout/tabs/radio/radio.dart';
import 'package:islami/presentation/main_layout/tabs/radio/widgets/reciters_tab.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/azkar/evening_azkar/evening_azkar.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/azkar/morning_azkar_after_sleep/morning_azkar_after_sleep.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/azkar/prophets_dua/prophets_dua.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/azkar/quranic_dua/quranic_dua.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/azkar/sleep_azkar/sleep_azkar.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/azkar/tasbeeh/tasbeeh.dart';
import 'package:islami/presentation/onBoarding/on_boarding_pages.dart';

import '../../presentation/main_layout/home.dart';
import '../../presentation/main_layout/tabs/hadith/hadis_detail/hadis_detail.dart';
import '../../presentation/main_layout/tabs/time/presentation/azkar/morning_azkar/morning_azkar.dart';
import '../../presentation/main_layout/tabs/time/presentation/azkar/prayer_azkar/prayer_azkar.dart';
import '../../presentation/quran_detail/quran_detail.dart';

class RouteManger {
  static const String onBoardingPages = '/onBoardingPage';
  static const String home = '/home';
  static const String quranDetail = '/quranDetail';
  static const String hadisDetail = '/hadisDetail';
  static const String morningAzkar = '/morningAzkar';
  static const String eveningAzkar = '/eveningAzkar';
  static const String prayerAzkar = '/prayerAzkar';
  static const String tasbeeh = '/tasbeeh';
  static const String sleepAzkar = '/sleepAzkar';
  static const String morningAzkarAfterSleep = '/morningAzkarAfterSleep';
  static const String quranicDua = '/quranicDua';
  static const String prophetsDua = '/prophetsDua';
  static const String recitersTab = '/RecitersTab';
  static const String radioTab = '/radioTab';

  static Route<dynamic> routes(RouteSettings setting) {
    switch (setting.name) {
      case onBoardingPages:
        return MaterialPageRoute(builder: (context) => OnBoardingPages());
      case home:
        return MaterialPageRoute(builder: (context) => Home());
      case quranDetail:
        return MaterialPageRoute(
          builder: (context) => QuranDetail(),
          settings: setting,
        );
      case hadisDetail:
        return MaterialPageRoute(
          builder: (context) => HadisDetail(),
          settings: setting,
        );
      case morningAzkar:
        return MaterialPageRoute(builder: (context) => MorningAzkar());
      case eveningAzkar:
        return MaterialPageRoute(builder: (context) => EveningAzkar());
      case prayerAzkar:
        return MaterialPageRoute(builder: (context) => PrayerAzkar());
      case tasbeeh:
        return MaterialPageRoute(builder: (context) => Tasbeeh());
      case sleepAzkar:
        return MaterialPageRoute(builder: (context) => SleepAzkar());
      case morningAzkarAfterSleep:
        return MaterialPageRoute(
          builder: (context) => MorningAzkarAfterSleep(),
        );
      case quranicDua:
        return MaterialPageRoute(builder: (context) => QuranicDua());
      case prophetsDua:
        return MaterialPageRoute(builder: (context) => ProphetsDua());
      case recitersTab:
        return MaterialPageRoute(
          builder: (context) => RecitersTab(),
          settings: setting,
        );
      case radioTab:
        return MaterialPageRoute(builder: (context) => RadioTab(),settings: setting);
      default:
        return MaterialPageRoute(
          builder: (context) {
            return Scaffold(
              backgroundColor: Colors.white,
              body: Text('no route found', style: TextStyle(color: Colors.red)),
            );
          },
        );
    }
  }
}
