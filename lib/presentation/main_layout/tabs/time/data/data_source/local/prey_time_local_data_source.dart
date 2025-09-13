import 'package:islami/presentation/main_layout/tabs/time/data/model/prey_time_response.dart';

abstract class PreyTimeLocalDataSource {
  Future<void> savePreyTime(PreyTimeResponse? data);

  Future<PreyTimeResponse> getPreyTime();
}
