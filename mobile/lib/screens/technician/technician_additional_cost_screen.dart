import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_colors.dart';
import '../../core/routes/route_args.dart';
import '../../core/utils/validators.dart';
import '../../repositories/order_repository.dart';

class TechnicianAdditionalCostScreen extends StatefulWidget {
  const TechnicianAdditionalCostScreen({super.key});

  @override
  State<TechnicianAdditionalCostScreen> createState() =>
      _TechnicianAdditionalCostScreenState();
}

class _TechnicianAdditionalCostScreenState
    extends State<TechnicianAdditionalCostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _itemController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  final _priceController = TextEditingController();
  final _repository = OrderRepository();
  List<Map<String, dynamic>> _addedCosts = [];
  int? _orderId;
  bool _loaded = false;
  bool _isLoading = false;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final args = RouteArgs.map(context);
    _orderId = int.tryParse(
      (args?['orderId'] ?? args?['id'])?.toString() ?? '',
    );
    if (_orderId != null) {
      _loadCosts();
    } else {
      _errorMessage = 'ID pesanan tidak ditemukan.';
    }
  }

  Future<void> _loadCosts() async {
    final orderId = _orderId;
    if (orderId == null) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final response = await _repository.getAdditionalCosts(orderId);
      if (response is! Map ||
          response['success'] != true ||
          response['data'] is! List) {
        throw Exception('Daftar biaya tambahan tidak tersedia.');
      }
      if (!mounted) return;
      setState(() {
        _addedCosts = (response['data'] as List)
            .whereType<Map>()
            .map(Map<String, dynamic>.from)
            .toList();
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = error.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  Future<void> _addCost() async {
    if (!_formKey.currentState!.validate()) return;
    final orderId = _orderId;
    if (orderId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ID pesanan tidak ditemukan.')),
      );
      return;
    }
    final itemName = _itemController.text.trim();
    final description = _descriptionController.text.trim();
    final quantity = int.parse(_quantityController.text.trim());
    final unitPrice = int.parse(_priceController.text.trim());
    setState(() => _isSubmitting = true);
    try {
      await _repository.addAdditionalCost(orderId, {
        'item_name': itemName,
        'description': description,
        'quantity': quantity,
        'unit_price': unitPrice,
      });
      _itemController.clear();
      _descriptionController.clear();
      _quantityController.text = '1';
      _priceController.clear();
      await _loadCosts();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pengajuan biaya menunggu persetujuan pelanggan.'),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Biaya gagal ditambahkan: $error')),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  void dispose() {
    _itemController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalAdditional =
        _addedCosts.where((item) => item['status'] == 'approved').fold<int>(
              0,
              (sum, item) =>
                  sum + (int.tryParse(item['subtotal']?.toString() ?? '') ?? 0),
            );
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Biaya Tambahan Sparepart',
            style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Form Tambah Biaya Sparepart',
                style: GoogleFonts.inter(
                    fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.cardBorder)),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _itemController,
                      decoration: const InputDecoration(
                          labelText: 'Nama Barang / Sparepart',
                          hintText: 'Contoh: Regulator Gas Meter'),
                      validator: (value) =>
                          Validators.required(value, label: 'Nama barang'),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 3,
                      maxLength: 1000,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Uraian kebutuhan/kerusakan',
                        hintText:
                            'Jelaskan barang yang diperlukan atau kerusakan tak terduga',
                      ),
                      validator: (value) => Validators.required(
                        value,
                        label: 'Uraian biaya',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _quantityController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Jumlah'),
                      validator: (value) {
                        final quantity = int.tryParse(value?.trim() ?? '');
                        return quantity == null ||
                                quantity < 1 ||
                                quantity > 1000
                            ? 'Jumlah harus antara 1 dan 1000'
                            : null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          labelText: 'Harga satuan (Rp)', hintText: '50000'),
                      validator: (value) {
                        final price = int.tryParse(value?.trim() ?? '');
                        return price == null || price < 1
                            ? 'Masukkan harga satuan lebih dari nol'
                            : null;
                      },
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _isSubmitting ? null : _addCost,
                        icon: const Icon(Icons.add_rounded),
                        label: Text(
                          _isSubmitting ? 'Mengirim...' : 'Ajukan Biaya',
                        ),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF7A00),
                            foregroundColor: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Daftar Biaya Tambahan',
                style: GoogleFonts.inter(
                    fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else if (_errorMessage != null)
              Row(
                children: [
                  Expanded(child: Text(_errorMessage!)),
                  TextButton(
                    onPressed: _loadCosts,
                    child: const Text('Coba lagi'),
                  ),
                ],
              )
            else if (_addedCosts.isEmpty)
              const Text('Belum ada biaya tambahan yang diajukan.')
            else
              ..._addedCosts.map((cost) => _CostRow(cost: cost)),
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total yang disetujui:',
                    style: GoogleFonts.inter(
                        fontSize: 15, fontWeight: FontWeight.bold)),
                Text('Rp $totalAdditional',
                    style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFFFF7A00))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CostRow extends StatelessWidget {
  final Map<String, dynamic> cost;
  const _CostRow({required this.cost});

  @override
  Widget build(BuildContext context) {
    final name = cost['item_name'] ?? cost['item'] ?? 'Sparepart';
    final description = cost['description']?.toString() ?? '';
    final quantity = int.tryParse(cost['quantity']?.toString() ?? '') ?? 1;
    final unitPrice = int.tryParse(cost['unit_price']?.toString() ?? '') ?? 0;
    final amount = int.tryParse(cost['subtotal']?.toString() ?? '') ?? 0;
    final status = switch (cost['status']) {
      'approved' => 'Disetujui',
      'rejected' => 'Ditolak',
      _ => 'Menunggu persetujuan',
    };
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.cardBorder)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name.toString(),
                  style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                'Rp $amount',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFFF7A00),
                ),
              ),
            ],
          ),
          if (description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(description, style: GoogleFonts.inter(fontSize: 12)),
          ],
          const SizedBox(height: 4),
          Text(
            '$quantity × Rp $unitPrice · $status',
            style: GoogleFonts.inter(fontSize: 11, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
