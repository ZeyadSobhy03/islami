// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../presentation/main_layout/tabs/radio/data/data_source/radio_data_source/radio_api_data_source.dart'
    as _i497;
import '../../presentation/main_layout/tabs/radio/data/data_source/radio_data_source/radio_remote_data_source.dart'
    as _i371;
import '../../presentation/main_layout/tabs/radio/data/data_source/reciters_data_source/reciters_api_data_source.dart'
    as _i991;
import '../../presentation/main_layout/tabs/radio/data/data_source/reciters_data_source/reciters_remote_data_source.dart'
    as _i986;
import '../../presentation/main_layout/tabs/radio/data/repositories/radio_repositories/radio_repositories.dart'
    as _i361;
import '../../presentation/main_layout/tabs/radio/data/repositories/radio_repositories/radio_repositories_imp.dart'
    as _i6;
import '../../presentation/main_layout/tabs/radio/data/repositories/reciters_repositories/reciters_repositories.dart'
    as _i274;
import '../../presentation/main_layout/tabs/radio/data/repositories/reciters_repositories/reciters_repositories_imp.dart'
    as _i406;
import '../../presentation/main_layout/tabs/radio/domain/use_case/radio_use_case/radio_use_case.dart'
    as _i1018;
import '../../presentation/main_layout/tabs/radio/domain/use_case/reciters_use_case/reciters_use_case.dart'
    as _i752;
import '../../presentation/main_layout/tabs/radio/presentation/view_model/radio_view_model/radio_view_model.dart'
    as _i227;
import '../../presentation/main_layout/tabs/radio/presentation/view_model/reciters_view_model/reciters_view_model.dart'
    as _i602;
import '../../presentation/main_layout/tabs/time/data/data_source/local/prey_time_local_data_source.dart'
    as _i224;
import '../../presentation/main_layout/tabs/time/data/data_source/local/prey_time_shared_preferences_data_source.dart'
    as _i530;
import '../../presentation/main_layout/tabs/time/data/data_source/reomte/prey_time_api_dat_source.dart'
    as _i387;
import '../../presentation/main_layout/tabs/time/data/data_source/reomte/prey_time_remote_data_source.dart'
    as _i203;
import '../../presentation/main_layout/tabs/time/data/repositories/prey_time_repositories.dart'
    as _i509;
import '../../presentation/main_layout/tabs/time/data/repositories/prey_time_repositories_imp.dart'
    as _i632;
import '../../presentation/main_layout/tabs/time/domain/prey_time_use_case.dart'
    as _i473;
import '../../presentation/main_layout/tabs/time/presentation/view_model/prey_time_view_model.dart'
    as _i604;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i203.PreyTimeRemoteDataSource>(
      () => _i387.PreyTimeApiDataSource(),
    );
    gh.factory<_i371.RadioRemoteDataSource>(() => _i497.RadioApiDataSource());
    gh.factory<_i224.PreyTimeLocalDataSource>(
      () => _i530.PreyTimeSharedPreferencesDataSource(),
    );
    gh.factory<_i986.RecitersRemoteDataSource>(
      () => _i991.RecitersApiDataSource(),
    );
    gh.factory<_i274.RecitersRepositories>(
      () => _i406.RecitersRepositoriesImp(
        recitersRemoteDataSource: gh<_i986.RecitersRemoteDataSource>(),
      ),
    );
    gh.factory<_i361.RadioRepositories>(
      () => _i6.RadioRepositoriesImp(
        radioRemoteDataSource: gh<_i371.RadioRemoteDataSource>(),
      ),
    );
    gh.factory<_i509.PreyTimeRepositories>(
      () => _i632.PreyTimeRepositoriesImp(
        preyTimeRemoteDataSource: gh<_i203.PreyTimeRemoteDataSource>(),
        preyTimeLocalDataSource: gh<_i224.PreyTimeLocalDataSource>(),
      ),
    );
    gh.factory<_i752.RecitersUseCase>(
      () => _i752.RecitersUseCase(
        recitersRepositories: gh<_i274.RecitersRepositories>(),
      ),
    );
    gh.factory<_i473.PreyTimeUseCase>(
      () => _i473.PreyTimeUseCase(
        preyTimeRepositories: gh<_i509.PreyTimeRepositories>(),
        preyTimeLocalDataSource: gh<_i224.PreyTimeLocalDataSource>(),
      ),
    );
    gh.factory<_i1018.RadioUseCase>(
      () =>
          _i1018.RadioUseCase(radioRepositories: gh<_i361.RadioRepositories>()),
    );
    gh.factory<_i227.RadioCubit>(
      () => _i227.RadioCubit(radioUseCase: gh<_i1018.RadioUseCase>()),
    );
    gh.factory<_i604.PreyTimeCubit>(
      () => _i604.PreyTimeCubit(preyTimeUseCase: gh<_i473.PreyTimeUseCase>()),
    );
    gh.factory<_i602.RecitersCubit>(
      () => _i602.RecitersCubit(recitersUseCase: gh<_i752.RecitersUseCase>()),
    );
    return this;
  }
}
