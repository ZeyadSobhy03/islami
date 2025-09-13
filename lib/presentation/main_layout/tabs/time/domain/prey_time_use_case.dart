import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/time/data/repositories/prey_time_repositories.dart';

import '../data/data_source/local/prey_time_local_data_source.dart';
import '../data/model/prey_time_response.dart';
@injectable
class PreyTimeUseCase {
  PreyTimeRepositories preyTimeRepositories;
  PreyTimeLocalDataSource preyTimeLocalDataSource;
@factoryMethod
  PreyTimeUseCase({required this.preyTimeRepositories ,required this.preyTimeLocalDataSource});

  Future<PreyTimeResponse> getPreyTime(String city,String country,String time) async{
    final response= await preyTimeRepositories.getPreyTime(city, country,time);
    preyTimeLocalDataSource.savePreyTime(response);
    return response;
  }
}
