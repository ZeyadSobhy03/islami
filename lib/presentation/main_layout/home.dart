import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami/core/resources/assets_manger/icons_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';
import 'package:islami/presentation/main_layout/tabs/hadith/hadith.dart';
import 'package:islami/presentation/main_layout/tabs/quran/quran.dart';
import 'package:islami/presentation/main_layout/tabs/radio/radio.dart';
import 'package:islami/presentation/main_layout/tabs/sebha/sebha.dart';
import 'package:islami/presentation/main_layout/tabs/time/presentation/time.dart';

class Home extends StatefulWidget {
  const Home({super.key, this.initialIndex = 0});
  final int initialIndex;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Widget> tabs = [Quran(), Hadith(), Sebha(), RadioTab(), Time()];
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
  }

  Future<void> _handleBackPressed() async {
    if (currentIndex != 0) {

      setState(() {
        currentIndex = 0;
      });
    } else {

      bool? exitApp = await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: ColorManger.black20,
          title: Text(
            "تأكيد الخروج",
            style: TextStyle(
              fontFamily: 'JannaLT',
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: ColorManger.goldE2B,
            ),
          ),
          content: Text(
            "هل تريد الخروج من التطبيق؟",
            style: TextStyle(
              fontFamily: 'JannaLT',
              fontSize: 16.sp,
              color: ColorManger.whiteFE,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text("لا", style: TextStyle(color: ColorManger.whiteFE)),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text("نعم", style: TextStyle(color: ColorManger.whiteFE)),
            ),
          ],
        ),
      );

      if (exitApp == true) {
        SystemNavigator.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _handleBackPressed();
        }
      },

      child: Scaffold(
        backgroundColor: ColorManger.black20,
        body: tabs[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: ColorManger.black20,
          unselectedItemColor: ColorManger.whiteFE,
          selectedFontSize: 12.sp,
          currentIndex: currentIndex,
          selectedLabelStyle: TextStyle(
            fontFamily: 'JannaLT',
            fontSize: 12,
            color: ColorManger.black20,
          ),
          unselectedLabelStyle: TextStyle(
            fontFamily: 'JannaLT',
            fontSize: 12,
            color: ColorManger.whiteFE,
          ),
          backgroundColor: ColorManger.goldE2B,
          type: BottomNavigationBarType.fixed,
          onTap: (newIndex) {
            setState(() {
              currentIndex = newIndex;
            });
          },
          items: [
            BottomNavigationBarItem(
              label: 'القران',
              icon: currentIndex == 0
                  ? SvgPicture.asset(IconsManger.selectedQuran)
                  : SvgPicture.asset(IconsManger.unSelectedQuran),
            ),
            BottomNavigationBarItem(
              label: 'الحاديث',
              icon: currentIndex == 1
                  ? SvgPicture.asset(IconsManger.selectedHadis)
                  : SvgPicture.asset(IconsManger.unSelectedHadis),
            ),
            BottomNavigationBarItem(
              label: 'التسبيح',
              icon: currentIndex == 2
                  ? SvgPicture.asset(IconsManger.selectedSebha)
                  : SvgPicture.asset(IconsManger.unSelectedSebha),
            ),
            BottomNavigationBarItem(
              label: 'الراديو',
              icon: currentIndex == 3
                  ? SvgPicture.asset(IconsManger.selectedRadio)
                  : SvgPicture.asset(IconsManger.unSelectedRadio),
            ),
            BottomNavigationBarItem(
              label: 'التوقيت',
              icon: currentIndex == 4
                  ? SvgPicture.asset(IconsManger.selectedTime)
                  : SvgPicture.asset(IconsManger.unSelectedTime),
            ),
          ],
        ),
      ),
    );
  }
}
