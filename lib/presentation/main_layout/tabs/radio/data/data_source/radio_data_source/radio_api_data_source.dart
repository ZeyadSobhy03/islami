import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/data_source/radio_data_source/radio_remote_data_source.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/model/radio_model/radio_response.dart';
@Injectable(as: RadioRemoteDataSource)
class RadioApiDataSource implements RadioRemoteDataSource {
  @override
  Future<RadioResponse> getRadio() async {
    Dio dio = Dio(BaseOptions(baseUrl: 'https://mp3quran.net/api/v3/'));
    final response = await dio.get(
      'radios?',
      queryParameters: {'language': 'ar'},
    );
    return RadioResponse.fromJson(response.data);
  }
}
