import 'package:flutter/material.dart';

import '../core/constants/api_endpoints.dart';

class ServiceCategoryModel {
  final int id;
  final String name;
  final String slug;
  final String? description;
  final String? icon;

  ServiceCategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.icon,
  });

  factory ServiceCategoryModel.fromJson(Map<String, dynamic> json) {
    return ServiceCategoryModel(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      description: json['description'] as String?,
      icon: json['icon'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'icon': icon,
    };
  }
}

class ServiceModel {
  final int id;
  final String name;
  final String slug;
  final int? categoryId;
  final double price;
  final int estimatedDurationMinutes;
  final String? description;
  final String? imageUrl;
  final bool isActive;
  final ServiceCategoryModel? category;

  ServiceModel({
    required this.id,
    required this.name,
    required this.slug,
    this.categoryId,
    required this.price,
    this.estimatedDurationMinutes = 60,
    this.description,
    this.imageUrl,
    this.isActive = true,
    this.category,
  });

  static String? _resolveImageUrl(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    if (raw.startsWith('/storage/')) {
      final relative = raw.substring('/storage/'.length);
      return '${ApiEndpoints.baseUrl}/media/$relative';
    }
    return raw;
  }

  String get fallbackIconAsset {
    final text = '$name $slug'.toLowerCase();
    if (text.contains('pemantik') || text.contains('knob')) {
      return 'assets/images/icon_pemantik.jpg';
    }
    if (text.contains('bocor') ||
        text.contains('regulator') ||
        text.contains('pipa')) {
      return 'assets/images/icon_kebocoran_gas.jpg';
    }
    if (text.contains('tanam') || text.contains('hob')) {
      return 'assets/images/icon_kompor_tanam.jpg';
    }
    if (text.contains('oven') || text.contains('freestanding')) {
      return 'assets/images/icon_oven_kompor.jpg';
    }
    return 'assets/images/icon_servis_ringan.jpg';
  }

  String get fallbackBannerAsset {
    final text = '$name $slug'.toLowerCase();
    if (text.contains('bocor') ||
        text.contains('regulator') ||
        text.contains('pipa')) {
      return 'assets/images/banner_cek_gas.jpg';
    }
    if (text.contains('tanam') || text.contains('hob')) {
      return 'assets/images/banner_teknisi_ahli.jpg';
    }
    if (text.contains('oven') || text.contains('freestanding')) {
      return 'assets/images/banner_kompor_efisien.jpg';
    }
    if (text.contains('pemantik') || text.contains('knob')) {
      return 'assets/images/banner_teknisi_ahli.jpg';
    }
    return 'assets/images/banner_promo_servis.jpg';
  }

  /// Ikon vektor simpel bergaya aplikasi profesional untuk dashboard & katalog.
  IconData get simpleIcon {
    final text = '$name $slug ${category?.name ?? ''}'.toLowerCase();
    if (text.contains('bocor') ||
        text.contains('regulator') ||
        text.contains('pipa') ||
        text.contains('selang')) {
      return Icons.propane_tank_rounded;
    }
    if (text.contains('pemantik') ||
        text.contains('knob') ||
        text.contains('api')) {
      return Icons.local_fire_department_rounded;
    }
    if (text.contains('tanam') || text.contains('hob')) {
      return Icons.grid_view_rounded;
    }
    if (text.contains('oven') || text.contains('freestanding')) {
      return Icons.microwave_rounded;
    }
    if (text.contains('pasang') || text.contains('instalasi')) {
      return Icons.plumbing_rounded;
    }
    if (text.contains('bersih') ||
        text.contains('cuci') ||
        text.contains('perawatan')) {
      return Icons.cleaning_services_rounded;
    }
    return Icons.build_rounded;
  }

  Color get simpleIconColor {
    final text = '$name $slug ${category?.name ?? ''}'.toLowerCase();
    if (text.contains('bocor') ||
        text.contains('regulator') ||
        text.contains('pipa')) {
      return const Color(0xFFE11D48);
    }
    if (text.contains('pemantik') || text.contains('knob')) {
      return const Color(0xFFEA580C);
    }
    if (text.contains('tanam') || text.contains('hob')) {
      return const Color(0xFF2563EB);
    }
    if (text.contains('oven') || text.contains('freestanding')) {
      return const Color(0xFF7C3AED);
    }
    return const Color(0xFF059669);
  }

  Color get simpleIconBgColor {
    final text = '$name $slug ${category?.name ?? ''}'.toLowerCase();
    if (text.contains('bocor') ||
        text.contains('regulator') ||
        text.contains('pipa')) {
      return const Color(0xFFFFF1F2);
    }
    if (text.contains('pemantik') || text.contains('knob')) {
      return const Color(0xFFFFF3E8);
    }
    if (text.contains('tanam') || text.contains('hob')) {
      return const Color(0xFFEFF6FF);
    }
    if (text.contains('oven') || text.contains('freestanding')) {
      return const Color(0xFFF5F3FF);
    }
    return const Color(0xFFECFDF5);
  }

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      categoryId: json['category_id'] is int
          ? json['category_id']
          : int.tryParse(json['category_id']?.toString() ?? ''),
      price: json['price'] != null
          ? (double.tryParse(json['price'].toString()) ?? 0.0)
          : (double.tryParse(json['base_price']?.toString() ?? '') ?? 0.0),
      estimatedDurationMinutes: json['estimated_duration_minutes'] is int
          ? json['estimated_duration_minutes']
          : int.tryParse(
                  json['estimated_duration_minutes']?.toString() ?? '') ??
              (int.tryParse(json['estimated_minutes']?.toString() ?? '') ?? 60),
      description: json['description'] as String?,
      imageUrl: _resolveImageUrl(json['image_url'] as String?),
      isActive: json['is_active'] == true || json['is_active'] == 1,
      category: json['category'] != null && json['category'] is Map
          ? ServiceCategoryModel.fromJson(
              Map<String, dynamic>.from(json['category'] as Map))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'category_id': categoryId,
      'price': price,
      'estimated_duration_minutes': estimatedDurationMinutes,
      'description': description,
      'image_url': imageUrl,
      'is_active': isActive,
      'category': category?.toJson(),
    };
  }
}
