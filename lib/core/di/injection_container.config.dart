// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:http/http.dart' as _i519;
import 'package:injectable/injectable.dart' as _i526;
import 'package:news/core/di/register_module.dart' as _i471;
import 'package:news/features/main_layout/presentation/pages/news/data/datasources/news_remote_data_source.dart'
    as _i936;
import 'package:news/features/main_layout/presentation/pages/news/data/repositories/news_repository_impl.dart'
    as _i222;
import 'package:news/features/main_layout/presentation/pages/news/domain/repositories/news_repository.dart'
    as _i464;
import 'package:news/features/main_layout/presentation/pages/news/domain/usecases/get_articles_usecase.dart'
    as _i738;
import 'package:news/features/main_layout/presentation/pages/news/domain/usecases/get_sources_usecase.dart'
    as _i400;
import 'package:news/features/main_layout/presentation/pages/news/domain/usecases/search_articles_usecase.dart'
    as _i862;
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/articles_cubit.dart'
    as _i16;
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/search_cubit.dart'
    as _i686;
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/sources_cubit.dart'
    as _i533;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i519.Client>(() => registerModule.httpClient);
    gh.lazySingleton<_i936.NewsRemoteDataSource>(
      () => _i936.NewsRemoteDataSourceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i464.NewsRepository>(
      () => _i222.NewsRepositoryImpl(gh<_i936.NewsRemoteDataSource>()),
    );
    gh.lazySingleton<_i738.GetArticlesUseCase>(
      () => _i738.GetArticlesUseCase(gh<_i464.NewsRepository>()),
    );
    gh.lazySingleton<_i400.GetSourcesUseCase>(
      () => _i400.GetSourcesUseCase(gh<_i464.NewsRepository>()),
    );
    gh.lazySingleton<_i862.SearchArticlesUseCase>(
      () => _i862.SearchArticlesUseCase(gh<_i464.NewsRepository>()),
    );
    gh.factory<_i16.ArticlesCubit>(
      () => _i16.ArticlesCubit(gh<_i738.GetArticlesUseCase>()),
    );
    gh.factory<_i686.SearchCubit>(
      () => _i686.SearchCubit(gh<_i862.SearchArticlesUseCase>()),
    );
    gh.factory<_i533.SourcesCubit>(
      () => _i533.SourcesCubit(gh<_i400.GetSourcesUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i471.RegisterModule {}
