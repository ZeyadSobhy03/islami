import 'dart:developer';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/Dm/hadis_dm.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';
import 'package:islami/core/routes/route_manger.dart';
import '../../../../core/resources/assets_manger/image_manger.dart';

class HadisCard extends StatelessWidget {
  const HadisCard({super.key, required this.index});

  final int index;

  Future<HadisDm> loadHadis() async {
    String fileContent = await rootBundle.loadString(
      'assets/files/hadeeth/h$index.txt',
    );
    var hadisLine = fileContent.trim().split('\n');
    String hadisTitle = hadisLine.first;
    hadisLine.removeAt(0);
    String hadisContent = hadisLine.join('\n\n');
    return HadisDm(title: hadisTitle, content: hadisContent);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<HadisDm>(
      future: loadHadis(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final hadisDm = snapshot.data!;
        log("Loaded Hadith ${hadisDm.title}");

        return InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () => Navigator.pushNamed(
            context,
            RouteManger.hadisDetail,
            arguments: hadisDm,
          ),
          child: Container(
            margin: REdgeInsets.symmetric(horizontal: 8, vertical: 12),
            padding: REdgeInsets.all(12),
            decoration: BoxDecoration(
              color: ColorManger.goldE2B,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              children: [

                Row(
                  children: [
                    Flexible(
                      child: Image.asset(
                        ImageManger.imgLeft,
                        height: 60.h,
                        color: ColorManger.black20,
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        hadisDm.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18.sp,
                          color: ColorManger.black20,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Flexible(
                      child: Image.asset(
                        ImageManger.imgRight,
                        height: 60.h,
                        color: ColorManger.black20,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),

                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      hadisDm.content,
                      style: TextStyle(
                        color: ColorManger.black20,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                SizedBox(height: 10.h),

                Image.asset(
                  ImageManger.mosque,
                  height: 60.h,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
