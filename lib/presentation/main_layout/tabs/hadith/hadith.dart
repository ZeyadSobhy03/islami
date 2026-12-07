import 'package:carousel_slider/carousel_slider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'hadis_card.dart';

class Hadith extends StatelessWidget {
  const Hadith({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Positioned.fill(
          child: Image.asset(
            ImageManger.islamiImage5,
            fit: BoxFit.cover,
          ),
        ),

        Positioned.fill(
          child: Container(color: Colors.black.withValues(alpha: 0.3)),
        ),

        SafeArea(
          child: Padding(
            padding: REdgeInsets.all(8.0),
            child: Column(
              children: [
                Image.asset(ImageManger.upperImage),
                SizedBox(height: 16.h),
                Expanded(
                  child: CarouselSlider.builder(
                    itemCount: 50,
                    itemBuilder: (context, index, realIndex) {
                      return HadisCard(index: index + 1);
                    },
                    options: CarouselOptions(
                      enlargeCenterPage: true,
                      height: double.infinity,
                      viewportFraction: 0.85,
                      autoPlay: true,
                      autoPlayInterval: const Duration(seconds: 4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
