import 'package:dio/dio.dart';
import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';

class PaymentRepository {
  final ApiClient _api;
  PaymentRepository({ApiClient? api}) : _api = api ?? ApiClient();

  /// Validasi Kupon Promo
  Future<dynamic> validatePromo({
    required int orderId,
    required String promoCode,
    required String paymentMethod,
  }) async {
    return _api.post(ApiEndpoints.validatePromo, data: {
      'order_id': orderId,
      'promo_code': promoCode.trim().toUpperCase(),
      'payment_method': paymentMethod,
    });
  }

  /// Checkout Pembayaran (QRIS atau Cash)
  Future<dynamic> checkout({
    required int orderId,
    required String paymentMethod,
    String? promoCode,
    String? idempotencyKey,
  }) async {
    return _api.post(
      ApiEndpoints.paymentCheckout,
      data: {
        'order_id': orderId,
        'payment_method': paymentMethod,
        if (promoCode != null && promoCode.trim().isNotEmpty)
          'promo_code': promoCode.trim().toUpperCase(),
      },
      options: idempotencyKey != null
          ? Options(headers: {'Idempotency-Key': idempotencyKey})
          : null,
    );
  }

  /// Polling Status Pembayaran Real-time
  Future<dynamic> getPaymentStatus(int paymentId) async {
    return _api.get(ApiEndpoints.paymentStatus(paymentId));
  }

  /// Teknisi Konfirmasi Pembayaran Tunai (Cash)
  Future<dynamic> confirmCashPayment({
    required int paymentId,
    required int amountReceived,
  }) async {
    return _api.post(
      ApiEndpoints.confirmCashPayment(paymentId),
      data: {'amount_received': amountReceived},
    );
  }

  /// Ambil Info Dompet Teknisi
  Future<dynamic> getTechnicianWallet() async {
    return _api.get(ApiEndpoints.technicianWallet);
  }

  /// Pengajuan Penarikan Saldo Teknisi (Payout)
  Future<dynamic> requestPayout({
    required int amount,
    required String bankName,
    required String accountNumber,
    required String accountHolder,
  }) async {
    return _api.post(
      ApiEndpoints.requestPayout,
      data: {
        'amount': amount,
        'bank_name': bankName,
        'bank_account_number': accountNumber,
        'bank_account_holder': accountHolder,
      },
    );
  }
}
