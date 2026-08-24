import 'package:trading_app/features/market/data/models/stock.dart';

abstract class Marketdatasource {
  Stream<Stock> getMarketTicks();
}
