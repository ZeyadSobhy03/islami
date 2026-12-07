import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/Dm/hadis_dm.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';
import 'package:share_plus/share_plus.dart';

class HadisDetail extends StatefulWidget {
  const HadisDetail({super.key});

  @override
  State<HadisDetail> createState() => _HadisDetailState();
}

class _HadisDetailState extends State<HadisDetail> {
  late HadisDm hadisDm;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    hadisDm = ModalRoute.of(context)?.settings.arguments as HadisDm;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.black20,
      appBar: AppBar(
        backgroundColor: ColorManger.black20,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios),
          color: ColorManger.goldE2B,
        ),
        centerTitle: true,
        title: Text(
          hadisDm.title,
          style: TextStyle(
            color: ColorManger.goldE2B,
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: REdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Container(
              margin: EdgeInsets.only(bottom: 20.h),
              height: 3,
              width: 80.w,
              decoration: BoxDecoration(
                color: ColorManger.goldE2B,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),


            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: REdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: ColorManger.goldE2B.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: ColorManger.goldE2B.withValues(alpha: 0.4),
                      width: 1.2,
                    ),
                  ),
                  child: SelectableText(
                    hadisDm.content,
                    style: TextStyle(
                      color: ColorManger.goldE2B,
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                      height: 1.8,
                    ),
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.justify,
                  ),
                ),
              ),
            ),

            SizedBox(height: 12.h),


            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManger.goldE2B,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: REdgeInsets.symmetric(vertical: 12.h, horizontal: 24.w),
              ),
              onPressed: () {
                SharePlus.instance.share(
                  ShareParams(
                    text: hadisDm.content,
                    title: hadisDm.title,
                    subject: 'مشاركة الحديث',
                  ),
                );


              },
              icon: const Icon(Icons.share, color: Colors.white),
              label: Text(
                "مشاركة الحديث",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
