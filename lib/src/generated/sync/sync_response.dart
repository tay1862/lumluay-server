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
import 'package:serverpod/serverpod.dart' as _i1;
import '../sync/sync_record.dart' as _i2;
import 'package:lumluay_server/src/generated/protocol.dart' as _i3;

abstract class SyncResponse
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SyncResponse._({
    required this.records,
    required this.serverTimestamp,
    bool? hasMore,
  }) : hasMore = hasMore ?? false;

  factory SyncResponse({
    required List<_i2.SyncRecord> records,
    required DateTime serverTimestamp,
    bool? hasMore,
  }) = _SyncResponseImpl;

  factory SyncResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return SyncResponse(
      records: _i3.Protocol().deserialize<List<_i2.SyncRecord>>(
        jsonSerialization['records'],
      ),
      serverTimestamp: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverTimestamp'],
      ),
      hasMore: jsonSerialization['hasMore'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
    );
  }

  List<_i2.SyncRecord> records;

  DateTime serverTimestamp;

  bool hasMore;

  /// Returns a shallow copy of this [SyncResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SyncResponse copyWith({
    List<_i2.SyncRecord>? records,
    DateTime? serverTimestamp,
    bool? hasMore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SyncResponse',
      'records': records.toJson(valueToJson: (v) => v.toJson()),
      'serverTimestamp': serverTimestamp.toJson(),
      'hasMore': hasMore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SyncResponse',
      'records': records.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'serverTimestamp': serverTimestamp.toJson(),
      'hasMore': hasMore,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SyncResponseImpl extends SyncResponse {
  _SyncResponseImpl({
    required List<_i2.SyncRecord> records,
    required DateTime serverTimestamp,
    bool? hasMore,
  }) : super._(
         records: records,
         serverTimestamp: serverTimestamp,
         hasMore: hasMore,
       );

  /// Returns a shallow copy of this [SyncResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SyncResponse copyWith({
    List<_i2.SyncRecord>? records,
    DateTime? serverTimestamp,
    bool? hasMore,
  }) {
    return SyncResponse(
      records: records ?? this.records.map((e0) => e0.copyWith()).toList(),
      serverTimestamp: serverTimestamp ?? this.serverTimestamp,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
