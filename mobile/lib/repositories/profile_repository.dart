import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';
import '../models/user_model.dart';

class ProfileRepository {
  final ApiClient _api;
  ProfileRepository({ApiClient? api}) : _api = api ?? ApiClient();

  Future<Map<String, dynamic>> getCustomerProfile() async {
    final response = await _api.get(ApiEndpoints.me);
    return _profileResponse(response);
  }

  Future<Map<String, dynamic>> getTechnicianProfile() async {
    final response = await _api.get(ApiEndpoints.me);
    return _profileResponse(response);
  }

  Future<UserModel> updateProfile({
    required UserModel currentUser,
    required String name,
    required String phone,
    required String address,
    XFile? avatar,
  }) async {
    dynamic response;
    if (avatar != null) {
      final bytes = await avatar.readAsBytes();
      final formData = FormData.fromMap({
        'name': name,
        'phone': phone,
        'address': address,
        'avatar': MultipartFile.fromBytes(
          bytes,
          filename: avatar.name.isNotEmpty ? avatar.name : 'avatar.jpg',
        ),
      });
      response = await _api.post(ApiEndpoints.updateProfile, data: formData);
    } else {
      response = await _api.put(
        ApiEndpoints.updateProfile,
        data: {'name': name, 'phone': phone, 'address': address},
      );
    }
    final profile = _profileResponse(response);
    return profile['user'] as UserModel;
  }

  Future<TechnicianProfileModel> updateTechnicianServices(
      List<int> serviceItemIds) async {
    final response = await _api.put(
      ApiEndpoints.updateTechnicianServices,
      data: {'service_item_ids': serviceItemIds},
    );
    final data = response is Map ? response['data'] : null;
    if (data is Map) {
      return TechnicianProfileModel.fromJson(Map<String, dynamic>.from(data));
    }
    throw Exception('Gagal memperbarui daftar layanan teknisi.');
  }

  Map<String, dynamic> _profileResponse(dynamic response) {
    final data = response is Map ? response['data'] : null;
    final map = data is Map
        ? Map<String, dynamic>.from(data)
        : <String, dynamic>{};
    final user = UserModel.fromJson(
      map['user'] is Map
          ? Map<String, dynamic>.from(map['user'])
          : map,
    );
    final stats = map['statistics'] is Map
        ? Map<String, dynamic>.from(map['statistics'])
        : <String, dynamic>{};
    if ((stats['chat_response_rate'] == null ||
            stats['chat_response_rate'].toString().isEmpty) &&
        user.technicianProfile?.chatResponseRate != null) {
      stats['chat_response_rate'] = user.technicianProfile!.chatResponseRate;
    }
    return {
      'user': user,
      'statistics': stats,
    };
  }
}
