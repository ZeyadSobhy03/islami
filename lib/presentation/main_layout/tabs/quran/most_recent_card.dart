import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';

class MostRecentCard extends StatelessWidget {
  const MostRecentCard({super.key,  required this.nameEn,required this.nameAr,required this.verses, this.onTap});
  final String nameEn;
  final String nameAr;
  final String verses;
  final void Function()? onTap;


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap ,
      child: Padding(
        padding:  REdgeInsets.all(8.0),
        child: Container(
          width: 283.w,
          decoration: BoxDecoration(
            color: ColorManger.goldE2B,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Padding(
            padding: REdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        nameEn.trim(),
                        style: TextStyle(
                          color: ColorManger.black20,
                          fontFamily: 'JannaLT',
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        nameAr,
                        style: TextStyle(
                          color: ColorManger.black20,
                          fontFamily: 'JannaLT',
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        ' $verses عدد الايات  ',
                        style: TextStyle(
                          color: ColorManger.black20,
                          fontFamily: 'JannaLT',
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(child: Image.asset(ImageManger.quranSura))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
