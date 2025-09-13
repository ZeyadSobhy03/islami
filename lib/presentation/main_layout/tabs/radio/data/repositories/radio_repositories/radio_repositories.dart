import '../../model/radio_model/radio_response.dart';

abstract class RadioRepositories{
  Future<RadioResponse> getRadio();


}