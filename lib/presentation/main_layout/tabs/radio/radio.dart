import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';
import 'package:islami/presentation/main_layout/tabs/radio/widgets/radio_tab.dart';
import 'package:islami/presentation/main_layout/tabs/radio/widgets/reciters_tab.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  late int currentSurah;
  late List<Widget> tabsView;

  final List<Tab> _tabs = const [
    Tab(text: 'القراء'),
    Tab(text: 'راديو'),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)?.settings.arguments;
    currentSurah = (args is int) ? args : 1;

    tabsView = [
      RecitersTab(currentSurah: currentSurah),
      const RadioTabBar(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// الخلفية
          Positioned.fill(
            child: Image.asset(
              ImageManger.islamiImage2,
              fit: BoxFit.cover,
            ),
          ),

          /// طبقة شفافة عشان توضح النصوص
          Container(
            color: Colors.black.withValues(alpha: 0.5),
          ),

          /// المحتوى الأساسي
          SafeArea(
            child: Padding(
              padding: REdgeInsets.all(16.0),
              child: Column(
                children: [
                  /// الصورة العلوية
                  Image.asset(
                    ImageManger.upperImage,
                    height: 120.h,
                    fit: BoxFit.contain,
                  ),

                  SizedBox(height: 20.h),

                  /// التاب بار + التاب فيو
                  Expanded(
                    child: DefaultTabController(
                      length: _tabs.length,
                      child: Column(
                        children: [
                          _buildTabBar(),
                          SizedBox(height: 12.h),
                          Expanded(
                            child: TabBarView(children: tabsView),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// مكوّن للتاب بار
  Widget _buildTabBar() {
    return Material(
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: ColorManger.whiteFE.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: TabBar(
          tabs: _tabs,
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          labelStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
          labelColor: ColorManger.black20,
          unselectedLabelColor: ColorManger.whiteFE,
          indicator: BoxDecoration(
            color: ColorManger.goldE2B,
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),
    );
  }
}
