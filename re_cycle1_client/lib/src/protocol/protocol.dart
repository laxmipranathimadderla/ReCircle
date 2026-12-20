/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:re_cycle1_client/src/protocol/waste/dust_reading.dart'
    as _idf3jstp;
import 'package:re_cycle1_client/src/protocol/waste/marketplace.dart'
    as _iu7zzhqw;
import 'package:re_cycle1_client/src/protocol/waste/recycler.dart' as _inhcwnux;
import 'package:re_cycle1_client/src/protocol/waste/waste.dart' as _iy0bqscl;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'waste/admin_dashboard.dart' as _i8t9yk0y;
import 'waste/dust_reading.dart' as _ipcto8vx;
import 'waste/marketplace.dart' as _ibv4vb3t;
import 'waste/recycler.dart' as _ibd4arjb;
import 'waste/waste.dart' as _ic3u8zqt;
export 'greetings/greeting.dart';
export 'waste/admin_dashboard.dart';
export 'waste/dust_reading.dart';
export 'waste/marketplace.dart';
export 'waste/recycler.dart';
export 'waste/waste.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i8t9yk0y.AdminDashboard>,
          _isc.getType<_ipcto8vx.DustReading>,
          _isc.getType<_ibv4vb3t.Marketplace>,
          _isc.getType<_ibd4arjb.Recycler>,
          _isc.getType<_ic3u8zqt.Waste>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i8t9yk0y.AdminDashboard?>,
          _isc.getType<_ipcto8vx.DustReading?>,
          _isc.getType<_ibv4vb3t.Marketplace?>,
          _isc.getType<_ibd4arjb.Recycler?>,
          _isc.getType<_ic3u8zqt.Waste?>,
          _isc.getType<List<_idf3jstp.DustReading>>,
          _isc.getType<List<_iu7zzhqw.Marketplace>>,
          _isc.getType<List<_inhcwnux.Recycler>>,
          _isc.getType<List<_iy0bqscl.Waste>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'AdminDashboard',
          'DustReading',
          'Marketplace',
          'Recycler',
          'Waste',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i8t9yk0y.AdminDashboard) {
      return _i8t9yk0y.AdminDashboard.fromJson(data) as T;
    }
    if (t == _ipcto8vx.DustReading) {
      return _ipcto8vx.DustReading.fromJson(data) as T;
    }
    if (t == _ibv4vb3t.Marketplace) {
      return _ibv4vb3t.Marketplace.fromJson(data) as T;
    }
    if (t == _ibd4arjb.Recycler) {
      return _ibd4arjb.Recycler.fromJson(data) as T;
    }
    if (t == _ic3u8zqt.Waste) {
      return _ic3u8zqt.Waste.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8t9yk0y.AdminDashboard?>()) {
      return (data != null ? _i8t9yk0y.AdminDashboard.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipcto8vx.DustReading?>()) {
      return (data != null ? _ipcto8vx.DustReading.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibv4vb3t.Marketplace?>()) {
      return (data != null ? _ibv4vb3t.Marketplace.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibd4arjb.Recycler?>()) {
      return (data != null ? _ibd4arjb.Recycler.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ic3u8zqt.Waste?>()) {
      return (data != null ? _ic3u8zqt.Waste.fromJson(data) : null) as T;
    }
    if (t == List<_idf3jstp.DustReading>) {
      return (data as List)
              .map((e) => deserialize<_idf3jstp.DustReading>(e))
              .toList()
          as T;
    }
    if (t == List<_iu7zzhqw.Marketplace>) {
      return (data as List)
              .map((e) => deserialize<_iu7zzhqw.Marketplace>(e))
              .toList()
          as T;
    }
    if (t == List<_inhcwnux.Recycler>) {
      return (data as List)
              .map((e) => deserialize<_inhcwnux.Recycler>(e))
              .toList()
          as T;
    }
    if (t == List<_iy0bqscl.Waste>) {
      return (data as List).map((e) => deserialize<_iy0bqscl.Waste>(e)).toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _i8t9yk0y.AdminDashboard => 'AdminDashboard',
      _ipcto8vx.DustReading => 'DustReading',
      _ibv4vb3t.Marketplace => 'Marketplace',
      _ibd4arjb.Recycler => 'Recycler',
      _ic3u8zqt.Waste => 'Waste',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('re_cycle1.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i8t9yk0y.AdminDashboard():
        return 'AdminDashboard';
      case _ipcto8vx.DustReading():
        return 'DustReading';
      case _ibv4vb3t.Marketplace():
        return 'Marketplace';
      case _ibd4arjb.Recycler():
        return 'Recycler';
      case _ic3u8zqt.Waste():
        return 'Waste';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'AdminDashboard') {
      return deserialize<_i8t9yk0y.AdminDashboard>(data['data']);
    }
    if (dataClassName == 'DustReading') {
      return deserialize<_ipcto8vx.DustReading>(data['data']);
    }
    if (dataClassName == 'Marketplace') {
      return deserialize<_ibv4vb3t.Marketplace>(data['data']);
    }
    if (dataClassName == 'Recycler') {
      return deserialize<_ibd4arjb.Recycler>(data['data']);
    }
    if (dataClassName == 'Waste') {
      return deserialize<_ic3u8zqt.Waste>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('re_cycle1', this);
    _iacc.Protocol().registerHostProtocol('re_cycle1', this);
  }

  @override
  String getModuleName() => 're_cycle1';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
