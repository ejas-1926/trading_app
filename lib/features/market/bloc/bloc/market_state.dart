part of 'market_bloc.dart';

sealed class MarketState extends Equatable {
  const MarketState();

  @override
  List<Object> get props => [];
}

final class MarketInitial extends MarketState {}

final class MarketData extends MarketState {
  final Map<String, Stock> stocks;
  const MarketData(this.stocks);

  @override
  List<Object> get props => [stocks];
}
