/// ===========================================
/// User Model
/// ===========================================
/// Model untuk data User dari API.
///
/// Contoh implementasi model dengan:
/// - JSON serialization (fromJson, toJson)
/// - copyWith untuk immutability
/// - toString untuk debugging

/// UserModel - Representasi data user
///
/// Class ini merepresentasikan struktur data user dari API.
/// Menggunakan pattern factory constructor untuk parsing JSON.
///
/// Contoh penggunaan:
/// ```dart
/// // Dari JSON
/// final user = UserModel.fromJson(jsonData);
///
/// // Ke JSON
/// final json = user.toJson();
///
/// // Copy dengan modifikasi
/// final updatedUser = user.copyWith(name: 'New Name');
/// ```
class UserModel {
  final int? id;
  final String? name;
  final String? username;
  final String? email;
  final String? phone;
  final String? website;
  final AddressModel? address;
  final CompanyModel? company;

  UserModel({
    this.id,
    this.name,
    this.username,
    this.email,
    this.phone,
    this.website,
    this.address,
    this.company,
  });

  /// Factory constructor untuk parsing JSON ke UserModel
  ///
  /// [json] - Map berisi data user dari API response
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      website: json['website'] as String?,
      address: json['address'] != null
          ? AddressModel.fromJson(json['address'] as Map<String, dynamic>)
          : null,
      company: json['company'] != null
          ? CompanyModel.fromJson(json['company'] as Map<String, dynamic>)
          : null,
    );
  }

  /// Convert UserModel ke Map untuk API request atau storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'email': email,
      'phone': phone,
      'website': website,
      'address': address?.toJson(),
      'company': company?.toJson(),
    };
  }

  /// CopyWith - Membuat copy dengan perubahan tertentu
  ///
  /// Berguna untuk immutable state management
  UserModel copyWith({
    int? id,
    String? name,
    String? username,
    String? email,
    String? phone,
    String? website,
    AddressModel? address,
    CompanyModel? company,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      address: address ?? this.address,
      company: company ?? this.company,
    );
  }

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email)';
  }
}

/// AddressModel - Nested model untuk alamat user
class AddressModel {
  final String? street;
  final String? suite;
  final String? city;
  final String? zipcode;
  final GeoModel? geo;

  AddressModel({this.street, this.suite, this.city, this.zipcode, this.geo});

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      street: json['street'] as String?,
      suite: json['suite'] as String?,
      city: json['city'] as String?,
      zipcode: json['zipcode'] as String?,
      geo: json['geo'] != null
          ? GeoModel.fromJson(json['geo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'street': street,
      'suite': suite,
      'city': city,
      'zipcode': zipcode,
      'geo': geo?.toJson(),
    };
  }

  /// Alamat lengkap dalam satu string
  String get fullAddress => '$street, $suite, $city $zipcode';
}

/// GeoModel - Nested model untuk koordinat geografis
class GeoModel {
  final String? lat;
  final String? lng;

  GeoModel({this.lat, this.lng});

  factory GeoModel.fromJson(Map<String, dynamic> json) {
    return GeoModel(lat: json['lat'] as String?, lng: json['lng'] as String?);
  }

  Map<String, dynamic> toJson() {
    return {'lat': lat, 'lng': lng};
  }
}

/// CompanyModel - Nested model untuk data company user
class CompanyModel {
  final String? name;
  final String? catchPhrase;
  final String? bs;

  CompanyModel({this.name, this.catchPhrase, this.bs});

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      name: json['name'] as String?,
      catchPhrase: json['catchPhrase'] as String?,
      bs: json['bs'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'catchPhrase': catchPhrase, 'bs': bs};
  }
}
