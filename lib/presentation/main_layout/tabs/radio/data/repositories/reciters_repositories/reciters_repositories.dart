import '../../model/reciters_model/reciters_response.dart';

abstract class RecitersRepositories{
  Future<RecitersResponse> getReciters();


}