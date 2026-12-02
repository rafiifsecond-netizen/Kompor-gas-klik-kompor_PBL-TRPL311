import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';
import '../models/order_model.dart';

class IncomeRepository {
  final ApiClient _api;
  IncomeRepository({ApiClient? api}) : _api = api ?? ApiClient();
  Future<dynamic> getCompletedOrders({int page = 1}) async {
    return _api.get(ApiEndpoints.orders,
        queryParameters: {'status': 'completed', 'page': page});
  }

  Future<List<OrderModel>> getAllCompletedOrders() async {
    final orders = <OrderModel>[];
    var page = 1;
    var lastPage = 1;

    do {
      final response = await getCompletedOrders(page: page);
      if (response is! Map || response['success'] != true) {
        throw Exception('Riwayat pesanan selesai tidak dapat dimuat.');
      }

      final paginatedData = response['data'];
      if (paginatedData is Map) {
        final rows = paginatedData['data'];
        if (rows is List) {
          orders.addAll(rows.whereType<Map>().map(
              (row) => OrderModel.fromJson(Map<String, dynamic>.from(row))));
        }
        lastPage =
            int.tryParse(paginatedData['last_page']?.toString() ?? '') ?? 1;
      } else if (paginatedData is List) {
        orders.addAll(paginatedData.whereType<Map>().map(
            (row) => OrderModel.fromJson(Map<String, dynamic>.from(row))));
        lastPage = 1;
      }
      page++;
    } while (page <= lastPage);

    return orders;
  }

  Future<dynamic> getWalletTransactions({int page = 1}) async {
    return _api.get(
      ApiEndpoints.technicianWalletTransactions,
      queryParameters: {'page': page},
    );
  }
}
