// lib/features/authentication/models/address_model.dart
import 'package:flutter/material.dart';

/// API ile uyumlu enum
enum AddressType {
  billing,
  shipping,
}

class AddressModel {
  final int id;
  final AddressType type;
  final String street;
  final String city;
  final String? state; // nullable
  final String country;
  final String postalCode;
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.type,
    required this.street,
    required this.city,
    this.state,
    required this.country,
    required this.postalCode,
    this.isDefault = false,
  });

  /// Adres detayını tek satırda göster
  String get fullAddress {
    final stateStr = state != null ? '$state, ' : '';
    return '$street, $city, ${stateStr}$country - $postalCode';
  }

  /// Görüntü için type string
  String get typeDisplay {
    switch (type) {
      case AddressType.billing:
        return 'Billing';
      case AddressType.shipping:
        return 'Shipping';
      default:
        return type.toString().split('.').last;
    }
  }

  /// Görüntü için ikon
  IconData get typeIcon {
    switch (type) {
      case AddressType.billing:
        return Icons.home; // opsiyonel, kendi ikonunu seçebilirsin
      case AddressType.shipping:
        return Icons.location_on;
    }
  }

  /// Boş adres oluşturmak için
  static AddressModel empty() => AddressModel(
    id: 0,
    type: AddressType.shipping, // default shipping
    street: '',
    city: '',
    country: '',
    postalCode: '',
  );

  /// JSON’dan AddressModel oluştur
  factory AddressModel.fromJson(Map<String, dynamic> json) {
    AddressType parseType(String typeStr) {
      switch (typeStr.toLowerCase()) {
        case 'billing':
          return AddressType.billing;
        case 'shipping':
          return AddressType.shipping;
        default:
          return AddressType.shipping;
      }
    }

    return AddressModel(
      id: json['id'] as int? ?? 0,
      type: parseType(json['type']?.toString() ?? 'shipping'),
      street: json['street']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
      state: json['state']?.toString(),
      country: json['country']?.toString() ?? '',
      postalCode: json['postalCode']?.toString() ?? '',
      isDefault: json['isDefault'] as bool? ?? false,
    );
  }

  /// AddressModel’i JSON’a çevir
  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type.toString().split('.').last, // billing veya shipping
    'street': street,
    'city': city,
    'state': state,
    'country': country,
    'postalCode': postalCode,
    'isDefault': isDefault,
  };

  /// CopyWith ile kopya oluştur
  AddressModel copyWith({
    int? id,
    AddressType? type,
    String? street,
    String? city,
    String? state,
    String? country,
    String? postalCode,
    bool? isDefault,
  }) {
    return AddressModel(
      id: id ?? this.id,
      type: type ?? this.type,
      street: street ?? this.street,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      postalCode: postalCode ?? this.postalCode,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
