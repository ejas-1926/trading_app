import 'dart:async';
import 'dart:math';

import 'package:trading_app/features/market/data/datasources/interfaces/marketdatasource.dart';
import 'package:trading_app/features/market/data/models/stock.dart';

class MockMarketDataSource implements Marketdatasource {
  final Random _random = Random();

  final Map<String, int> _prices = {
    'RELIANCE': 250000,
    'TCS': 350000,
    'INFY': 180000,
    'HDFCBANK': 175000,
    'ICICIBANK': 140000,
    'SBIN': 85000,
    'ITC': 45000,
    'LT': 380000,
    'BHARTIARTL': 190000,
    'AXISBANK': 120000,
  };

  Timer? _timer;
  StreamController<Stock>? _controller;

  @override
  Stream<Stock> getMarketTicks() {
    _controller ??= StreamController<Stock>.broadcast(
      onListen: _startFeed,
      onCancel: _stopFeed,
    );

    return _controller!.stream;
  }

  void _startFeed() {
    if (_timer != null) return;

    _timer = Timer.periodic(
      const Duration(milliseconds: 200),
      (_) {
        _emitRandomTick();
      },
    );
  }

  void _stopFeed() {
    _timer?.cancel();
    _timer = null;
  }

  void _emitRandomTick() {
    if (_controller == null || _controller!.isClosed) return;

    final symbols = _prices.keys.toList();

    final symbol = symbols[_random.nextInt(symbols.length)];

    final previousPrice = _prices[symbol]!;

    // Generate a small movement.
    final movement = _random.nextInt(101) - 50;

    var currentPrice = previousPrice + movement;

    // Prevent price from becoming zero or negative.
    if (currentPrice <= 0) {
      currentPrice = previousPrice;
    }

    _prices[symbol] = currentPrice;

    final stock = Stock(
      name:symbol,
      symbol: symbol,
      currentPrice: currentPrice,
      previousPrice: previousPrice,
    );

    _controller!.add(stock);
  }

  void dispose() {
    _timer?.cancel();
    _controller?.close();

    _timer = null;
    _controller = null;
  }
}