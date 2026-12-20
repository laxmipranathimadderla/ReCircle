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

abstract class DustReading
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DustReading._({
    this.id,
    required this.siteName,
    required this.pm25,
    required this.pm10,
    required this.temperature,
    required this.humidity,
    required this.airQualityStatus,
    DateTime? recordedAt,
  }) : recordedAt = recordedAt ?? DateTime.now();

  factory DustReading({
    int? id,
    required String siteName,
    required double pm25,
    required double pm10,
    required double temperature,
    required double humidity,
    required String airQualityStatus,
    DateTime? recordedAt,
  }) = _DustReadingImpl;

  factory DustReading.fromJson(Map<String, dynamic> jsonSerialization) {
    return DustReading(
      id: jsonSerialization['id'] as int?,
      siteName: jsonSerialization['siteName'] as String,
      pm25: (jsonSerialization['pm25'] as num).toDouble(),
      pm10: (jsonSerialization['pm10'] as num).toDouble(),
      temperature: (jsonSerialization['temperature'] as num).toDouble(),
      humidity: (jsonSerialization['humidity'] as num).toDouble(),
      airQualityStatus: jsonSerialization['airQualityStatus'] as String,
      recordedAt: jsonSerialization['recordedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['recordedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String siteName;

  double pm25;

  double pm10;

  double temperature;

  double humidity;

  String airQualityStatus;

  DateTime recordedAt;

  /// Returns a shallow copy of this [DustReading]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DustReading copyWith({
    int? id,
    String? siteName,
    double? pm25,
    double? pm10,
    double? temperature,
    double? humidity,
    String? airQualityStatus,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DustReading',
      if (id != null) 'id': id,
      'siteName': siteName,
      'pm25': pm25,
      'pm10': pm10,
      'temperature': temperature,
      'humidity': humidity,
      'airQualityStatus': airQualityStatus,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DustReading',
      if (id != null) 'id': id,
      'siteName': siteName,
      'pm25': pm25,
      'pm10': pm10,
      'temperature': temperature,
      'humidity': humidity,
      'airQualityStatus': airQualityStatus,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DustReadingImpl extends DustReading {
  _DustReadingImpl({
    int? id,
    required String siteName,
    required double pm25,
    required double pm10,
    required double temperature,
    required double humidity,
    required String airQualityStatus,
    DateTime? recordedAt,
  }) : super._(
         id: id,
         siteName: siteName,
         pm25: pm25,
         pm10: pm10,
         temperature: temperature,
         humidity: humidity,
         airQualityStatus: airQualityStatus,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [DustReading]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DustReading copyWith({
    Object? id = _Undefined,
    String? siteName,
    double? pm25,
    double? pm10,
    double? temperature,
    double? humidity,
    String? airQualityStatus,
    DateTime? recordedAt,
  }) {
    return DustReading(
      id: id is int? ? id : this.id,
      siteName: siteName ?? this.siteName,
      pm25: pm25 ?? this.pm25,
      pm10: pm10 ?? this.pm10,
      temperature: temperature ?? this.temperature,
      humidity: humidity ?? this.humidity,
      airQualityStatus: airQualityStatus ?? this.airQualityStatus,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}
