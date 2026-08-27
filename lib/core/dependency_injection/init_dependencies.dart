import 'package:get_it/get_it.dart';
import 'package:trading_app/features/market/data/datasources/mock_market_data_source.dart';

import 'package:trading_app/features/market/data/datasources/interfaces/marketdatasource.dart';
import 'package:trading_app/features/market/data/repository/market_repo_implementation.dart';
import 'package:trading_app/features/market/domain/repositories/market_repostiory.dart';
import 'package:trading_app/features/market/bloc/bloc/market_bloc.dart';

final getIt = GetIt.instance;

Future<void> initDependencies() async {
  // Data Source
  getIt.registerLazySingleton<Marketdatasource>(() => MockMarketDataSource());

  // Repository
  getIt.registerLazySingleton<MarketRepository>(() {
    return MarketRepoImplementation(getIt<Marketdatasource>());
  });


  // BLoC
  getIt.registerFactory<MarketBloc>(
    () => MarketBloc(getIt<MarketRepository>()),
  );
}
