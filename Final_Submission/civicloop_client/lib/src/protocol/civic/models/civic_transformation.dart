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

abstract class CivicTransformationRow
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CivicTransformationRow._({
    this.id,
    required this.recordkey,
    required this.owner,
    required this.payload,
    required this.created,
  });

  factory CivicTransformationRow({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) = _CivicTransformationRowImpl;

  factory CivicTransformationRow.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CivicTransformationRow(
      id: jsonSerialization['id'] as int?,
      recordkey: jsonSerialization['recordkey'] as String,
      owner: jsonSerialization['owner'] as String,
      payload: jsonSerialization['payload'] as String,
      created: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['created'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String recordkey;

  String owner;

  String payload;

  DateTime created;

  /// Returns a shallow copy of this [CivicTransformationRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CivicTransformationRow copyWith({
    int? id,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CivicTransformationRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CivicTransformationRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CivicTransformationRowImpl extends CivicTransformationRow {
  _CivicTransformationRowImpl({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) : super._(
         id: id,
         recordkey: recordkey,
         owner: owner,
         payload: payload,
         created: created,
       );

  /// Returns a shallow copy of this [CivicTransformationRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CivicTransformationRow copyWith({
    Object? id = _Undefined,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  }) {
    return CivicTransformationRow(
      id: id is int? ? id : this.id,
      recordkey: recordkey ?? this.recordkey,
      owner: owner ?? this.owner,
      payload: payload ?? this.payload,
      created: created ?? this.created,
    );
  }
}
