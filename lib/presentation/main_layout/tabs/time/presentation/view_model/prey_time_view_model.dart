import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:islami/presentation/main_layout/tabs/time/data/model/prey_time_response.dart';
import 'package:islami/presentation/main_layout/tabs/time/domain/prey_time_use_case.dart';
import '../../../../../../core/get_city_country.dart';
import '../../../../../../core/noti.dart';

@injectable
class PreyTimeCubit extends Cubit<PreyTimeState> {
  final PreyTimeUseCase preyTimeUseCase;
  final NotificationServices notificationServices = NotificationServices();

  @factoryMethod
  PreyTimeCubit({required this.preyTimeUseCase}) : super(PreyTimeLeading());

  Future<void> getPreyTime(double lat, double lng) async {
    emit(PreyTimeLeading());
    try {
      final locationInfo = await getCityAndCountry(lat, lng);
      final city = locationInfo['city']!;
      final country = locationInfo['country']!;

      final now = DateTime.now();
      final today = DateFormat('dd-MM-yyyy').format(now);

      // 1. جلب مواقيت الصلاة من النت
      final response = await preyTimeUseCase.getPreyTime(city, country, today);
      emit(PreyTimeSuccess(response));

      // 2. حفظ البيانات في SharedPreferences
      await _cachePrayerTimes(response);

      // 3. جدولة الإشعارات
      _scheduleNotifications(response, now);
    } catch (error) {
      // لو النت فاصل
      final cached = await _loadCachedPrayerTimes();
      if (cached != null) {
        emit(PreyTimeCached(cached)); // بيانات محفوظة
      } else {
        emit(PreyTimeFailure("لا يوجد اتصال بالإنترنت ولا بيانات محفوظة."));
      }
    }
  }

  Future<void> _cachePrayerTimes(PreyTimeResponse response) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('cachedPrayerTimes', jsonEncode(response.toJson()));
  }

  Future<PreyTimeResponse?> _loadCachedPrayerTimes() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('cachedPrayerTimes');
    if (jsonString != null) {
      return PreyTimeResponse.fromJson(jsonDecode(jsonString));
    }
    return null;
  }

  void _scheduleNotifications(PreyTimeResponse response, DateTime now) {
    final timings = response.data?.timings;
    final timesToNotify = {
      'الفجر': timings?.fajr,
      'الظهر': timings?.dhuhr,
      'العصر': timings?.asr,
      'المغرب': timings?.maghrib,
      'العشاء': timings?.isha,
    };

    timesToNotify.forEach((name, timeString) {
      if (timeString != null) {
        final parsedTime = DateFormat("HH:mm").parse(timeString);
        final scheduleTime = DateTime(
          now.year,
          now.month,
          now.day,
          parsedTime.hour,
          parsedTime.minute,
        );

        notificationServices.schedulePrayerNotification(
          prayerName: name,
          prayerTime: scheduleTime,
          minutesBefore: 5,
        );
      }
    });
  }
}

// ======= States =======
sealed class PreyTimeState {}

class PreyTimeLeading extends PreyTimeState {}

class PreyTimeSuccess extends PreyTimeState {
  final PreyTimeResponse preyTimeResponse;
  PreyTimeSuccess(this.preyTimeResponse);
}

class PreyTimeCached extends PreyTimeState {
  final PreyTimeResponse preyTimeResponse;
  PreyTimeCached(this.preyTimeResponse);
}

class PreyTimeFailure extends PreyTimeState {
  final String message;
  PreyTimeFailure(this.message);
}
