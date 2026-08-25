import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:trading_app/features/market/data/models/stock.dart';
import 'package:trading_app/features/market/domain/repositories/market_repostiory.dart';

part 'market_event.dart';
part 'market_state.dart';

class MarketBloc extends Bloc<MarketEvent, MarketState> {
  MarketRepository _repsitory;
  late StreamSubscription<Stock> marketSubscription;
  MarketBloc(this._repsitory) : super(MarketInitial()) {
    // on<MarketEvent>((event, emit) {});
    on<StartMarketFeed>(_onStartMarketFeed);
  }

  void _onStartMarketFeed(StartMarketFeed event, Emitter<MarketState> emit) {
 marketSubscription = _repsitory.getMarketTicks().listen((Stock stockdata){
   final currentStocks = state is MarketData
            ? (state as MarketData).stocks
            : <String, Stock>{};
    
        final updatedStocks =
            Map<String, Stock>.from(currentStocks);

        updatedStocks[stockdata.symbol] = stockdata;

        emit(MarketData(updatedStocks));

 });
  
  } 
}
