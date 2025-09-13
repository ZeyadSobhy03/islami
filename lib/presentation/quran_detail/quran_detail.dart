import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:islami/core/Dm/surh_detail_arguments.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';
import 'package:islami/presentation/main_layout/tabs/quran/cubit/most_recent_cubit.dart';

import '../../core/constant/constant.dart';
import '../main_layout/home.dart';

class QuranDetail extends StatefulWidget {
  const QuranDetail({super.key});

  @override
  State<QuranDetail> createState() => _QuranDetailState();
}

class _QuranDetailState extends State<QuranDetail> {
  late SuraDM arguments;
  String surahContent = 'جارٍ التحميل...';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args =
    ModalRoute.of(context)!.settings.arguments as QuranDetailArguments;
    arguments = args.suraDM;
    readSuraDetail(int.parse(arguments.suraIndex));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.black20,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: ColorManger.black20,
        centerTitle: true,
        title: Text(
          arguments.suraNameEn,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 22.sp,
            color: ColorManger.goldE2B,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            BlocProvider.of<MostRecentCubit>(context)
                .addSurahInMostRecent(arguments);
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: ColorManger.goldE2B),
        ),
        actions: [
          IconButton(
            onPressed: () {
              int suraIndex = int.parse(arguments.suraIndex);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => Home(initialIndex: 3),
                  settings: RouteSettings(arguments: suraIndex),
                ),
              );
            },
            icon: Icon(Icons.headphones, color: ColorManger.goldE2B, size: 28.sp),
            tooltip: "استماع للسورة",
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [ColorManger.black20, Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: REdgeInsets.all(16),
          child: Column(
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(ImageManger.imgLeft, height: 80.h),
                  Column(
                    children: [
                      Text(
                        arguments.suraNameAr,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 26.sp,
                          color: ColorManger.goldE2B,
                        ),
                      ),

                    ],
                  ),
                  Image.asset(ImageManger.imgRight, height: 80.h),
                ],
              ),
              SizedBox(height: 20.h),


              if (arguments.suraIndex != "9")
                Text(
                  "﷽",
                  style: GoogleFonts.amiri(
                    fontSize: 30.sp,
                    fontWeight: FontWeight.bold,
                    color: ColorManger.goldE2B,
                  ),
                  textAlign: TextAlign.center,
                ),

              SizedBox(height: 20.h),

              Container(
                padding: REdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: ColorManger.goldE2B, width: 1.5),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: SelectableText(
                  surahContent,
                  style: GoogleFonts.amiri(
                    color: ColorManger.goldE2B,
                    fontSize: 22.sp,
                    height: 2.2,
                  ),
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void readSuraDetail(int suraIndex) async {
    String fileContent =
    await rootBundle.loadString('assets/files/suras/$suraIndex.txt');
    var suraLines = fileContent.trim().split('\n');
    List<String> surahLinesFinal = [];

    for (int i = 0; i < suraLines.length; i++) {
      if (suraLines[i].trim().isEmpty) continue;

      surahLinesFinal.add(
          '${suraLines[i].trim()}  ﴿${i + 1}﴾');
    }
    setState(() {
      surahContent = surahLinesFinal.join('\n\n');
    });
  }
}
