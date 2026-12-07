import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/Dm/azkar_dm/prayer_azkar.dart';
import '../../../../../../../core/resources/color_manger/color_manger.dart';
import '../widgets/card_azkar.dart';

class PrayerAzkar extends StatefulWidget {
  const PrayerAzkar({super.key});

  @override
  State<PrayerAzkar> createState() => _PrayerAzkarState();
}

class _PrayerAzkarState extends State<PrayerAzkar> {
  @override
  Widget build(BuildContext context) {
    List<PrayerAzkarDm>prayerAzkar=PostPrayerAzkarData.postPrayerAzkarList;

    return Scaffold(
      backgroundColor: ColorManger.black20,
      appBar: AppBar(
        backgroundColor: ColorManger.black20,
        title: Text(
          'أذكار بعد الصلاة',
          style: TextStyle(
            color: ColorManger.goldE2B,
            fontSize: 26.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
          color: ColorManger.goldE2B,
        ),
      ),
      body: ListView.builder(
        itemCount: prayerAzkar.length,
        itemBuilder:
            (context, index) => CardAzkar(
          onPress: () {
            setState(() {
              if (prayerAzkar[index].count > 1) {
                prayerAzkar[index].count--;
              } else {
                prayerAzkar.removeAt(index);
              }
            });
          },

          count: prayerAzkar[index].count,
          content: prayerAzkar[index].content,
          des: prayerAzkar[index].description,
        ),
      ),
    );
  }
}
