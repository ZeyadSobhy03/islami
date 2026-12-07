import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';

class CardRadio extends StatelessWidget {
  const CardRadio({
    super.key,
    required this.name,
    this.play,
    this.mute,
    required this.isOff,
    required this.isNotSilent,
  });

  final String name;
  final VoidCallback? play;
  final VoidCallback? mute;
  final bool isOff;
  final bool isNotSilent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(10.0),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20.r),
        elevation: 4,
        child: Container(
          padding: REdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: ColorManger.goldE2B,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ColorManger.black20,
                  fontWeight: FontWeight.w800,
                  fontSize: 20.sp,
                ),
              ),

              SizedBox(height: 16.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildIconButton(
                    icon: isOff ? Icons.play_arrow : Icons.stop,
                    onTap: play,
                  ),
                  SizedBox(width: 16.w),
                  _buildIconButton(
                    icon: isNotSilent ? Icons.volume_down_alt : Icons.volume_mute,
                    onTap: mute,
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.asset(
                  ImageManger.mosque,
                  height: 100.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildIconButton({required IconData icon, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50.r),
      splashColor: ColorManger.whiteFE.withValues(alpha: 0.3),
      child: Container(
        padding: REdgeInsets.all(10),
        decoration: BoxDecoration(
          color: ColorManger.whiteFE.withValues(alpha: 0.9),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: ColorManger.black20,
          size: 28.sp,
        ),
      ),
    );
  }
}
