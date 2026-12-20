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

abstract class AdminDashboard
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminDashboard._({
    this.id,
    int? totalWasteReports,
    int? totalMarketplaceListings,
    int? totalRecyclers,
    int? totalDustReadings,
    DateTime? lastUpdated,
  }) : totalWasteReports = totalWasteReports ?? 0,
       totalMarketplaceListings = totalMarketplaceListings ?? 0,
       totalRecyclers = totalRecyclers ?? 0,
       totalDustReadings = totalDustReadings ?? 0,
       lastUpdated = lastUpdated ?? DateTime.now();

  factory AdminDashboard({
    int? id,
    int? totalWasteReports,
    int? totalMarketplaceListings,
    int? totalRecyclers,
    int? totalDustReadings,
    DateTime? lastUpdated,
  }) = _AdminDashboardImpl;

  factory AdminDashboard.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminDashboard(
      id: jsonSerialization['id'] as int?,
      totalWasteReports: jsonSerialization['totalWasteReports'] as int?,
      totalMarketplaceListings:
          jsonSerialization['totalMarketplaceListings'] as int?,
      totalRecyclers: jsonSerialization['totalRecyclers'] as int?,
      totalDustReadings: jsonSerialization['totalDustReadings'] as int?,
      lastUpdated: jsonSerialization['lastUpdated'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastUpdated'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int totalWasteReports;

  int totalMarketplaceListings;

  int totalRecyclers;

  int totalDustReadings;

  DateTime lastUpdated;

  /// Returns a shallow copy of this [AdminDashboard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminDashboard copyWith({
    int? id,
    int? totalWasteReports,
    int? totalMarketplaceListings,
    int? totalRecyclers,
    int? totalDustReadings,
    DateTime? lastUpdated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminDashboard',
      if (id != null) 'id': id,
      'totalWasteReports': totalWasteReports,
      'totalMarketplaceListings': totalMarketplaceListings,
      'totalRecyclers': totalRecyclers,
      'totalDustReadings': totalDustReadings,
      'lastUpdated': lastUpdated.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminDashboard',
      if (id != null) 'id': id,
      'totalWasteReports': totalWasteReports,
      'totalMarketplaceListings': totalMarketplaceListings,
      'totalRecyclers': totalRecyclers,
      'totalDustReadings': totalDustReadings,
      'lastUpdated': lastUpdated.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AdminDashboardImpl extends AdminDashboard {
  _AdminDashboardImpl({
    int? id,
    int? totalWasteReports,
    int? totalMarketplaceListings,
    int? totalRecyclers,
    int? totalDustReadings,
    DateTime? lastUpdated,
  }) : super._(
         id: id,
         totalWasteReports: totalWasteReports,
         totalMarketplaceListings: totalMarketplaceListings,
         totalRecyclers: totalRecyclers,
         totalDustReadings: totalDustReadings,
         lastUpdated: lastUpdated,
       );

  /// Returns a shallow copy of this [AdminDashboard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminDashboard copyWith({
    Object? id = _Undefined,
    int? totalWasteReports,
    int? totalMarketplaceListings,
    int? totalRecyclers,
    int? totalDustReadings,
    DateTime? lastUpdated,
  }) {
    return AdminDashboard(
      id: id is int? ? id : this.id,
      totalWasteReports: totalWasteReports ?? this.totalWasteReports,
      totalMarketplaceListings:
          totalMarketplaceListings ?? this.totalMarketplaceListings,
      totalRecyclers: totalRecyclers ?? this.totalRecyclers,
      totalDustReadings: totalDustReadings ?? this.totalDustReadings,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}
