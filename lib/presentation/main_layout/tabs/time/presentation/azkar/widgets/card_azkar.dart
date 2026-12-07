import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';

class CardAzkar extends StatelessWidget {
  const CardAzkar({
    this.reference = '',
    super.key,
    required this.content,
    required this.des,
    required this.count,
    this.onPress,
  });

  final String content;
  final String des;
  final int count;
  final void Function()? onPress;
  final String reference;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(16.0),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        color: ColorManger.goldE2B,
        elevation: 4,
        child: Padding(
          padding: REdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// النص الرئيسي (الذكر)
              Text(
                content,
                style: TextStyle(
                  color: ColorManger.black20,
                  fontWeight: FontWeight.w700,
                  fontSize: 20.sp,
                ),
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 12.h),

              /// الوصف
              Text(
                des,
                style: TextStyle(
                  color: ColorManger.black20,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
              ),

              /// المرجع (لو موجود)
              if (reference.isNotEmpty) ...[
                SizedBox(height: 6.h),
                Text(
                  reference,
                  style: TextStyle(
                    color: ColorManger.black20.withOpacity(0.7),
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    fontStyle: FontStyle.italic,
                  ),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                ),
              ],

              SizedBox(height: 20.h),

              /// زرار العداد
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManger.black20.withOpacity(0.7),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
                onPressed: onPress,
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: ColorManger.goldE2B,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
