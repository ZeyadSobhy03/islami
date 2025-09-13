
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/time/data/data_source/reomte/prey_time_remote_data_source.dart';
import 'package:islami/presentation/main_layout/tabs/time/data/model/prey_time_response.dart';
@Injectable(as: PreyTimeRemoteDataSource)
class PreyTimeApiDataSource implements PreyTimeRemoteDataSource{
  @override
  Future<PreyTimeResponse> getPreyTime(String city,String country,String time) async {

    // var format = DateFormat.yMd('dd-MM-yyyy');
    // var dateString = format.format(DateTime.now());
    Dio dio = Dio(BaseOptions(baseUrl: 'https://api.aladhan.com/v1/'));
    final response = await dio.get(
      'timingsByCity/$time?',
      queryParameters: {'city': city, 'country': country},
    );
    return PreyTimeResponse.fromJson(response.data);
  }



}