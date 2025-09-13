import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/presentation/main_layout/tabs/radio/data/model/reciters_model/reciters_response.dart';
import 'package:islami/presentation/main_layout/tabs/radio/domain/use_case/reciters_use_case/reciters_use_case.dart';
@injectable
class RecitersCubit extends Cubit<RecitersState> {
  RecitersUseCase recitersUseCase;
@factoryMethod
  RecitersCubit({required this.recitersUseCase}) : super(RecitersLoading());

  Future<void> getReciters() async {
    emit(RecitersLoading());
    try {
      final response = await recitersUseCase.getReciters();
      emit(RecitersSuccess(response));
    } catch (error) {
      emit(RecitersFailure(error.toString()));
    }
  }
}

sealed class RecitersState {}

class RecitersLoading extends RecitersState {}

class RecitersSuccess extends RecitersState {
  RecitersResponse recitersResponse;

  RecitersSuccess(this.recitersResponse);
}

class RecitersFailure extends RecitersState {
  String message;

  RecitersFailure(this.message);
}
