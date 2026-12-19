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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'civic/models/civic_adoption.dart' as _i9fixq5r;
import 'civic/models/civic_authority.dart' as _iwzxmxip;
import 'civic/models/civic_complaint.dart' as _ij5e51rr;
import 'civic/models/civic_confirmation.dart' as _ica9is7i;
import 'civic/models/civic_event.dart' as _iowh21dv;
import 'civic/models/civic_evidence.dart' as _iss7c8q2;
import 'civic/models/civic_exchange.dart' as _iu07ht0n;
import 'civic/models/civic_group.dart' as _isrplstw;
import 'civic/models/civic_history.dart' as _irg680sg;
import 'civic/models/civic_impact.dart' as _i64n311s;
import 'civic/models/civic_notification.dart' as _i26pl3cp;
import 'civic/models/civic_poi.dart' as _ivmi9lhg;
import 'civic/models/civic_points.dart' as _ilo5cri9;
import 'civic/models/civic_quest.dart' as _il2eo182;
import 'civic/models/civic_rate_limit.dart' as _iwme79cx;
import 'civic/models/civic_redemption.dart' as _io79ubi7;
import 'civic/models/civic_session.dart' as _i2hg5p5x;
import 'civic/models/civic_transformation.dart' as _ix9491hw;
import 'civic/models/civic_user.dart' as _izo5gxe7;
import 'civic/models/civic_volunteer.dart' as _i63ok257;
import 'civic/models/civic_waste_scan.dart' as _ikaefnp8;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'civic/models/civic_adoption.dart';
export 'civic/models/civic_authority.dart';
export 'civic/models/civic_complaint.dart';
export 'civic/models/civic_confirmation.dart';
export 'civic/models/civic_event.dart';
export 'civic/models/civic_evidence.dart';
export 'civic/models/civic_exchange.dart';
export 'civic/models/civic_group.dart';
export 'civic/models/civic_history.dart';
export 'civic/models/civic_impact.dart';
export 'civic/models/civic_notification.dart';
export 'civic/models/civic_poi.dart';
export 'civic/models/civic_points.dart';
export 'civic/models/civic_quest.dart';
export 'civic/models/civic_rate_limit.dart';
export 'civic/models/civic_redemption.dart';
export 'civic/models/civic_session.dart';
export 'civic/models/civic_transformation.dart';
export 'civic/models/civic_user.dart';
export 'civic/models/civic_volunteer.dart';
export 'civic/models/civic_waste_scan.dart';
export 'greetings/greeting.dart';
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
          _isc.getType<_i9fixq5r.CivicAdoptionRow>,
          _isc.getType<_iwzxmxip.CivicAuthorityRow>,
          _isc.getType<_ij5e51rr.CivicComplaintRow>,
          _isc.getType<_ica9is7i.CivicConfirmationRow>,
          _isc.getType<_iowh21dv.CivicEventRow>,
          _isc.getType<_iss7c8q2.CivicEvidenceRow>,
          _isc.getType<_iu07ht0n.CivicExchangeRow>,
          _isc.getType<_isrplstw.CivicGroupRow>,
          _isc.getType<_irg680sg.CivicHistoryRow>,
          _isc.getType<_i64n311s.CivicImpactRow>,
          _isc.getType<_i26pl3cp.CivicNotificationRow>,
          _isc.getType<_ivmi9lhg.CivicPoiRow>,
          _isc.getType<_ilo5cri9.CivicPointsRow>,
          _isc.getType<_il2eo182.CivicQuestRow>,
          _isc.getType<_iwme79cx.CivicRateLimitRow>,
          _isc.getType<_io79ubi7.CivicRedemptionRow>,
          _isc.getType<_i2hg5p5x.CivicSessionRow>,
          _isc.getType<_ix9491hw.CivicTransformationRow>,
          _isc.getType<_izo5gxe7.CivicUserRow>,
          _isc.getType<_i63ok257.CivicVolunteerRow>,
          _isc.getType<_ikaefnp8.CivicWasteScanRow>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i9fixq5r.CivicAdoptionRow?>,
          _isc.getType<_iwzxmxip.CivicAuthorityRow?>,
          _isc.getType<_ij5e51rr.CivicComplaintRow?>,
          _isc.getType<_ica9is7i.CivicConfirmationRow?>,
          _isc.getType<_iowh21dv.CivicEventRow?>,
          _isc.getType<_iss7c8q2.CivicEvidenceRow?>,
          _isc.getType<_iu07ht0n.CivicExchangeRow?>,
          _isc.getType<_isrplstw.CivicGroupRow?>,
          _isc.getType<_irg680sg.CivicHistoryRow?>,
          _isc.getType<_i64n311s.CivicImpactRow?>,
          _isc.getType<_i26pl3cp.CivicNotificationRow?>,
          _isc.getType<_ivmi9lhg.CivicPoiRow?>,
          _isc.getType<_ilo5cri9.CivicPointsRow?>,
          _isc.getType<_il2eo182.CivicQuestRow?>,
          _isc.getType<_iwme79cx.CivicRateLimitRow?>,
          _isc.getType<_io79ubi7.CivicRedemptionRow?>,
          _isc.getType<_i2hg5p5x.CivicSessionRow?>,
          _isc.getType<_ix9491hw.CivicTransformationRow?>,
          _isc.getType<_izo5gxe7.CivicUserRow?>,
          _isc.getType<_i63ok257.CivicVolunteerRow?>,
          _isc.getType<_ikaefnp8.CivicWasteScanRow?>,
          _isc.getType<_izw8z7ou.Greeting?>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'CivicAdoptionRow',
          'CivicAuthorityRow',
          'CivicComplaintRow',
          'CivicConfirmationRow',
          'CivicEventRow',
          'CivicEvidenceRow',
          'CivicExchangeRow',
          'CivicGroupRow',
          'CivicHistoryRow',
          'CivicImpactRow',
          'CivicNotificationRow',
          'CivicPoiRow',
          'CivicPointsRow',
          'CivicQuestRow',
          'CivicRateLimitRow',
          'CivicRedemptionRow',
          'CivicSessionRow',
          'CivicTransformationRow',
          'CivicUserRow',
          'CivicVolunteerRow',
          'CivicWasteScanRow',
          'Greeting',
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

    if (t == _i9fixq5r.CivicAdoptionRow) {
      return _i9fixq5r.CivicAdoptionRow.fromJson(data) as T;
    }
    if (t == _iwzxmxip.CivicAuthorityRow) {
      return _iwzxmxip.CivicAuthorityRow.fromJson(data) as T;
    }
    if (t == _ij5e51rr.CivicComplaintRow) {
      return _ij5e51rr.CivicComplaintRow.fromJson(data) as T;
    }
    if (t == _ica9is7i.CivicConfirmationRow) {
      return _ica9is7i.CivicConfirmationRow.fromJson(data) as T;
    }
    if (t == _iowh21dv.CivicEventRow) {
      return _iowh21dv.CivicEventRow.fromJson(data) as T;
    }
    if (t == _iss7c8q2.CivicEvidenceRow) {
      return _iss7c8q2.CivicEvidenceRow.fromJson(data) as T;
    }
    if (t == _iu07ht0n.CivicExchangeRow) {
      return _iu07ht0n.CivicExchangeRow.fromJson(data) as T;
    }
    if (t == _isrplstw.CivicGroupRow) {
      return _isrplstw.CivicGroupRow.fromJson(data) as T;
    }
    if (t == _irg680sg.CivicHistoryRow) {
      return _irg680sg.CivicHistoryRow.fromJson(data) as T;
    }
    if (t == _i64n311s.CivicImpactRow) {
      return _i64n311s.CivicImpactRow.fromJson(data) as T;
    }
    if (t == _i26pl3cp.CivicNotificationRow) {
      return _i26pl3cp.CivicNotificationRow.fromJson(data) as T;
    }
    if (t == _ivmi9lhg.CivicPoiRow) {
      return _ivmi9lhg.CivicPoiRow.fromJson(data) as T;
    }
    if (t == _ilo5cri9.CivicPointsRow) {
      return _ilo5cri9.CivicPointsRow.fromJson(data) as T;
    }
    if (t == _il2eo182.CivicQuestRow) {
      return _il2eo182.CivicQuestRow.fromJson(data) as T;
    }
    if (t == _iwme79cx.CivicRateLimitRow) {
      return _iwme79cx.CivicRateLimitRow.fromJson(data) as T;
    }
    if (t == _io79ubi7.CivicRedemptionRow) {
      return _io79ubi7.CivicRedemptionRow.fromJson(data) as T;
    }
    if (t == _i2hg5p5x.CivicSessionRow) {
      return _i2hg5p5x.CivicSessionRow.fromJson(data) as T;
    }
    if (t == _ix9491hw.CivicTransformationRow) {
      return _ix9491hw.CivicTransformationRow.fromJson(data) as T;
    }
    if (t == _izo5gxe7.CivicUserRow) {
      return _izo5gxe7.CivicUserRow.fromJson(data) as T;
    }
    if (t == _i63ok257.CivicVolunteerRow) {
      return _i63ok257.CivicVolunteerRow.fromJson(data) as T;
    }
    if (t == _ikaefnp8.CivicWasteScanRow) {
      return _ikaefnp8.CivicWasteScanRow.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _isc.getType<_i9fixq5r.CivicAdoptionRow?>()) {
      return (data != null ? _i9fixq5r.CivicAdoptionRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwzxmxip.CivicAuthorityRow?>()) {
      return (data != null ? _iwzxmxip.CivicAuthorityRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ij5e51rr.CivicComplaintRow?>()) {
      return (data != null ? _ij5e51rr.CivicComplaintRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ica9is7i.CivicConfirmationRow?>()) {
      return (data != null
              ? _ica9is7i.CivicConfirmationRow.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iowh21dv.CivicEventRow?>()) {
      return (data != null ? _iowh21dv.CivicEventRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iss7c8q2.CivicEvidenceRow?>()) {
      return (data != null ? _iss7c8q2.CivicEvidenceRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iu07ht0n.CivicExchangeRow?>()) {
      return (data != null ? _iu07ht0n.CivicExchangeRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isrplstw.CivicGroupRow?>()) {
      return (data != null ? _isrplstw.CivicGroupRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_irg680sg.CivicHistoryRow?>()) {
      return (data != null ? _irg680sg.CivicHistoryRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i64n311s.CivicImpactRow?>()) {
      return (data != null ? _i64n311s.CivicImpactRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i26pl3cp.CivicNotificationRow?>()) {
      return (data != null
              ? _i26pl3cp.CivicNotificationRow.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ivmi9lhg.CivicPoiRow?>()) {
      return (data != null ? _ivmi9lhg.CivicPoiRow.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilo5cri9.CivicPointsRow?>()) {
      return (data != null ? _ilo5cri9.CivicPointsRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_il2eo182.CivicQuestRow?>()) {
      return (data != null ? _il2eo182.CivicQuestRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwme79cx.CivicRateLimitRow?>()) {
      return (data != null ? _iwme79cx.CivicRateLimitRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_io79ubi7.CivicRedemptionRow?>()) {
      return (data != null ? _io79ubi7.CivicRedemptionRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2hg5p5x.CivicSessionRow?>()) {
      return (data != null ? _i2hg5p5x.CivicSessionRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ix9491hw.CivicTransformationRow?>()) {
      return (data != null
              ? _ix9491hw.CivicTransformationRow.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izo5gxe7.CivicUserRow?>()) {
      return (data != null ? _izo5gxe7.CivicUserRow.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i63ok257.CivicVolunteerRow?>()) {
      return (data != null ? _i63ok257.CivicVolunteerRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikaefnp8.CivicWasteScanRow?>()) {
      return (data != null ? _ikaefnp8.CivicWasteScanRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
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
      _i9fixq5r.CivicAdoptionRow => 'CivicAdoptionRow',
      _iwzxmxip.CivicAuthorityRow => 'CivicAuthorityRow',
      _ij5e51rr.CivicComplaintRow => 'CivicComplaintRow',
      _ica9is7i.CivicConfirmationRow => 'CivicConfirmationRow',
      _iowh21dv.CivicEventRow => 'CivicEventRow',
      _iss7c8q2.CivicEvidenceRow => 'CivicEvidenceRow',
      _iu07ht0n.CivicExchangeRow => 'CivicExchangeRow',
      _isrplstw.CivicGroupRow => 'CivicGroupRow',
      _irg680sg.CivicHistoryRow => 'CivicHistoryRow',
      _i64n311s.CivicImpactRow => 'CivicImpactRow',
      _i26pl3cp.CivicNotificationRow => 'CivicNotificationRow',
      _ivmi9lhg.CivicPoiRow => 'CivicPoiRow',
      _ilo5cri9.CivicPointsRow => 'CivicPointsRow',
      _il2eo182.CivicQuestRow => 'CivicQuestRow',
      _iwme79cx.CivicRateLimitRow => 'CivicRateLimitRow',
      _io79ubi7.CivicRedemptionRow => 'CivicRedemptionRow',
      _i2hg5p5x.CivicSessionRow => 'CivicSessionRow',
      _ix9491hw.CivicTransformationRow => 'CivicTransformationRow',
      _izo5gxe7.CivicUserRow => 'CivicUserRow',
      _i63ok257.CivicVolunteerRow => 'CivicVolunteerRow',
      _ikaefnp8.CivicWasteScanRow => 'CivicWasteScanRow',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('civicloop.', '');
    }

    switch (data) {
      case _i9fixq5r.CivicAdoptionRow():
        return 'CivicAdoptionRow';
      case _iwzxmxip.CivicAuthorityRow():
        return 'CivicAuthorityRow';
      case _ij5e51rr.CivicComplaintRow():
        return 'CivicComplaintRow';
      case _ica9is7i.CivicConfirmationRow():
        return 'CivicConfirmationRow';
      case _iowh21dv.CivicEventRow():
        return 'CivicEventRow';
      case _iss7c8q2.CivicEvidenceRow():
        return 'CivicEvidenceRow';
      case _iu07ht0n.CivicExchangeRow():
        return 'CivicExchangeRow';
      case _isrplstw.CivicGroupRow():
        return 'CivicGroupRow';
      case _irg680sg.CivicHistoryRow():
        return 'CivicHistoryRow';
      case _i64n311s.CivicImpactRow():
        return 'CivicImpactRow';
      case _i26pl3cp.CivicNotificationRow():
        return 'CivicNotificationRow';
      case _ivmi9lhg.CivicPoiRow():
        return 'CivicPoiRow';
      case _ilo5cri9.CivicPointsRow():
        return 'CivicPointsRow';
      case _il2eo182.CivicQuestRow():
        return 'CivicQuestRow';
      case _iwme79cx.CivicRateLimitRow():
        return 'CivicRateLimitRow';
      case _io79ubi7.CivicRedemptionRow():
        return 'CivicRedemptionRow';
      case _i2hg5p5x.CivicSessionRow():
        return 'CivicSessionRow';
      case _ix9491hw.CivicTransformationRow():
        return 'CivicTransformationRow';
      case _izo5gxe7.CivicUserRow():
        return 'CivicUserRow';
      case _i63ok257.CivicVolunteerRow():
        return 'CivicVolunteerRow';
      case _ikaefnp8.CivicWasteScanRow():
        return 'CivicWasteScanRow';
      case _izw8z7ou.Greeting():
        return 'Greeting';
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
    if (dataClassName == 'CivicAdoptionRow') {
      return deserialize<_i9fixq5r.CivicAdoptionRow>(data['data']);
    }
    if (dataClassName == 'CivicAuthorityRow') {
      return deserialize<_iwzxmxip.CivicAuthorityRow>(data['data']);
    }
    if (dataClassName == 'CivicComplaintRow') {
      return deserialize<_ij5e51rr.CivicComplaintRow>(data['data']);
    }
    if (dataClassName == 'CivicConfirmationRow') {
      return deserialize<_ica9is7i.CivicConfirmationRow>(data['data']);
    }
    if (dataClassName == 'CivicEventRow') {
      return deserialize<_iowh21dv.CivicEventRow>(data['data']);
    }
    if (dataClassName == 'CivicEvidenceRow') {
      return deserialize<_iss7c8q2.CivicEvidenceRow>(data['data']);
    }
    if (dataClassName == 'CivicExchangeRow') {
      return deserialize<_iu07ht0n.CivicExchangeRow>(data['data']);
    }
    if (dataClassName == 'CivicGroupRow') {
      return deserialize<_isrplstw.CivicGroupRow>(data['data']);
    }
    if (dataClassName == 'CivicHistoryRow') {
      return deserialize<_irg680sg.CivicHistoryRow>(data['data']);
    }
    if (dataClassName == 'CivicImpactRow') {
      return deserialize<_i64n311s.CivicImpactRow>(data['data']);
    }
    if (dataClassName == 'CivicNotificationRow') {
      return deserialize<_i26pl3cp.CivicNotificationRow>(data['data']);
    }
    if (dataClassName == 'CivicPoiRow') {
      return deserialize<_ivmi9lhg.CivicPoiRow>(data['data']);
    }
    if (dataClassName == 'CivicPointsRow') {
      return deserialize<_ilo5cri9.CivicPointsRow>(data['data']);
    }
    if (dataClassName == 'CivicQuestRow') {
      return deserialize<_il2eo182.CivicQuestRow>(data['data']);
    }
    if (dataClassName == 'CivicRateLimitRow') {
      return deserialize<_iwme79cx.CivicRateLimitRow>(data['data']);
    }
    if (dataClassName == 'CivicRedemptionRow') {
      return deserialize<_io79ubi7.CivicRedemptionRow>(data['data']);
    }
    if (dataClassName == 'CivicSessionRow') {
      return deserialize<_i2hg5p5x.CivicSessionRow>(data['data']);
    }
    if (dataClassName == 'CivicTransformationRow') {
      return deserialize<_ix9491hw.CivicTransformationRow>(data['data']);
    }
    if (dataClassName == 'CivicUserRow') {
      return deserialize<_izo5gxe7.CivicUserRow>(data['data']);
    }
    if (dataClassName == 'CivicVolunteerRow') {
      return deserialize<_i63ok257.CivicVolunteerRow>(data['data']);
    }
    if (dataClassName == 'CivicWasteScanRow') {
      return deserialize<_ikaefnp8.CivicWasteScanRow>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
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
    _iaic.Protocol().registerHostProtocol('civicloop', this);
    _iacc.Protocol().registerHostProtocol('civicloop', this);
  }

  @override
  String getModuleName() => 'civicloop';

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
