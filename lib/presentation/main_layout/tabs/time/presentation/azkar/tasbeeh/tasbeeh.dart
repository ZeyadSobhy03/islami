import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/Dm/azkar_dm/tasbeeh.dart';

import '../../../../../../../core/resources/color_manger/color_manger.dart';
import '../widgets/card_azkar.dart';

class Tasbeeh extends StatefulWidget {
  const Tasbeeh({super.key});

  @override
  State<Tasbeeh> createState() => _TasbeehState();
}

class _TasbeehState extends State<Tasbeeh> {
  @override
  Widget build(BuildContext context) {
    List<TasbeehDm>tasbeeh=TasbeehData.tasbeehList;

    return Scaffold(
      backgroundColor: ColorManger.black20,
      appBar: AppBar(
        backgroundColor: ColorManger.black20,
        title: Text(
          'أذكار التسبيح',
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
        itemCount: tasbeeh.length,
        itemBuilder:
            (context, index) => CardAzkar(
          onPress: () {
            setState(() {
              if (tasbeeh[index].count > 1) {
                tasbeeh[index].count--;
              } else {
                tasbeeh.removeAt(index);
              }
            });
          },

          count: tasbeeh[index].count,
          content: tasbeeh[index].content,
          des: tasbeeh[index].description,
        ),
      ),
    );
  }
}
