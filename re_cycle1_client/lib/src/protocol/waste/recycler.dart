/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Recycler
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Recycler._({
    this.id,
    required this.organizationName,
    required this.contactPerson,
    required this.email,
    required this.phone,
    required this.address,
    required this.organizationType,
    bool? isVerified,
    DateTime? createdAt,
  }) : isVerified = isVerified ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Recycler({
    int? id,
    required String organizationName,
    required String contactPerson,
    required String email,
    required String phone,
    required String address,
    required String organizationType,
    bool? isVerified,
    DateTime? createdAt,
  }) = _RecyclerImpl;

  factory Recycler.fromJson(Map<String, dynamic> jsonSerialization) {
    return Recycler(
      id: jsonSerialization['id'] as int?,
      organizationName: jsonSerialization['organizationName'] as String,
      contactPerson: jsonSerialization['contactPerson'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      address: jsonSerialization['address'] as String,
      organizationType: jsonSerialization['organizationType'] as String,
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String organizationName;

  String contactPerson;

  String email;

  String phone;

  String address;

  String organizationType;

  bool isVerified;

  DateTime createdAt;

  /// Returns a shallow copy of this [Recycler]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Recycler copyWith({
    int? id,
    String? organizationName,
    String? contactPerson,
    String? email,
    String? phone,
    String? address,
    String? organizationType,
    bool? isVerified,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Recycler',
      if (id != null) 'id': id,
      'organizationName': organizationName,
      'contactPerson': contactPerson,
      'email': email,
      'phone': phone,
      'address': address,
      'organizationType': organizationType,
      'isVerified': isVerified,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Recycler',
      if (id != null) 'id': id,
      'organizationName': organizationName,
      'contactPerson': contactPerson,
      'email': email,
      'phone': phone,
      'address': address,
      'organizationType': organizationType,
      'isVerified': isVerified,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecyclerImpl extends Recycler {
  _RecyclerImpl({
    int? id,
    required String organizationName,
    required String contactPerson,
    required String email,
    required String phone,
    required String address,
    required String organizationType,
    bool? isVerified,
    DateTime? createdAt,
  }) : super._(
         id: id,
         organizationName: organizationName,
         contactPerson: contactPerson,
         email: email,
         phone: phone,
         address: address,
         organizationType: organizationType,
         isVerified: isVerified,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Recycler]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Recycler copyWith({
    Object? id = _Undefined,
    String? organizationName,
    String? contactPerson,
    String? email,
    String? phone,
    String? address,
    String? organizationType,
    bool? isVerified,
    DateTime? createdAt,
  }) {
    return Recycler(
      id: id is int? ? id : this.id,
      organizationName: organizationName ?? this.organizationName,
      contactPerson: contactPerson ?? this.contactPerson,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      organizationType: organizationType ?? this.organizationType,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
