import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';
class Sebha extends StatefulWidget {
  const Sebha({super.key});

  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> {
  int counter = 0;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(AssetImage(ImageManger.islamiImage3), context);
    precacheImage(AssetImage(ImageManger.upperImage), context);
    precacheImage(AssetImage(ImageManger.bead), context);
  }



  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(ImageManger.islamiImage3),
              fit: BoxFit.fill,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            boxShadow: [BoxShadow(color: ColorManger.black20.withValues(alpha: 0.7))],
          ),
        ),
        Padding(
          padding: REdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(ImageManger.upperImage),
              Text(
                'سَبِّحِ اسْمَ رَبِّكَ الأعلى ',
                style: TextStyle(
                  color: ColorManger.whiteFE,
                  fontWeight: FontWeight.w700,
                  fontSize: 36.sp,
                ),
              ),
              SizedBox(height: 120.h),
              Stack(
                alignment: Alignment.center,
                children: [
                  for (int i = 0; i < counter; i++)
                    Transform.translate(
                      offset: Offset(
                        120 * cos(2 * pi * i / 32),
                        120 * sin(2 * pi * i / 32),
                      ),
                      child: Image.asset(ImageManger.bead),
                    ),


                  Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Center(
                        child: InkWell(
                          onTap: () {
                            if (counter < 32) {
                              counter++;
                            } else {
                              counter = 0;
                            }
                            setState(() {});
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'سبحان الله',
                                style: TextStyle(
                                  fontSize: 36.sp,
                                  fontWeight: FontWeight.w700,
                                  color: ColorManger.whiteFE,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                '$counter',
                                style: TextStyle(
                                  color: ColorManger.whiteFE,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 36.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
