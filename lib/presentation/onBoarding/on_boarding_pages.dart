import 'package:material_ui/material_ui.dart';
import 'package:islami/core/routes/route_manger.dart';
import 'package:islami/presentation/onBoarding/local/local.dart';
import 'package:islami/presentation/onBoarding/on_boarding_model.dart';

import '../../core/resources/assets_manger/image_manger.dart';
import 'on_boarding_page.dart';

class OnBoardingPages extends StatelessWidget {
  const OnBoardingPages({super.key});

  @override
  Widget build(BuildContext context) {
    return OnBoardingPage(
      pages: [
        OnBoardingModel(
          title: '',
          bodyImage: ImageManger.secondImageOnBoarding,
          desc: 'مرحبًا بك في تطبيق إسلامي',
        ),
        OnBoardingModel(
          title: 'مرحبًا بك في إسلامي',
          bodyImage: ImageManger.kabba,
          desc: 'نحن سعداء جدًا بانضمامك إلى مجتمعنا',
        ),
        OnBoardingModel(
          title: 'قراءة القرآن',
          bodyImage: ImageManger.reading,
          desc: 'اقرأ وربك الأكرم',
        ),
        OnBoardingModel(
          title: 'التسبيح',
          bodyImage: ImageManger.bearish,
          desc: 'سبِّح اسم ربك الأعلى',
        ),
        OnBoardingModel(
          title: 'إذاعة القرآن الكريم',
          bodyImage: ImageManger.radio,
          desc: 'يمكنك الاستماع إلى إذاعة القرآن الكريم مجانًا وبكل سهولة عبر التطبيق',
        ),
      ],
      onDone: ()async {
        await LocalStorage.saveOnBoardingState();
        if (!context.mounted) return;
        Navigator.pushReplacementNamed(context, RouteManger.home);
      },
    );
  }
}
