class Stock {
  final String symbol;
  final String name;
  final int currentPrice;
  final int previousPrice;

  const Stock({
    required this.name,
    required this.symbol,
    required this.currentPrice,
    required this.previousPrice,
  });

  int get changeinPrice {
    return currentPrice - previousPrice;
  }

  double get changePercentage {
    if (previousPrice == 0) {
      return 0;
    }
    return (changeinPrice / previousPrice) * 100;
  }
}
