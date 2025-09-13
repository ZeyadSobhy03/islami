import 'package:islami/presentation/main_layout/tabs/radio/data/model/radio_model/radio_response.dart';

abstract class RadioRemoteDataSource {
  Future<RadioResponse> getRadio();
}
