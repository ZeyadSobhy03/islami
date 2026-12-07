import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/Dm/azkar_dm/evening_azkar.dart';

import '../../../../../../../core/resources/color_manger/color_manger.dart';
import '../widgets/card_azkar.dart';

class EveningAzkar extends StatefulWidget {
  const EveningAzkar({super.key});

  @override
  State<EveningAzkar> createState() => _EveningAzkarState();
}

class _EveningAzkarState extends State<EveningAzkar> {
  @override
  Widget build(BuildContext context) {
    List<AzkarEvening> azkar = EveningAzkarData.azkarEveningData;

    return Scaffold(
      backgroundColor: ColorManger.black20,
      appBar: AppBar(
        backgroundColor: ColorManger.black20,
        title: Text(
          'أذكار المساء',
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
