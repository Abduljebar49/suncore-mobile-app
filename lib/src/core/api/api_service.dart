import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();
  final String? baseUrl;

  ApiService({this.baseUrl});

  Future<Map<String, dynamic>> getDashboardData() async {
    await Future.delayed(const Duration(seconds: 1));
    return {
      'hashRate': 125.4,
      'energyUsage': 2.4,
      'uptime': '99.8%',
      'earnings': 0.0042,
      'currency': 'BTC',
    };
  }

  Future<Map<String, dynamic>> getWalletData() async {
    await Future.delayed(const Duration(seconds: 1));
    return {
      'address': '3FZbgi29cpjq2GjdwV8eyHuJJnkLtktZc5',
      'balance': 0.042,
      'payouts': [
        {'date': '2023-10-01', 'amount': 0.0012, 'txid': 'abc123'},
        {'date': '2023-09-25', 'amount': 0.0015, 'txid': 'def456'},
      ],
    };
  }
}