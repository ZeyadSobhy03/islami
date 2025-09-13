import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/repositories/radio_repositories/radio_repositories.dart';

import '../../../data/model/radio_model/radio_response.dart';
@injectable
class RadioUseCase {
  RadioRepositories radioRepositories;
@factoryMethod
  RadioUseCase({required this.radioRepositories});

  Future<RadioResponse> getRadio() {
    return radioRepositories.getRadio();
  }
}
