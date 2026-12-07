import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/Dm/azkar_dm/morning_azkar_after_sleep.dart';
import '../../../../../../../core/resources/color_manger/color_manger.dart';
import '../widgets/card_azkar.dart';

class MorningAzkarAfterSleep extends StatefulWidget {
  const MorningAzkarAfterSleep({super.key});

  @override
  State<MorningAzkarAfterSleep> createState() => _MorningAzkarAfterSleepState();
}

class _MorningAzkarAfterSleepState extends State<MorningAzkarAfterSleep> {
  @override
  Widget build(BuildContext context) {
    List<MorningAzkarAfterSleepDm> morningAzkarAfterSleep = MorningAzkarAfterSleepData.morningAzkarListAfterSleep;

    return Scaffold(
      backgroundColor: ColorManger.black20,
      appBar: AppBar(
        backgroundColor: ColorManger.black20,
        title: Text(
          'أذكار الاستيقاظ من النوم',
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
        itemCount: morningAzkarAfterSleep.length,
        itemBuilder:
            (context, index) => CardAzkar(
          onPress: () {
            setState(() {
              if (morningAzkarAfterSleep[index].count > 1) {
                morningAzkarAfterSleep[index].count--;
              } else {
                morningAzkarAfterSleep.removeAt(index);
              }
            });
          },

          count: morningAzkarAfterSleep[index].count,
          content: morningAzkarAfterSleep[index].content,
          des: morningAzkarAfterSleep[index].description,
        ),
      ),
    );
  }
}
