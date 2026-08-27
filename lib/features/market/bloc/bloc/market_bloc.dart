import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:trading_app/features/market/data/models/stock.dart';
import 'package:trading_app/features/market/domain/repositories/market_repostiory.dart';

part 'market_event.dart';
part 'market_state.dart';

class MarketBloc extends Bloc<MarketEvent, MarketState> {
  final MarketRepository _repository;

  MarketBloc(this._repository) : super(MarketInitial()) {
    on<StartMarketFeed>(_onStartMarketFeed);
  }

  Future<void> _onStartMarketFeed(
    StartMarketFeed event,
    Emitter<MarketState> emit,
  ) async {
    await emit.forEach<Stock>(
      _repository.getMarketTicks(),
      onData: (stockData) {
        final currentStocks = state is MarketData
            ? (state as MarketData).stocks
            : <String, Stock>{};

        final updatedStocks = Map<String, Stock>.from(currentStocks);

        updatedStocks[stockData.symbol] = stockData;

        return MarketData(updatedStocks);
      },
    );
  }
}
