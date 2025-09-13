import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/time/data/data_source/local/prey_time_local_data_source.dart';
import 'package:islami/presentation/main_layout/tabs/time/data/data_source/reomte/prey_time_remote_data_source.dart';
import 'package:islami/presentation/main_layout/tabs/time/data/model/prey_time_response.dart';
import 'package:islami/presentation/main_layout/tabs/time/data/repositories/prey_time_repositories.dart';
@Injectable(as: PreyTimeRepositories)
class PreyTimeRepositoriesImp implements PreyTimeRepositories {
  PreyTimeRemoteDataSource preyTimeRemoteDataSource;
  PreyTimeLocalDataSource preyTimeLocalDataSource;
@factoryMethod
  PreyTimeRepositoriesImp({required this.preyTimeRemoteDataSource,required this.preyTimeLocalDataSource});

  @override
  Future<PreyTimeResponse> getPreyTime(String city,String country,String time) async {
    final response= await preyTimeRemoteDataSource.getPreyTime(city, country,time);
    await preyTimeLocalDataSource.savePreyTime(response);
    return response;
  }
}
