import 'package:flutter/foundation.dart';

import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';

class NotificationRepository {
  static final ValueNotifier<int> unreadCountNotifier = ValueNotifier<int>(0);

  final ApiClient _api;
  NotificationRepository({ApiClient? api}) : _api = api ?? ApiClient();

  Future<dynamic> getNotifications() async {
    final res = await _api.get(ApiEndpoints.notifications);
    if (res is Map && res['unread_count'] != null) {
      final parsed = int.tryParse(res['unread_count'].toString());
      if (parsed != null && parsed >= 0) {
        unreadCountNotifier.value = parsed;
      }
    }
    return res;
  }

  Future<int> getUnreadCount() async {
    try {
      final res = await _api.get(ApiEndpoints.unreadNotificationsCount);
      if (res is Map) {
        final data = res['data'];
        final raw = (data is Map ? data['unread_count'] : null) ??
            res['unread_count'];
        final parsed = int.tryParse(raw?.toString() ?? '');
        if (parsed != null && parsed >= 0) {
          unreadCountNotifier.value = parsed;
          return parsed;
        }
      }
    } catch (_) {
      // Abaikan jika gagal mengambil jumlah notifikasi belum dibaca
    }
    return unreadCountNotifier.value;
  }

  Future<dynamic> markRead(int id) async {
    final res = await _api.patch(ApiEndpoints.markNotificationRead(id));
    if (unreadCountNotifier.value > 0) {
      unreadCountNotifier.value = unreadCountNotifier.value - 1;
    }
    return res;
  }

  Future<dynamic> markAllRead() async {
    final res = await _api.post(ApiEndpoints.markAllNotificationsRead);
    unreadCountNotifier.value = 0;
    return res;
  }
}
