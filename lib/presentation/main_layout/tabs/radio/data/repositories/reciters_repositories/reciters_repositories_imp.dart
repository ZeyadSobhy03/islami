import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/data_source/reciters_data_source/reciters_remote_data_source.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/model/reciters_model/reciters_response.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/repositories/reciters_repositories/reciters_repositories.dart';
@Injectable(as: RecitersRepositories)
class RecitersRepositoriesImp implements RecitersRepositories {
  RecitersRemoteDataSource recitersRemoteDataSource;
  @factoryMethod

  RecitersRepositoriesImp({required this.recitersRemoteDataSource});

  @override
  Future<RecitersResponse> getReciters() async{
   return await recitersRemoteDataSource.getReciters();
  }
}
