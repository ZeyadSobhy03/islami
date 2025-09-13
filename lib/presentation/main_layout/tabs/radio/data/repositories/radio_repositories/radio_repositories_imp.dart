import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/data_source/radio_data_source/radio_remote_data_source.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/model/radio_model/radio_response.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/repositories/radio_repositories/radio_repositories.dart';

@Injectable(as: RadioRepositories)
class RadioRepositoriesImp implements RadioRepositories {
  RadioRemoteDataSource radioRemoteDataSource;

  @factoryMethod
  RadioRepositoriesImp({required this.radioRemoteDataSource});

  @override
  Future<RadioResponse> getRadio() async {
    return await radioRemoteDataSource.getRadio();
  }
}
