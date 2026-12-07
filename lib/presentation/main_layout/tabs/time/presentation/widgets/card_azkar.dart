import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';

class CardAzkar extends StatelessWidget {
  const CardAzkar({super.key, required this.image, required this.title, this.onTap});
  final String image;
  final String title;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding:  REdgeInsets.all(8.0),
        child: Container(
          width: 259.w,
          height: 250.h,
          decoration: BoxDecoration(
            color: ColorManger.black20,
            borderRadius: BorderRadius.circular(16.r),

          ),
          child: Column(
            children: [
              Image.asset(image,height: 185.h,width: 185.w,),
              Text(title,style: TextStyle(
                color: ColorManger.whiteFE,
                fontWeight: FontWeight.w700,
                 fontSize: 20.sp
              ),
              maxLines: 2,
                
              )

            ],
          ),
        ),
      ),
    );
  }
}
