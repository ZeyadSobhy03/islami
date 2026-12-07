import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';

import '../../../../../../../core/Dm/azkar_dm/morning_azkar.dart';
import '../widgets/card_azkar.dart';

class MorningAzkar extends StatefulWidget {
  const MorningAzkar({super.key});

  @override
  State<MorningAzkar> createState() => _MorningAzkarState();
}

class _MorningAzkarState extends State<MorningAzkar> {
  @override
  Widget build(BuildContext context) {
    List<AzkarMorning> azkar = AzkarMorningData.azkarMorningData;

    return Scaffold(
      backgroundColor: ColorManger.black20,
      appBar: AppBar(
        backgroundColor: ColorManger.black20,
        title: Text(
          'أذكار الصباح',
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
        itemCount: azkar.length,
        itemBuilder:
            (context, index) => CardAzkar(
              onPress: () {
                setState(() {
                  if (azkar[index].count > 1) {
                    azkar[index].count--;
                  } else {
                    azkar.removeAt(index);
                  }
                });
              },

              count: azkar[index].count,
              content: azkar[index].content,
              des: azkar[index].description,
            ),
      ),
    );
  }
}
