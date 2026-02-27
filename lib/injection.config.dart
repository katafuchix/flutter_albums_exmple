// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:http/http.dart' as _i519;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import 'app/repository/home_repository.dart' as _i786;
import 'app/repository/home_repository_impl.dart' as _i886;
import 'core/service/api_service.dart' as _i1073;
import 'injection.dart' as _i464;
import 'screen/home/cubit/best_seller_books_cubit.dart' as _i638;
import 'screen/home/cubit/featured_books_cubit.dart' as _i614;
import 'screen/home/cubit/relevant_box_cubit.dart' as _i649;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.factory<_i519.Client>(() => registerModule.httpClient);
    gh.singleton<_i361.Dio>(() => registerModule.dio);
    gh.singleton<_i1073.ApiService>(
      () => _i1073.ApiService(dio: gh<_i361.Dio>()),
    );
    gh.factory<_i786.HomeRepository>(
      () => _i886.HomeRepositoryImpl(gh<_i1073.ApiService>()),
    );
    gh.factory<_i638.BestSellerBooksCubit>(
      () => _i638.BestSellerBooksCubit(gh<_i786.HomeRepository>()),
    );
    gh.factory<_i614.FeaturedBooksCubit>(
      () => _i614.FeaturedBooksCubit(gh<_i786.HomeRepository>()),
    );
    gh.factory<_i649.RelevantBoxCubit>(
      () => _i649.RelevantBoxCubit(gh<_i786.HomeRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i464.RegisterModule {}
