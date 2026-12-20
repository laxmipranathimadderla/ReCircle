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

abstract class Waste
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Waste._({
    this.id,
    required this.siteName,
    required this.wasteType,
    required this.quantity,
    required this.unit,
    this.description,
    this.imageUrl,
    String? status,
    this.uploadedBy,
    DateTime? createdAt,
  }) : status = status ?? 'pending',
       createdAt = createdAt ?? DateTime.now();

  factory Waste({
    int? id,
    required String siteName,
    required String wasteType,
    required double quantity,
    required String unit,
    String? description,
    String? imageUrl,
    String? status,
    String? uploadedBy,
    DateTime? createdAt,
  }) = _WasteImpl;

  factory Waste.fromJson(Map<String, dynamic> jsonSerialization) {
    return Waste(
      id: jsonSerialization['id'] as int?,
      siteName: jsonSerialization['siteName'] as String,
      wasteType: jsonSerialization['wasteType'] as String,
      quantity: (jsonSerialization['quantity'] as num).toDouble(),
      unit: jsonSerialization['unit'] as String,
      description: jsonSerialization['description'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: jsonSerialization['status'] as String?,
      uploadedBy: jsonSerialization['uploadedBy'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String siteName;

  String wasteType;

  double quantity;

  String unit;

  String? description;

  String? imageUrl;

  String status;

  String? uploadedBy;

  DateTime createdAt;

  /// Returns a shallow copy of this [Waste]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Waste copyWith({
    int? id,
    String? siteName,
    String? wasteType,
    double? quantity,
    String? unit,
    String? description,
    String? imageUrl,
    String? status,
    String? uploadedBy,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Waste',
      if (id != null) 'id': id,
      'siteName': siteName,
      'wasteType': wasteType,
      'quantity': quantity,
      'unit': unit,
      if (description != null) 'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status,
      if (uploadedBy != null) 'uploadedBy': uploadedBy,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Waste',
      if (id != null) 'id': id,
      'siteName': siteName,
      'wasteType': wasteType,
      'quantity': quantity,
      'unit': unit,
      if (description != null) 'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status,
      if (uploadedBy != null) 'uploadedBy': uploadedBy,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WasteImpl extends Waste {
  _WasteImpl({
    int? id,
    required String siteName,
    required String wasteType,
    required double quantity,
    required String unit,
    String? description,
    String? imageUrl,
    String? status,
    String? uploadedBy,
    DateTime? createdAt,
  }) : super._(
         id: id,
         siteName: siteName,
         wasteType: wasteType,
         quantity: quantity,
         unit: unit,
         description: description,
         imageUrl: imageUrl,
         status: status,
         uploadedBy: uploadedBy,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Waste]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Waste copyWith({
    Object? id = _Undefined,
    String? siteName,
    String? wasteType,
    double? quantity,
    String? unit,
    Object? description = _Undefined,
    Object? imageUrl = _Undefined,
    String? status,
    Object? uploadedBy = _Undefined,
    DateTime? createdAt,
  }) {
    return Waste(
      id: id is int? ? id : this.id,
      siteName: siteName ?? this.siteName,
      wasteType: wasteType ?? this.wasteType,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      description: description is String? ? description : this.description,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      status: status ?? this.status,
      uploadedBy: uploadedBy is String? ? uploadedBy : this.uploadedBy,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
