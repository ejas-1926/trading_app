import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trading_app/features/market/bloc/bloc/market_bloc.dart';

class MarketScreen extends StatelessWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Market')),
      body: BlocBuilder<MarketBloc, MarketState>(
        builder: (context, state) {
          if (state is MarketInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is MarketData) {
            return ListView.builder(
              itemCount: state.stocks.length,
              itemBuilder: (context, index) {
                final stock = state.stocks.values.elementAt(index);

                return ListTile(
                  title: Text(stock.symbol),
                  subtitle: Text(
                    'Change: ${stock.changeinPrice} (${stock.changePercentage}%)',
                  ),
                  trailing: Text('₹${stock.currentPrice}'),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
