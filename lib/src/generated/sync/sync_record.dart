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

abstract class SyncRecord
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SyncRecord._({
    required this.entityTable,
    required this.rowId,
    required this.action,
    required this.payload,
    required this.timestamp,
  });

  factory SyncRecord({
    required String entityTable,
    required String rowId,
    required String action,
    required String payload,
    required DateTime timestamp,
  }) = _SyncRecordImpl;

  factory SyncRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return SyncRecord(
      entityTable: jsonSerialization['entityTable'] as String,
      rowId: jsonSerialization['rowId'] as String,
      action: jsonSerialization['action'] as String,
      payload: jsonSerialization['payload'] as String,
      timestamp: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  String entityTable;

  String rowId;

  String action;

  String payload;

  DateTime timestamp;

  /// Returns a shallow copy of this [SyncRecord]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SyncRecord copyWith({
    String? entityTable,
    String? rowId,
    String? action,
    String? payload,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SyncRecord',
      'entityTable': entityTable,
      'rowId': rowId,
      'action': action,
      'payload': payload,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SyncRecord',
      'entityTable': entityTable,
      'rowId': rowId,
      'action': action,
      'payload': payload,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SyncRecordImpl extends SyncRecord {
  _SyncRecordImpl({
    required String entityTable,
    required String rowId,
    required String action,
    required String payload,
    required DateTime timestamp,
  }) : super._(
         entityTable: entityTable,
         rowId: rowId,
         action: action,
         payload: payload,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [SyncRecord]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SyncRecord copyWith({
    String? entityTable,
    String? rowId,
    String? action,
    String? payload,
    DateTime? timestamp,
  }) {
    return SyncRecord(
      entityTable: entityTable ?? this.entityTable,
      rowId: rowId ?? this.rowId,
      action: action ?? this.action,
      payload: payload ?? this.payload,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
