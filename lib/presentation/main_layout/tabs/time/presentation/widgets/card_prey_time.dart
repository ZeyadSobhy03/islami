import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/extention/date_ex.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';

class CardPreyTime extends StatelessWidget {
  const CardPreyTime({
    super.key,
    this.timings,
    this.title,

  });

  final String? timings;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(12.0),
      child: Container(
        constraints: BoxConstraints(
          minWidth: 100.w,
          maxWidth: 140.w,
          minHeight: 120.h,
          maxHeight: 160.h,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          gradient: LinearGradient(
            colors: [
              ColorManger.black20.withValues(alpha: 0.7),
              ColorManger.goldE2B,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: REdgeInsets.symmetric(vertical: 12.h, horizontal: 10.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [


              Text(
                title ?? 'no title',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: ColorManger.whiteFE,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 8.h),

              // الوقت (أكبر عنصر في الكارت)
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  timings?.to12HourTimeOnly ?? '00:00',
                  style: TextStyle(
                    color: ColorManger.whiteFE,
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),

              SizedBox(height: 4.h),

              // AM / PM أو ص/م
              Text(
                timings?.amPmOnly ?? '--',
                style: TextStyle(
                  color: ColorManger.whiteFE.withValues(alpha: 0.85),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
