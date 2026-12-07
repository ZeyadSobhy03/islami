import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';
import 'package:islami/core/routes/route_manger.dart';

import 'package:islami/presentation/main_layout/tabs/time/data/model/prey_time_response.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/view_model/prey_time_view_model.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/widgets/card_azkar.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/widgets/card_prey_time.dart';

class Time extends StatefulWidget {
  const Time({super.key});

  @override
  State<Time> createState() => _TimeState();
}

class _TimeState extends State<Time> {
  double? lat;
  double? lng;

  @override
  void initState() {
    super.initState();
    _loadLocationAndFetchPrayerTime();
  }

  Future<void> _loadLocationAndFetchPrayerTime() async {
    final prefs = await SharedPreferences.getInstance();
    lat = prefs.getDouble('latitude');
    lng = prefs.getDouble('longitude');

    if (lat != null && lng != null) {
      if (!mounted) return;
      context.read<PreyTimeCubit>().getPreyTime(lat!, lng!);
    } else {
      Fluttertoast.showToast(
        msg: 'لم يتم تحديد الموقع. الرجاء تحديد الموقع أولاً.',
        fontSize: 20.sp,
        backgroundColor: Colors.red,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }

  String getNextPrayerName(Map<String, String> timings) {
    final now = DateTime.now();
    final today = DateFormat('yyyy-MM-dd').format(now);

    final prayers = {
      'الفجر': timings['Fajr'],
      'الظهر': timings['Dhuhr'],
      'العصر': timings['Asr'],
      'المغرب': timings['Maghrib'],
      'العشاء': timings['Isha'],
    };

    for (final entry in prayers.entries) {
      final time = DateTime.tryParse('$today ${entry.value}:00');
      if (time != null && time.isAfter(now)) return entry.key;
    }
    return 'الفجر';
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Positioned.fill(
          child: Image.asset(ImageManger.islamiImage1, fit: BoxFit.cover),
        ),
        Container(color: ColorManger.black20.withValues(alpha: 0.7)),

        Padding(
          padding: REdgeInsets.all(8.0),
          child: ListView(
            children: [
              Image.asset(ImageManger.upperImage),
              SizedBox(height: 8.h),


              BlocConsumer<PreyTimeCubit, PreyTimeState>(
                listener: (context, state) {
                  if (state is PreyTimeFailure) {
                    Fluttertoast.showToast(
                      msg: state.message,
                      fontSize: 20.sp,
                      backgroundColor: Colors.red,
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                    );
                  } else if (state is PreyTimeCached) {
                    Fluttertoast.showToast(
                      msg: "تم عرض بيانات محفوظة لعدم وجود اتصال بالإنترنت",
                      fontSize: 18.sp,
                      backgroundColor: Colors.orange,
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                    );
                  }
                },
                builder: (context, state) {
                  if (state is PreyTimeLeading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is PreyTimeFailure) {
                    return const SizedBox.shrink();
                  }

                  final dataResponse = (state is PreyTimeSuccess)
                      ? state.preyTimeResponse.data
                      : (state is PreyTimeCached)
                      ? state.preyTimeResponse.data
                      : null;

                  if (dataResponse == null) {
                    return const SizedBox.shrink();
                  }

                  return PrayerTimesSection(
                    dataResponse: dataResponse,
                    getNextPrayerName: getNextPrayerName,
                  );
                },
              ),


              SizedBox(height: 16.h),


              Text(
                'الأذكار',
                style: TextStyle(
                  color: ColorManger.whiteFE,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 16.h),
              AzkarSection(),
            ],
          ),
        ),
      ],
    );
  }
}


class PrayerTimesSection extends StatelessWidget {
  final Data dataResponse;
  final String Function(Map<String, String>) getNextPrayerName;

  const PrayerTimesSection({
    super.key,
    required this.dataResponse,
    required this.getNextPrayerName,
  });

  @override
  Widget build(BuildContext context) {
    final timings = {
      'Fajr': dataResponse.timings?.fajr ?? '',
      'Dhuhr': dataResponse.timings?.dhuhr ?? '',
      'Asr': dataResponse.timings?.asr ?? '',
      'Maghrib': dataResponse.timings?.maghrib ?? '',
      'Isha': dataResponse.timings?.isha ?? '',
    };
    final arabicDays = {
      "Saturday": "السبت",
      "Sunday": "الأحد",
      "Monday": "الاثنين",
      "Tuesday": "الثلاثاء",
      "Wednesday": "الأربعاء",
      "Thursday": "الخميس",
      "Friday": "الجمعة",
    };

    final cards = [
      {'title': 'الفجر', 'time': timings['Fajr']!},
      {'title': 'الضهر', 'time': timings['Dhuhr']!},
      {'title': 'العصر', 'time': timings['Asr']!},
      {'title': 'المغرب', 'time': timings['Maghrib']!},
      {'title': 'العشاء', 'time': timings['Isha']!},
    ];

    return Container(
      decoration: BoxDecoration(
        color: ColorManger.goldE2B,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _dateBox(dataResponse.date?.readable ?? 'لا يوجد'),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'مواقيت الصلاة',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                        color: ColorManger.black20.withValues(alpha: 0.7),
                      ),
                    ),
                    Text(
                      arabicDays[dataResponse.date?.gregorian?.weekday?.en] ??
                          '',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                        color: ColorManger.black20,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _dateBox(dataResponse.date?.hijri?.date ?? 'لا يوجد'),
              ),
            ],
          ),

          SizedBox(height: 8.h),


          SizedBox(
            height: 170.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: cards.length,
              separatorBuilder: (_, __) => SizedBox(width: 8.w),
              itemBuilder: (context, index) {
                return CardPreyTime(
                  title: cards[index]['title']!,
                  timings: cards[index]['time']!,
                );
              },
            ),
          ),

          SizedBox(height: 8.h),


          Padding(
            padding: REdgeInsets.all(16.0),
            child: Text(
              'الصلاه المقبله - ${getNextPrayerName(timings)}',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16.sp,
                color: ColorManger.black20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dateBox(String text) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManger.darkGold,
        borderRadius: BorderRadius.circular(16.r),
      ),
      padding: REdgeInsets.all(16.0),
      child: Text(
        text,
        style: TextStyle(
          color: ColorManger.whiteFE,
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}


class AzkarSection extends StatelessWidget {
  AzkarSection({super.key});

  final List<Map<String, dynamic>> azkar = [
    {
      'route': RouteManger.morningAzkar,
      'image': ImageManger.eveningAzkar,
      'title': 'أذكار الصباح',
    },
    {
      'route': RouteManger.eveningAzkar,
      'image': ImageManger.morningAzkar,
      'title': 'أذكار المساء',
    },
    {
      'route': RouteManger.prayerAzkar,
      'image': ImageManger.prayerAzkar,
      'title': 'أذكار الصلاة',
    },
    {
      'route': RouteManger.sleepAzkar,
      'image': ImageManger.morningAzkar,
      'title': 'أذكار النوم',
    },
    {
      'route': RouteManger.morningAzkarAfterSleep,
      'image': ImageManger.morningAzkarAfterSleep,
      'title': 'أذكار الاستيقاظ من النوم',
    },
    {
      'route': RouteManger.quranicDua,
      'image': ImageManger.quranicDua,
      'title': 'أدعية قرآنية',
    },
    {
      'route': RouteManger.prophetsDua,
      'image': ImageManger.prophetsDua,
      'title': 'أدعية الأنبياء',
    },
    {
      'route': RouteManger.tasbeeh,
      'image': ImageManger.quranicDua,
      'title': 'أذكار التسبيح',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate((azkar.length / 2).ceil(), (rowIndex) {
        final start = rowIndex * 2;
        final end = (rowIndex * 2) + 2;
        final rowItems = azkar.sublist(
          start,
          end > azkar.length ? azkar.length : end,
        );

        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: Row(
            children:
                rowItems
                    .map(
                      (item) => Expanded(
                        child: CardAzkar(
                          onTap:
                              () => Navigator.pushNamed(context, item['route']),
                          image: item['image'],
                          title: item['title'],
                        ),
                      ),
                    )
                    .toList(),
          ),
        );
      }),
    );
  }
}
