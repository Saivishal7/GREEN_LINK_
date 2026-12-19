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
import 'package:greenlink_client/src/protocol/organisations/organisation.dart'
    as _ibxrhw2v;
import 'package:greenlink_client/src/protocol/organisations/organisation_location.dart'
    as _idc906q2;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'organisations/organisation.dart' as _iqoajvzr;
import 'organisations/organisation_capability.dart' as _in5ttqyr;
import 'organisations/organisation_location.dart' as _ir85engm;
import 'organisations/organisation_material.dart' as _i0p7zxkz;
import 'organisations/organisation_member.dart' as _i5po148l;
import 'shared/models/capability_type.dart' as _iharvsa6;
import 'shared/models/error_code.dart' as _i61dyv4h;
import 'shared/models/greenlink_exception.dart' as _ift90bnm;
import 'shared/models/location_type.dart' as _iih2we42;
import 'shared/models/material_category.dart' as _i0iklkwt;
import 'shared/models/organisation_role.dart' as _i02fx3wv;
import 'shared/models/organisation_type.dart' as _iiy022u8;
import 'shared/models/verification_status.dart' as _iq86wf2k;
import 'users/user_profile.dart' as _if1uqcdu;
export 'greetings/greeting.dart';
export 'organisations/organisation.dart';
export 'organisations/organisation_capability.dart';
export 'organisations/organisation_location.dart';
export 'organisations/organisation_material.dart';
export 'organisations/organisation_member.dart';
export 'shared/models/capability_type.dart';
export 'shared/models/error_code.dart';
export 'shared/models/greenlink_exception.dart';
export 'shared/models/location_type.dart';
export 'shared/models/material_category.dart';
export 'shared/models/organisation_role.dart';
export 'shared/models/organisation_type.dart';
export 'shared/models/verification_status.dart';
export 'users/user_profile.dart';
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
          _isc.getType<_iqoajvzr.Organisation>,
          _isc.getType<_in5ttqyr.OrganisationCapability>,
          _isc.getType<_ir85engm.OrganisationLocation>,
          _isc.getType<_i0p7zxkz.OrganisationMaterial>,
          _isc.getType<_i5po148l.OrganisationMember>,
          _isc.getType<_iharvsa6.CapabilityType>,
          _isc.getType<_i61dyv4h.ErrorCode>,
          _isc.getType<_ift90bnm.GreenLinkException>,
          _isc.getType<_iih2we42.LocationType>,
          _isc.getType<_i0iklkwt.MaterialCategory>,
          _isc.getType<_i02fx3wv.OrganisationRole>,
          _isc.getType<_iiy022u8.OrganisationType>,
          _isc.getType<_iq86wf2k.VerificationStatus>,
          _isc.getType<_if1uqcdu.UserProfile>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iqoajvzr.Organisation?>,
          _isc.getType<_in5ttqyr.OrganisationCapability?>,
          _isc.getType<_ir85engm.OrganisationLocation?>,
          _isc.getType<_i0p7zxkz.OrganisationMaterial?>,
          _isc.getType<_i5po148l.OrganisationMember?>,
          _isc.getType<_iharvsa6.CapabilityType?>,
          _isc.getType<_i61dyv4h.ErrorCode?>,
          _isc.getType<_ift90bnm.GreenLinkException?>,
          _isc.getType<_iih2we42.LocationType?>,
          _isc.getType<_i0iklkwt.MaterialCategory?>,
          _isc.getType<_i02fx3wv.OrganisationRole?>,
          _isc.getType<_iiy022u8.OrganisationType?>,
          _isc.getType<_iq86wf2k.VerificationStatus?>,
          _isc.getType<_if1uqcdu.UserProfile?>,
          _isc.getType<List<_i5po148l.OrganisationMember>>,
          _isc.getType<List<_i5po148l.OrganisationMember>?>,
          _isc.getType<List<_in5ttqyr.OrganisationCapability>>,
          _isc.getType<List<_in5ttqyr.OrganisationCapability>?>,
          _isc.getType<List<_i0p7zxkz.OrganisationMaterial>>,
          _isc.getType<List<_i0p7zxkz.OrganisationMaterial>?>,
          _isc.getType<List<_ir85engm.OrganisationLocation>>,
          _isc.getType<List<_ir85engm.OrganisationLocation>?>,
          _isc.getType<List<_ibxrhw2v.Organisation>>,
          _isc.getType<List<_idc906q2.OrganisationLocation>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'Organisation',
          'OrganisationCapability',
          'OrganisationLocation',
          'OrganisationMaterial',
          'OrganisationMember',
          'CapabilityType',
          'ErrorCode',
          'GreenLinkException',
          'LocationType',
          'MaterialCategory',
          'OrganisationRole',
          'OrganisationType',
          'VerificationStatus',
          'UserProfile',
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
    if (t == _iqoajvzr.Organisation) {
      return _iqoajvzr.Organisation.fromJson(data) as T;
    }
    if (t == _in5ttqyr.OrganisationCapability) {
      return _in5ttqyr.OrganisationCapability.fromJson(data) as T;
    }
    if (t == _ir85engm.OrganisationLocation) {
      return _ir85engm.OrganisationLocation.fromJson(data) as T;
    }
    if (t == _i0p7zxkz.OrganisationMaterial) {
      return _i0p7zxkz.OrganisationMaterial.fromJson(data) as T;
    }
    if (t == _i5po148l.OrganisationMember) {
      return _i5po148l.OrganisationMember.fromJson(data) as T;
    }
    if (t == _iharvsa6.CapabilityType) {
      return _iharvsa6.CapabilityType.fromJson(data) as T;
    }
    if (t == _i61dyv4h.ErrorCode) {
      return _i61dyv4h.ErrorCode.fromJson(data) as T;
    }
    if (t == _ift90bnm.GreenLinkException) {
      return _ift90bnm.GreenLinkException.fromJson(data) as T;
    }
    if (t == _iih2we42.LocationType) {
      return _iih2we42.LocationType.fromJson(data) as T;
    }
    if (t == _i0iklkwt.MaterialCategory) {
      return _i0iklkwt.MaterialCategory.fromJson(data) as T;
    }
    if (t == _i02fx3wv.OrganisationRole) {
      return _i02fx3wv.OrganisationRole.fromJson(data) as T;
    }
    if (t == _iiy022u8.OrganisationType) {
      return _iiy022u8.OrganisationType.fromJson(data) as T;
    }
    if (t == _iq86wf2k.VerificationStatus) {
      return _iq86wf2k.VerificationStatus.fromJson(data) as T;
    }
    if (t == _if1uqcdu.UserProfile) {
      return _if1uqcdu.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqoajvzr.Organisation?>()) {
      return (data != null ? _iqoajvzr.Organisation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_in5ttqyr.OrganisationCapability?>()) {
      return (data != null
              ? _in5ttqyr.OrganisationCapability.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ir85engm.OrganisationLocation?>()) {
      return (data != null
              ? _ir85engm.OrganisationLocation.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i0p7zxkz.OrganisationMaterial?>()) {
      return (data != null
              ? _i0p7zxkz.OrganisationMaterial.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i5po148l.OrganisationMember?>()) {
      return (data != null ? _i5po148l.OrganisationMember.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iharvsa6.CapabilityType?>()) {
      return (data != null ? _iharvsa6.CapabilityType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i61dyv4h.ErrorCode?>()) {
      return (data != null ? _i61dyv4h.ErrorCode.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ift90bnm.GreenLinkException?>()) {
      return (data != null ? _ift90bnm.GreenLinkException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iih2we42.LocationType?>()) {
      return (data != null ? _iih2we42.LocationType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0iklkwt.MaterialCategory?>()) {
      return (data != null ? _i0iklkwt.MaterialCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i02fx3wv.OrganisationRole?>()) {
      return (data != null ? _i02fx3wv.OrganisationRole.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iiy022u8.OrganisationType?>()) {
      return (data != null ? _iiy022u8.OrganisationType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq86wf2k.VerificationStatus?>()) {
      return (data != null ? _iq86wf2k.VerificationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_if1uqcdu.UserProfile?>()) {
      return (data != null ? _if1uqcdu.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_i5po148l.OrganisationMember>) {
      return (data as List)
              .map((e) => deserialize<_i5po148l.OrganisationMember>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_i5po148l.OrganisationMember>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i5po148l.OrganisationMember>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_in5ttqyr.OrganisationCapability>) {
      return (data as List)
              .map((e) => deserialize<_in5ttqyr.OrganisationCapability>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_in5ttqyr.OrganisationCapability>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) => deserialize<_in5ttqyr.OrganisationCapability>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i0p7zxkz.OrganisationMaterial>) {
      return (data as List)
              .map((e) => deserialize<_i0p7zxkz.OrganisationMaterial>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_i0p7zxkz.OrganisationMaterial>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i0p7zxkz.OrganisationMaterial>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ir85engm.OrganisationLocation>) {
      return (data as List)
              .map((e) => deserialize<_ir85engm.OrganisationLocation>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_ir85engm.OrganisationLocation>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ir85engm.OrganisationLocation>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ibxrhw2v.Organisation>) {
      return (data as List)
              .map((e) => deserialize<_ibxrhw2v.Organisation>(e))
              .toList()
          as T;
    }
    if (t == List<_idc906q2.OrganisationLocation>) {
      return (data as List)
              .map((e) => deserialize<_idc906q2.OrganisationLocation>(e))
              .toList()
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
      _iqoajvzr.Organisation => 'Organisation',
      _in5ttqyr.OrganisationCapability => 'OrganisationCapability',
      _ir85engm.OrganisationLocation => 'OrganisationLocation',
      _i0p7zxkz.OrganisationMaterial => 'OrganisationMaterial',
      _i5po148l.OrganisationMember => 'OrganisationMember',
      _iharvsa6.CapabilityType => 'CapabilityType',
      _i61dyv4h.ErrorCode => 'ErrorCode',
      _ift90bnm.GreenLinkException => 'GreenLinkException',
      _iih2we42.LocationType => 'LocationType',
      _i0iklkwt.MaterialCategory => 'MaterialCategory',
      _i02fx3wv.OrganisationRole => 'OrganisationRole',
      _iiy022u8.OrganisationType => 'OrganisationType',
      _iq86wf2k.VerificationStatus => 'VerificationStatus',
      _if1uqcdu.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('greenlink.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iqoajvzr.Organisation():
        return 'Organisation';
      case _in5ttqyr.OrganisationCapability():
        return 'OrganisationCapability';
      case _ir85engm.OrganisationLocation():
        return 'OrganisationLocation';
      case _i0p7zxkz.OrganisationMaterial():
        return 'OrganisationMaterial';
      case _i5po148l.OrganisationMember():
        return 'OrganisationMember';
      case _iharvsa6.CapabilityType():
        return 'CapabilityType';
      case _i61dyv4h.ErrorCode():
        return 'ErrorCode';
      case _ift90bnm.GreenLinkException():
        return 'GreenLinkException';
      case _iih2we42.LocationType():
        return 'LocationType';
      case _i0iklkwt.MaterialCategory():
        return 'MaterialCategory';
      case _i02fx3wv.OrganisationRole():
        return 'OrganisationRole';
      case _iiy022u8.OrganisationType():
        return 'OrganisationType';
      case _iq86wf2k.VerificationStatus():
        return 'VerificationStatus';
      case _if1uqcdu.UserProfile():
        return 'UserProfile';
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
    if (dataClassName == 'Organisation') {
      return deserialize<_iqoajvzr.Organisation>(data['data']);
    }
    if (dataClassName == 'OrganisationCapability') {
      return deserialize<_in5ttqyr.OrganisationCapability>(data['data']);
    }
    if (dataClassName == 'OrganisationLocation') {
      return deserialize<_ir85engm.OrganisationLocation>(data['data']);
    }
    if (dataClassName == 'OrganisationMaterial') {
      return deserialize<_i0p7zxkz.OrganisationMaterial>(data['data']);
    }
    if (dataClassName == 'OrganisationMember') {
      return deserialize<_i5po148l.OrganisationMember>(data['data']);
    }
    if (dataClassName == 'CapabilityType') {
      return deserialize<_iharvsa6.CapabilityType>(data['data']);
    }
    if (dataClassName == 'ErrorCode') {
      return deserialize<_i61dyv4h.ErrorCode>(data['data']);
    }
    if (dataClassName == 'GreenLinkException') {
      return deserialize<_ift90bnm.GreenLinkException>(data['data']);
    }
    if (dataClassName == 'LocationType') {
      return deserialize<_iih2we42.LocationType>(data['data']);
    }
    if (dataClassName == 'MaterialCategory') {
      return deserialize<_i0iklkwt.MaterialCategory>(data['data']);
    }
    if (dataClassName == 'OrganisationRole') {
      return deserialize<_i02fx3wv.OrganisationRole>(data['data']);
    }
    if (dataClassName == 'OrganisationType') {
      return deserialize<_iiy022u8.OrganisationType>(data['data']);
    }
    if (dataClassName == 'VerificationStatus') {
      return deserialize<_iq86wf2k.VerificationStatus>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_if1uqcdu.UserProfile>(data['data']);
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
    _iaic.Protocol().registerHostProtocol('greenlink', this);
    _iacc.Protocol().registerHostProtocol('greenlink', this);
  }

  @override
  String getModuleName() => 'greenlink';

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
