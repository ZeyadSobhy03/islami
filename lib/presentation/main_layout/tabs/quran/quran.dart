import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/Dm/surh_detail_arguments.dart';
import 'package:islami/core/constant/constant.dart';
import 'package:islami/core/resources/assets_manger/image_manger.dart';
import 'package:islami/core/resources/color_manger/color_manger.dart';
import 'package:islami/core/routes/route_manger.dart';
import 'package:islami/datebase/sqldb.dart';
import 'package:islami/presentation/main_layout/tabs/quran/most_recent_card.dart';
import 'package:islami/presentation/main_layout/tabs/quran/sura_item.dart';
import '../../../../core/resources/widgets/custom_text_formed_field.dart';
import 'cubit/most_recent_cubit.dart';

class Quran extends StatefulWidget {
  const Quran({super.key});

  @override
  State<Quran> createState() => _QuranState();
}

class _QuranState extends State<Quran> with AutomaticKeepAliveClientMixin {
  List<SuraDM> filterSuras = [];
  List<SuraDM> mostRecent = [];
  SqlDb sqlDb = SqlDb();

  @override
  void initState() {
    super.initState();
    filterSuras = ConstantManager.suras;
    mostRecent = context.read<MostRecentCubit>().mostRecent;
    _importSurasListTOSQLite();
  }

  void _filterSuras(String query) {
    final suras = ConstantManager.suras;
    final input = query.toLowerCase();

    setState(() {
      filterSuras =
          suras.where((sura) {
            final nameAr = sura.suraNameAr.toLowerCase();
            final nameEn = sura.suraNameEn.toLowerCase();
            return nameAr.contains(input) || nameEn.contains(input);
          }).toList();
    });
  }

  _importSurasListTOSQLite() async {
    await sqlDb.insertInitialSuras(filterSuras);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return SafeArea(
      child: ListView(
        padding: REdgeInsets.all(16.0),
        children: [
          Image.asset(ImageManger.upperImage, height: 141.h, width: 299.w),

          CustomTextFormedField(text: 'اسم السورة', onChanged: _filterSuras),
          SizedBox(height: 16.h),

          Row(
            children: [
              Text(
                'المقروءة مؤخراً',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: ColorManger.whiteFE,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'JannaLT',
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed:
                    () => context.read<MostRecentCubit>().clearMostRecent(),
                child: Text(
                  'مسح الكل',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: ColorManger.whiteFE,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'JannaLT',
                  ),
                ),
              ),
            ],
          ),

          BlocBuilder<MostRecentCubit, MostRecentSate>(
            builder: (context, state) {
              if (state is SuccessMostRecent && state.recentList.isNotEmpty) {
                return SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.recentList.length,
                    itemBuilder: (context, index) {
                      final sura = state.recentList[index];
                      return MostRecentCard(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            RouteManger.quranDetail,
                            arguments: QuranDetailArguments(sura),
                          );
                        },
                        verses: sura.versesNumber,
                        nameEn: sura.suraNameEn,
                        nameAr: sura.suraNameAr,
                      );
                    },
                  ),
                );
              }
              return Center(
                child: Text(
                  'لا توجد سُور مقروءة مؤخراً',
                  style: TextStyle(
                    fontSize: 20.sp,
                    color: ColorManger.goldE2B,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 16.h),

          Text(
            'قائمة السور',
            style: TextStyle(
              fontSize: 16.sp,
              color: ColorManger.whiteFE,
              fontWeight: FontWeight.w700,
              fontFamily: 'JannaLT',
            ),
          ),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filterSuras.length,
            separatorBuilder:
                (_, __) => Divider(
                  height: 1.h,
                  color: ColorManger.whiteFE,
                  thickness: 1.0,
                  indent: 16,
                  endIndent: 10,
                ),
            itemBuilder: (context, index) {
              final sura = filterSuras[index];
              return SuraItem(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    RouteManger.quranDetail,
                    arguments: QuranDetailArguments(sura),
                  );
                },
                indexSura: sura.suraIndex,
                nameAr: sura.suraNameAr,
                nameEn: sura.suraNameEn,
                verses: sura.versesNumber,
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
