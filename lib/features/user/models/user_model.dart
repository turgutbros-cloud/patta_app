// user_model.dart - ADDRESSES EKLE
import 'address_model.dart'; // Bunu ekleyeceğiz
import 'package:patta_shop/core/api/api_endpoints.dart';

class UserModel {
  final String id;
  String firstName;
  String lastName;
  String? userName;
  String? email;
  String? phoneNumber;
  String? profilePicture;
  String? userType;
  bool? isEmailVerified;
  List<AddressModel> addresses; // ← YENİ EKLENEN

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.userName,
    this.email,
    this.phoneNumber,
    this.profilePicture,
    this.userType,
    this.isEmailVerified,
    this.addresses = const [], // default boş array
  });

  String get fullName => '$firstName $lastName';

  // Null-safe getter'lar
  String get safeEmail => email ?? '';
  String get safePhoneNumber => phoneNumber ?? '';
  String get safeUserName => userName ?? '';
  String get safeProfilePicture => profilePicture ?? '';

  // Addresses için safe getter
  List<AddressModel> get safeAddresses => addresses;

  // Check if not empty
  bool get hasEmail => email?.isNotEmpty ?? false;
  bool get hasPhoneNumber => phoneNumber?.isNotEmpty ?? false;
  bool get hasUserName => userName?.isNotEmpty ?? false;
  bool get hasProfilePicture => profilePicture?.isNotEmpty ?? false;
  bool get hasAddresses => addresses.isNotEmpty;

  static UserModel empty() => UserModel(
    id: '',
    firstName: '',
    lastName: '',
  );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    List<AddressModel> addresses = [];
    if (json['addresses'] is List) {
      addresses = (json['addresses'] as List)
          .map((item) => AddressModel.fromJson(item))
          .toList();
    }

    String? profilePath = json['profilePicture']?.toString()
        ?? json['avatar']?.toString()
        ?? json['avatarUrl']?.toString();

    String? profileUrl;
    if (profilePath != null && profilePath.startsWith('/')) {
      profileUrl = '${ApiEndpoints.baseUrl}$profilePath';
    } else {
      profileUrl = profilePath;
    }

    return UserModel(
      id: json['id']?.toString() ?? '',
      firstName: json['firstName']?.toString() ?? '',
      lastName: json['lastName']?.toString() ?? '',
      userName: json['userName']?.toString(),
      email: json['email']?.toString(),
      phoneNumber: json['phoneNumber']?.toString(),
      profilePicture: profileUrl,
      userType: json['userType']?.toString(),
      isEmailVerified: json['isEmailVerified'] as bool?,
      addresses: addresses,
    );
  }



  Map<String, dynamic> toJson() => {
    'id': id,
    'firstName': firstName,
    'lastName': lastName,
    'userName': userName,
    'email': email,
    'phoneNumber': phoneNumber,
    'profilePicture': profilePicture,
    'userType': userType,
    'isEmailVerified': isEmailVerified,
    'addresses': addresses.map((addr) => addr.toJson()).toList(), // ← ADRESLERİ EKLE
  };
}