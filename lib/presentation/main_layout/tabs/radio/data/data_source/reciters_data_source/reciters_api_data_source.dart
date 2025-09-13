import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/data_source/reciters_data_source/reciters_remote_data_source.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/model/reciters_model/reciters_response.dart';
@Injectable(as:RecitersRemoteDataSource )
class RecitersApiDataSource implements RecitersRemoteDataSource {
  @override
  Future<RecitersResponse> getReciters() async {
    Dio dio = Dio(BaseOptions(baseUrl: 'https://www.mp3quran.net/api/v3/'));
    final response = await dio.get(
      'reciters?',
      queryParameters: {'language': 'ar'},
    );
    return RecitersResponse.fromJson(response.data);
  }
}
