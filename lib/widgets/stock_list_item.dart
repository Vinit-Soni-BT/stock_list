import 'package:flutter/material.dart';
import 'package:stock_list_demo/models/stock.dart';
import 'package:stock_list_demo/models/stock.dart';

class StockListItem extends StatelessWidget {
  final Stock stock;
  const StockListItem({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
  final bool isUp = stock.isUp;
  final Color deltaColor = isUp ? Colors.green : Colors.red;
  final IconData arrowIcon = isUp ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded;


    print("this is stock items");

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      title: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stock.companyName,
                  style: Theme.of(context).textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  stock.tickerSymbol,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${stock.currentPrice.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(arrowIcon, size: 16, color: deltaColor),
                  const SizedBox(width: 4),
                  Text(
                    '${stock.dailyChange >= 0 ? '+' : ''}${stock.dailyChange.toStringAsFixed(2)} (${stock.dailyChangePercent >= 0 ? '+' : ''}${stock.dailyChangePercent.toStringAsFixed(2)}%)',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(color: deltaColor),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}


