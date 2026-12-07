import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/Dm/azkar_dm/sleep_azkar.dart';

import '../../../../../../../core/resources/color_manger/color_manger.dart';
import '../widgets/card_azkar.dart';

class SleepAzkar extends StatefulWidget {
  const SleepAzkar({super.key});

  @override
  State<SleepAzkar> createState() => _SleepAzkarState();
}

class _SleepAzkarState extends State<SleepAzkar> {
  @override
  Widget build(BuildContext context) {
    List<SleepAzkarDm>sleepAzkar=SleepAzkarData.sleepAzkarList;

    return Scaffold(
      backgroundColor: ColorManger.black20,
      appBar: AppBar(
        backgroundColor: ColorManger.black20,
        title: Text(
          'أذكار النوم',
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
        itemCount: sleepAzkar.length,
        itemBuilder:
            (context, index) => CardAzkar(
          onPress: () {
            setState(() {
              if (sleepAzkar[index].count > 1) {
                sleepAzkar[index].count--;
              } else {
                sleepAzkar.removeAt(index);
              }
            });
          },

          count: sleepAzkar[index].count,
          content: sleepAzkar[index].content,
          des: sleepAzkar[index].description,
        ),
      ),
    );
  }
}
