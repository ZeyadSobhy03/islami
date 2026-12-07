import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:islami/core/Dm/surh_detail_arguments.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';
import 'package:islami/presentation/main_layout/tabs/quran/cubit/most_recent_cubit.dart';

import '../../core/constant/constant.dart';
import '../main_layout/home.dart';

enum _LoadState { loading, loaded, error }

class QuranDetail extends StatefulWidget {
  const QuranDetail({super.key});

  @override
  State<QuranDetail> createState() => _QuranDetailState();
}

class _QuranDetailState extends State<QuranDetail>
    with SingleTickerProviderStateMixin {
  late SuraDM arguments;
  List<String> ayahs = [];
  _LoadState _state = _LoadState.loading;

  double _fontSize = 22;
  bool _argsLoaded = false;

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_argsLoaded) {
      final args =
      ModalRoute.of(context)!.settings.arguments as QuranDetailArguments;
      arguments = args.suraDM;
      _argsLoaded = true;
      _readSuraDetail(int.parse(arguments.suraIndex));
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _readSuraDetail(int suraIndex) async {
    setState(() => _state = _LoadState.loading);
    try {
      final fileContent =
      await rootBundle.loadString('assets/files/suras/$suraIndex.txt');
      final lines = fileContent
          .trim()
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .toList();

      setState(() {
        ayahs = lines;
        _state = _LoadState.loaded;
      });
      _fadeController.forward(from: 0);
    } catch (_) {
      setState(() => _state = _LoadState.error);
    }
  }

  void _changeFontSize(double delta) {
    setState(() {
      _fontSize = (_fontSize + delta).clamp(16, 32);
    });
  }

  void _copySurah() {
    final fullText = ayahs.join('\n');
    Clipboard.setData(ClipboardData(text: fullText));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ColorManger.black20,
        content: Text(
          'تم نسخ السورة',
          style: TextStyle(color: ColorManger.goldE2B),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.black20,
      appBar: _buildAppBar(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [ColorManger.black20, Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(child: _buildBody()),
              if (_state == _LoadState.loaded) _buildBottomControls(),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: ColorManger.black20,
      centerTitle: true,
      title: Text(
        arguments.suraNameEn,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 22.sp,
          color: ColorManger.goldE2B,
        ),
      ),
      leading: IconButton(
        onPressed: () {
          BlocProvider.of<MostRecentCubit>(context)
              .addSurahInMostRecent(arguments);
          Navigator.pop(context);
        },
        icon: Icon(Icons.arrow_back_ios, color: ColorManger.goldE2B),
      ),
      actions: [
        IconButton(
          onPressed: _state == _LoadState.loaded ? _copySurah : null,
          icon: Icon(
            Icons.copy_rounded,
            color: _state == _LoadState.loaded
                ? ColorManger.goldE2B
                : ColorManger.goldE2B.withValues(alpha: 0.3),
            size: 24.sp,
          ),
          tooltip: "نسخ السورة",
        ),
        IconButton(
          onPressed: () {
            int suraIndex = int.parse(arguments.suraIndex);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => Home(initialIndex: 3),
                settings: RouteSettings(arguments: suraIndex),
              ),
            );
          },
          icon: Icon(Icons.headphones_rounded,
              color: ColorManger.goldE2B, size: 26.sp),
          tooltip: "استماع للسورة",
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(ImageManger.imgLeft, height: 70.h),
              Column(
                children: [
                  Text(
                    arguments.suraNameAr,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 26.sp,
                      color: ColorManger.goldE2B,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  if (_state == _LoadState.loaded)
                    Text(
                      '${ayahs.length} آية',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: ColorManger.goldE2B.withValues(alpha: 0.6),
                      ),
                    ),
                ],
              ),
              Image.asset(ImageManger.imgRight, height: 70.h),
            ],
          ),
          SizedBox(height: 16.h),
          if (arguments.suraIndex != "9" && _state == _LoadState.loaded)
            Text(
              "﷽",
              style: GoogleFonts.amiri(
                fontSize: 30.sp,
                fontWeight: FontWeight.bold,
                color: ColorManger.goldE2B,
              ),
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_state) {
      case _LoadState.loading:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: ColorManger.goldE2B),
              SizedBox(height: 16.h),
              Text(
                'جارٍ تحميل السورة...',
                style: TextStyle(
                  color: ColorManger.goldE2B.withValues(alpha: 0.7),
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        );

      case _LoadState.error:
        return Center(
          child: Padding(
            padding: REdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline_rounded,
                    color: ColorManger.goldE2B, size: 48.sp),
                SizedBox(height: 12.h),
                Text(
                  'تعذر تحميل محتوى السورة',
                  style: TextStyle(
                    color: ColorManger.goldE2B,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16.h),
                ElevatedButton.icon(
                  onPressed: () =>
                      _readSuraDetail(int.parse(arguments.suraIndex)),
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('إعادة المحاولة'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManger.goldE2B,
                    foregroundColor: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        );

      case _LoadState.loaded:
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SingleChildScrollView(
            padding: REdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Container(
              padding: REdgeInsets.all(18),
              decoration: BoxDecoration(
                border: Border.all(
                    color: ColorManger.goldE2B.withValues(alpha: 0.5), width: 1.2),
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.white.withValues(alpha: 0.02),
              ),
              child: Wrap(
                alignment: WrapAlignment.center,
                textDirection: TextDirection.rtl,
                children: List.generate(ayahs.length, (i) {
                  return Padding(
                    padding: REdgeInsets.symmetric(horizontal: 2),
                    child: RichText(
                      textDirection: TextDirection.rtl,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${ayahs[i]}  ',
                            style: GoogleFonts.amiri(
                              color: ColorManger.goldE2B,
                              fontSize: _fontSize.sp,
                              height: 2.2,
                            ),
                          ),
                          TextSpan(
                            text: '﴿${i + 1}﴾  ',
                            style: GoogleFonts.amiri(
                              color: ColorManger.goldE2B.withValues(alpha: 0.6),
                              fontSize: (_fontSize - 4).sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        );
    }
  }

  Widget _buildBottomControls() {
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: ColorManger.black20,
        border: Border(
          top: BorderSide(color: ColorManger.goldE2B.withValues(alpha: 0.2)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () => _changeFontSize(-2),
            icon: Icon(Icons.text_decrease_rounded,
                color: ColorManger.goldE2B),
          ),
          SizedBox(width: 8.w),
          Text(
            'حجم الخط',
            style: TextStyle(
              color: ColorManger.goldE2B.withValues(alpha: 0.7),
              fontSize: 13.sp,
            ),
          ),
          SizedBox(width: 8.w),
          IconButton(
            onPressed: () => _changeFontSize(2),
            icon: Icon(Icons.text_increase_rounded,
                color: ColorManger.goldE2B),
          ),
        ],
      ),
    );
  }
}