import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';

class ServiceRepository {
  final ApiClient _api;
  ServiceRepository({ApiClient? api}) : _api = api ?? ApiClient();

  Future<List<Map<String, dynamic>>> getServices() async {
    final response = await _api.get(ApiEndpoints.services);
    final rows = response is Map ? response['data'] : null;
    return rows is List
        ? rows.whereType<Map>().map(Map<String, dynamic>.from).toList()
        : [];
  }

  Future<Map<String, dynamic>?> getService(int id) async {
    final response = await _api.get('${ApiEndpoints.services}/$id');
    final data = response is Map ? response['data'] : null;
    return data is Map ? Map<String, dynamic>.from(data) : null;
  }
}
