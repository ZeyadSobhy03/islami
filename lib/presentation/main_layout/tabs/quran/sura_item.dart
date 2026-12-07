import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';

class  SuraItem extends StatelessWidget {
  const  SuraItem({super.key,  required this.indexSura,required this.nameEn,required this.nameAr,required this.verses, this.onTap});
  final String indexSura;
  final String nameEn;
  final String nameAr;
  final String verses;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  REdgeInsets.all(16.0),
      child: InkWell(
        onTap:onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
          ),
          child: Row(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(ImageManger.surNumber,height: 70.h,width: 70.w,),
                  Text(indexSura,style: TextStyle(
                    color: ColorManger.whiteFE,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500
                  ),)
                ],
              ),
              Padding(
                padding:  REdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text(nameEn,style: TextStyle(
                      color: ColorManger.whiteFE,
                       fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                    ),),
                    Text('$verses عدد الايات  ',style: TextStyle(
                      color: ColorManger.whiteFE,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),)
                  ],
                ),
              ),
              Spacer(),
              Text(nameAr,style: TextStyle(
                color: ColorManger.whiteFE,
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
              ),),
            ],
          ),
        ),
      ),
    );
  }
}
