import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';

class ReviewRepository {
  final ApiClient _api;
  ReviewRepository({ApiClient? api}) : _api = api ?? ApiClient();

  Future<Map<String, dynamic>> getTechnicianReviews({int page = 1}) async {
    final response = await _api.get(
      ApiEndpoints.technicianReviews,
      queryParameters: {'page': page},
    );
    final data = response is Map ? response['data'] : null;
    if (data is! Map) {
      throw Exception('Riwayat rating tidak dapat dimuat.');
    }
    return Map<String, dynamic>.from(data);
  }

  Future<List<Map<String, dynamic>>> getReviews(int technicianId) async {
    final response = await _api.get(
      ApiEndpoints.technicianDetail(technicianId),
    );
    final technician = response is Map ? response['data'] : null;
    final rows = technician is Map ? technician['reviews_received'] : null;
    return rows is List
        ? rows.whereType<Map>().map(Map<String, dynamic>.from).toList()
        : [];
  }

  Future<void> createReview({
    required int orderId,
    required int rating,
    required String comment,
    int? serviceRating,
    String? serviceComment,
  }) async {
    await _api.post(
      ApiEndpoints.reviewOrder(orderId),
      data: {
        'rating': rating,
        'comment': comment,
        if (serviceRating != null) 'service_rating': serviceRating,
        if (serviceComment != null) 'service_comment': serviceComment,
      },
    );
  }
}
