
import 'package:islami/presentation/main_layout/tabs/time/data/model/prey_time_response.dart';

abstract class PreyTimeRemoteDataSource {
  Future<PreyTimeResponse> getPreyTime(String city,String country ,String time) ;
}
