import 'package:flutter/material.dart';
import 'package:stock_list_demo/models/stock.dart';
import 'package:stock_list_demo/services/mock_stock_service.dart';
import 'package:stock_list_demo/widgets/stock_list_item.dart';

class StockListScreen extends StatefulWidget {
  const StockListScreen({super.key});

  @override
  State<StockListScreen> createState() => _StockListScreenState();
}

class _StockListScreenState extends State<StockListScreen> {
  final MockStockService _service = MockStockService();
  List<Stock> _stocks = const [];
  String _query = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _isLoading = true);
    final data = await _service.loadStocks();
    setState(() {
      _stocks = data;
      _isLoading = false;
    });
  }

  Future<void> _refresh() async {
    final data = await _service.refreshStocks();
    setState(() {
      _stocks = data;
    });
  }

  List<Stock> get _filtered {
    if (_query.isEmpty) return _stocks;
    final String q = _query.toLowerCase();
    return _stocks.where((s) => s.companyName.toLowerCase().contains(q) || s.tickerSymbol.toLowerCase().contains(q)).toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stocks'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by company or ticker',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                isDense: true,
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: _refresh,
                    child: _filtered.isEmpty
                        ? ListView(
                            children: const [
                              SizedBox(height: 120),
                              Center(child: Text('No results')),
                            ],
                          )
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            itemCount: _filtered.length,
                            separatorBuilder: (_, __) => const Divider(height: 1),
                            itemBuilder: (context, index) {
                              return StockListItem(stock: _filtered[index]);
                            },
                          ),
                  ),
          ),
        ],
      ),
    );
  }
}


