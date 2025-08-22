import 'dart:convert';

/// Represents a single stock with display-friendly numeric fields.
class Stock {
  final String companyName;
  final String tickerSymbol;
  final double currentPrice;
  final double dailyChange;
  final double dailyChangePercent;

  const Stock({
    required this.companyName,
    required this.tickerSymbol,
    required this.currentPrice,
    required this.dailyChange,
    required this.dailyChangePercent,
  });

  bool get isUp => dailyChange >= 0;

  factory Stock.fromJson(Map<String, dynamic> json) {
    return Stock(
      companyName: json['company'] as String,
      tickerSymbol: json['ticker'] as String,
      currentPrice: (json['price'] as num).toDouble(),
      dailyChange: (json['change'] as num).toDouble(),
      dailyChangePercent: (json['changePercent'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'company': companyName,
      'ticker': tickerSymbol,
      'price': currentPrice,
      'change': dailyChange,
      'changePercent': dailyChangePercent,
    };
  }

  static List<Stock> listFromJsonString(String jsonString) {
    final List<dynamic> raw = json.decode(jsonString) as List<dynamic>;
    return raw
        .map((e) => Stock.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);
  }
}


