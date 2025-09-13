import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';
import 'package:islami/presentation/onBoarding/on_boarding_model.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key, required this.pages, required this.onDone});
  final List<OnBoardingModel> pages;
  final VoidCallback onDone;

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  late PageController pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void next() {
    if (_currentPage < widget.pages.length - 1) {
      pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      widget.onDone();
    }
  }

  void back() {
    if (_currentPage > 0) {
      pageController.animateToPage(
        _currentPage - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.black20,
      body: PageView.builder(
        controller: pageController,
        itemCount: widget.pages.length,
        onPageChanged: (newIndex) {
          setState(() {
            _currentPage = newIndex;
          });
        },
        itemBuilder: (context, index) => SafeArea(
          child: Padding(
            padding: REdgeInsets.all(16.0),
            child: Column(
              children: [
                Image.asset(ImageManger.upperImage, height: 190.h, width: 290.w),
                Image.asset(
                  widget.pages[index].bodyImage,
                  width: 371.w,
                  height: 356.h,
                ),
                SizedBox(height: 16.h),
                Text(
                  widget.pages[index].title,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorManger.goldE2B,
                  ),
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                ),
                SizedBox(height: 16.h),
                Text(
                  widget.pages[index].desc,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: ColorManger.goldE2B,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // زر السابق
                    _currentPage == 0
                        ? SizedBox(width: 30.w)
                        : TextButton(
                      onPressed: back,
                      child: Text(
                        'السابق',
                        style: TextStyle(
                          fontFamily: 'JannaLT',
                          color: ColorManger.goldE2B,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),

                    // المؤشرات (Dots)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        widget.pages.length,
                            (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          height: 7.h,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: _currentPage == index ? 30.w : 7.w,
                          decoration: BoxDecoration(
                            color: _currentPage == index
                                ? ColorManger.goldE2B
                                : ColorManger.grey,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),

                    // زر التالي / إنهاء
                    TextButton(
                      onPressed: next,
                      child: Text(
                        _currentPage == widget.pages.length - 1
                            ? 'إنهاء'
                            : 'التالي',
                        style: TextStyle(
                          fontFamily: 'JannaLT',
                          color: ColorManger.goldE2B,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
