import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../color_manger/color_manger.dart';

class CustomTextFormedField extends StatelessWidget {
  const CustomTextFormedField({
    super.key,
    required this.text,
    this.onChanged,
    this.controller,
  });

  final String text;
  final void Function(String)? onChanged;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,

      onChanged: onChanged,
      style: TextStyle(color: ColorManger.goldE2B),
      decoration: InputDecoration(
        hintText: text,
        hintStyle: TextStyle(color: ColorManger.goldE2B, fontSize: 20.sp),

        fillColor: ColorManger.goldE2B,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: ColorManger.goldE2B, width: 1.w),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: ColorManger.goldE2B, width: 1.w),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: ColorManger.goldE2B, width: 1.w),
        ),
      ),
    );
  }
}
