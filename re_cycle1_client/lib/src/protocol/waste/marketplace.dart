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

abstract class Marketplace
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Marketplace._({
    this.id,
    required this.wasteId,
    required this.sellerId,
    this.buyerId,
    required this.price,
    this.description,
    String? status,
    DateTime? createdAt,
  }) : status = status ?? 'available',
       createdAt = createdAt ?? DateTime.now();

  factory Marketplace({
    int? id,
    required int wasteId,
    required String sellerId,
    String? buyerId,
    required double price,
    String? description,
    String? status,
    DateTime? createdAt,
  }) = _MarketplaceImpl;

  factory Marketplace.fromJson(Map<String, dynamic> jsonSerialization) {
    return Marketplace(
      id: jsonSerialization['id'] as int?,
      wasteId: jsonSerialization['wasteId'] as int,
      sellerId: jsonSerialization['sellerId'] as String,
      buyerId: jsonSerialization['buyerId'] as String?,
      price: (jsonSerialization['price'] as num).toDouble(),
      description: jsonSerialization['description'] as String?,
      status: jsonSerialization['status'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int wasteId;

  String sellerId;

  String? buyerId;

  double price;

  String? description;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [Marketplace]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Marketplace copyWith({
    int? id,
    int? wasteId,
    String? sellerId,
    String? buyerId,
    double? price,
    String? description,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Marketplace',
      if (id != null) 'id': id,
      'wasteId': wasteId,
      'sellerId': sellerId,
      if (buyerId != null) 'buyerId': buyerId,
      'price': price,
      if (description != null) 'description': description,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Marketplace',
      if (id != null) 'id': id,
      'wasteId': wasteId,
      'sellerId': sellerId,
      if (buyerId != null) 'buyerId': buyerId,
      'price': price,
      if (description != null) 'description': description,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MarketplaceImpl extends Marketplace {
  _MarketplaceImpl({
    int? id,
    required int wasteId,
    required String sellerId,
    String? buyerId,
    required double price,
    String? description,
    String? status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         wasteId: wasteId,
         sellerId: sellerId,
         buyerId: buyerId,
         price: price,
         description: description,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Marketplace]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Marketplace copyWith({
    Object? id = _Undefined,
    int? wasteId,
    String? sellerId,
    Object? buyerId = _Undefined,
    double? price,
    Object? description = _Undefined,
    String? status,
    DateTime? createdAt,
  }) {
    return Marketplace(
      id: id is int? ? id : this.id,
      wasteId: wasteId ?? this.wasteId,
      sellerId: sellerId ?? this.sellerId,
      buyerId: buyerId is String? ? buyerId : this.buyerId,
      price: price ?? this.price,
      description: description is String? ? description : this.description,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
