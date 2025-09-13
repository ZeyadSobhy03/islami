import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/repositories/reciters_repositories/reciters_repositories.dart';

import '../../../data/model/reciters_model/reciters_response.dart';
@injectable
class RecitersUseCase{
  RecitersRepositories recitersRepositories;
  @factoryMethod
  RecitersUseCase({required this.recitersRepositories});

  Future<RecitersResponse> getReciters(){
    return recitersRepositories.getReciters();

  }

}