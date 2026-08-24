import 'package:trading_app/features/market/data/datasources/interfaces/marketdatasource.dart';
import 'package:trading_app/features/market/data/models/stock.dart';
import 'package:trading_app/features/market/domain/repositories/market_repostiory.dart';

class MarketRepoImplementation implements MarketRepository {
  Marketdatasource datasource;

  MarketRepoImplementation(this.datasource);

  @override
  Stream<Stock> getMarketTicks() {
    return datasource.getMarketTicks();
  }
}
