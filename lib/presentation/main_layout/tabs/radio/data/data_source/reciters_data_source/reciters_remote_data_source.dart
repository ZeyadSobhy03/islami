import '../../model/reciters_model/reciters_response.dart';

abstract class RecitersRemoteDataSource {
  Future<RecitersResponse> getReciters();
}
