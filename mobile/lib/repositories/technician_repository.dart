import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';

class TechnicianRepository {
  final ApiClient _api;
  TechnicianRepository({ApiClient? api}) : _api = api ?? ApiClient();

  Future<List<Map<String, dynamic>>> getTechnicians({
    required double latitude,
    required double longitude,
    int? serviceId,
  }) async {
    final queryParameters = <String, dynamic>{
      'available_only': 1,
      'latitude': latitude,
      'longitude': longitude,
      if (serviceId != null) 'service_id': serviceId,
    };
    final response = await _api.get(
      ApiEndpoints.technicians,
      queryParameters: queryParameters,
    );
    final data = response is Map ? response['data'] : null;
    final rows = data is Map ? data['data'] : data;
    final List<Map<String, dynamic>> technicians = rows is List
        ? rows.whereType<Map>().map(Map<String, dynamic>.from).toList()
        : <Map<String, dynamic>>[];

    if (technicians.isNotEmpty || serviceId == null) return technicians;

    final availableResponse = await _api.get(
      ApiEndpoints.technicians,
      queryParameters: {
        'available_only': 1,
        'latitude': latitude,
        'longitude': longitude,
      },
    );
    final availableData =
        availableResponse is Map ? availableResponse['data'] : null;
    final availableRows =
        availableData is Map ? availableData['data'] : availableData;
    return availableRows is List
        ? availableRows.whereType<Map>().map(Map<String, dynamic>.from).toList()
        : [];
  }

  Future<Map<String, dynamic>?> getTechnicianDetail(int id) async {
    final response = await _api.get('${ApiEndpoints.technicians}/$id');
    final data = response is Map ? response['data'] : null;
    return data is Map ? Map<String, dynamic>.from(data) : null;
  }
}
