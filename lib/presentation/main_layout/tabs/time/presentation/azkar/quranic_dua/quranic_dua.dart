import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/Dm/azkar_dm/quranic_dua.dart';

import '../../../../../../../core/resources/color_manger/color_manger.dart';
import '../widgets/card_azkar.dart';

class QuranicDua extends StatefulWidget {
  const QuranicDua({super.key});

  @override
  State<QuranicDua> createState() => _QuranicDuaState();
}

class _QuranicDuaState extends State<QuranicDua> {
  @override
  Widget build(BuildContext context) {
    List<QuranicDuaDm> duas = QuranicDuaData.duas;

    return Scaffold(
      backgroundColor: ColorManger.black20,
      appBar: AppBar(
        backgroundColor: ColorManger.black20,
        title: Text(
          'Quranic Dua',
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
        itemCount: duas.length,
        itemBuilder:
            (context, index) => CardAzkar(
              onPress: () {
                setState(() {
                  if (duas[index].count > 1) {
                    duas[index].count--;
                  } else {
                    duas.removeAt(index);
                  }
                });
              },

              count: duas[index].count,
              content: duas[index].content,
              des: duas[index].reference,
            ),
      ),
    );
  }
}
