import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/radio/domain/use_case/radio_use_case/radio_use_case.dart';

import '../../../data/model/radio_model/radio_response.dart';
@injectable
class RadioCubit extends Cubit<RadioState> {
  RadioUseCase radioUseCase;
@factoryMethod
  RadioCubit({required this.radioUseCase}) : super(RadioLoading());

  Future<void> getRadio() async {
    emit(RadioLoading());
    try {
      final response = await radioUseCase.getRadio();
      emit(RadioSuccess(response));
    } catch (error) {
      emit(RadioFailure(error.toString()));
    }
  }
}

sealed class RadioState {}

class RadioLoading extends RadioState {}

class RadioSuccess extends RadioState {
  RadioResponse radioResponse;

  RadioSuccess(this.radioResponse);
}

class RadioFailure extends RadioState {
  String message;

  RadioFailure(this.message);
}
