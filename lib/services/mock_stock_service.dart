import 'package:flutter/services.dart' show rootBundle;
import 'dart:math';
import 'package:stock_list_demo/models/stock.dart';

/// Loads mock stock data from a bundled JSON asset and simulates refreshes.
class MockStockService {
  static const String _assetPath = 'assets/stocks.json';
  final Random _random = Random(42);


  Future<List<Stock>> loadStocks() async {
    final String jsonString = await rootBundle.loadString(_assetPath);
    return Stock.listFromJsonString(jsonString);
  }

  /// Simulates a refresh by slightly perturbing prices and derived changes.
  Future<List<Stock>> refreshStocks() async {
    print("this is testing print");
    final List<Stock> current = await loadStocks();
    // Create a light variation for demo purposes
    return current.map((s) {
      final double basis = s.currentPrice;
      final double delta = basis * (_random.nextDouble() * 0.01 - 0.005); // +/-0.5%
      final double newPrice = (basis + delta);
      final double change = newPrice - basis;
      final double changePct = basis == 0 ? 0 : (change / basis) * 100.0;
      return Stock(
        companyName: s.companyName,
        tickerSymbol: s.tickerSymbol,
        currentPrice: double.parse(newPrice.toStringAsFixed(2)),
        dailyChange: double.parse(change.toStringAsFixed(2)),
        dailyChangePercent: double.parse(changePct.toStringAsFixed(2)),
      );
    }).toList(growable: false);
  }
}


