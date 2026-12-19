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
import 'package:greenlink_server/src/generated/organisations/organisation.dart'
    as _il0l0n96;
import 'package:greenlink_server/src/generated/organisations/organisation_location.dart'
    as _id8rhg4x;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iqoajvzr.Organisation>,
          _is.getType<_in5ttqyr.OrganisationCapability>,
          _is.getType<_ir85engm.OrganisationLocation>,
          _is.getType<_i0p7zxkz.OrganisationMaterial>,
          _is.getType<_i5po148l.OrganisationMember>,
          _is.getType<_iharvsa6.CapabilityType>,
          _is.getType<_i61dyv4h.ErrorCode>,
          _is.getType<_ift90bnm.GreenLinkException>,
          _is.getType<_iih2we42.LocationType>,
          _is.getType<_i0iklkwt.MaterialCategory>,
          _is.getType<_i02fx3wv.OrganisationRole>,
          _is.getType<_iiy022u8.OrganisationType>,
          _is.getType<_iq86wf2k.VerificationStatus>,
          _is.getType<_if1uqcdu.UserProfile>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iqoajvzr.Organisation?>,
          _is.getType<_in5ttqyr.OrganisationCapability?>,
          _is.getType<_ir85engm.OrganisationLocation?>,
          _is.getType<_i0p7zxkz.OrganisationMaterial?>,
          _is.getType<_i5po148l.OrganisationMember?>,
          _is.getType<_iharvsa6.CapabilityType?>,
          _is.getType<_i61dyv4h.ErrorCode?>,
          _is.getType<_ift90bnm.GreenLinkException?>,
          _is.getType<_iih2we42.LocationType?>,
          _is.getType<_i0iklkwt.MaterialCategory?>,
          _is.getType<_i02fx3wv.OrganisationRole?>,
          _is.getType<_iiy022u8.OrganisationType?>,
          _is.getType<_iq86wf2k.VerificationStatus?>,
          _is.getType<_if1uqcdu.UserProfile?>,
          _is.getType<List<_i5po148l.OrganisationMember>>,
          _is.getType<List<_i5po148l.OrganisationMember>?>,
          _is.getType<List<_in5ttqyr.OrganisationCapability>>,
          _is.getType<List<_in5ttqyr.OrganisationCapability>?>,
          _is.getType<List<_i0p7zxkz.OrganisationMaterial>>,
          _is.getType<List<_i0p7zxkz.OrganisationMaterial>?>,
          _is.getType<List<_ir85engm.OrganisationLocation>>,
          _is.getType<List<_ir85engm.OrganisationLocation>?>,
          _is.getType<List<_il0l0n96.Organisation>>,
          _is.getType<List<_id8rhg4x.OrganisationLocation>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'organisation',
      dartName: 'Organisation',
      schema: 'public',
      module: 'greenlink',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organisationType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrganisationType',
        ),
        _isp.ColumnDefinition(
          name: 'registrationNumber',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'contactEmail',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'contactPhone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'website',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'verificationStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:VerificationStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'verificationNotes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedById',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdById',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'organisation_fk_0',
          columns: ['verifiedById'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'organisation_fk_1',
          columns: ['createdById'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'organisation_name_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'organisation_reg_num_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'registrationNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'organisation_verification_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'verificationStatus',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'organisation_type_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organisationType',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'organisation_created_by_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdById',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'organisation_capability',
      dartName: 'OrganisationCapability',
      schema: 'public',
      module: 'greenlink',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'organisationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'capability',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CapabilityType',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'organisation_capability_fk_0',
          columns: ['organisationId'],
          referenceTable: 'organisation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'org_capability_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organisationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'capability',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'org_capability_type_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'capability',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'organisation_location',
      dartName: 'OrganisationLocation',
      schema: 'public',
      module: 'greenlink',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'organisationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'label',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'locationType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LocationType',
        ),
        _isp.ColumnDefinition(
          name: 'addressLine1',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'addressLine2',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'city',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'postalCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'country',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'serviceRadiusKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'isPrimary',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'organisation_location_fk_0',
          columns: ['organisationId'],
          referenceTable: 'organisation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'org_location_org_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organisationId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'org_location_city_state_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'city',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'state',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'org_location_geo_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'latitude',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'longitude',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'org_location_type_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'locationType',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'organisation_material',
      dartName: 'OrganisationMaterial',
      schema: 'public',
      module: 'greenlink',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'organisationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'materialCategory',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MaterialCategory',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'organisation_material_fk_0',
          columns: ['organisationId'],
          referenceTable: 'organisation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'org_material_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organisationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'materialCategory',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'org_material_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'materialCategory',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'organisation_member',
      dartName: 'OrganisationMember',
      schema: 'public',
      module: 'greenlink',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'organisationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrganisationRole',
          columnDefault: '\'member\'',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'organisation_member_fk_0',
          columns: ['organisationId'],
          referenceTable: 'organisation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'organisation_member_fk_1',
          columns: ['userProfileId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'org_member_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'organisationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'org_member_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'greenlink',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'preferredMode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqoajvzr.Organisation?>()) {
      return (data != null ? _iqoajvzr.Organisation.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_in5ttqyr.OrganisationCapability?>()) {
      return (data != null
              ? _in5ttqyr.OrganisationCapability.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ir85engm.OrganisationLocation?>()) {
      return (data != null
              ? _ir85engm.OrganisationLocation.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i0p7zxkz.OrganisationMaterial?>()) {
      return (data != null
              ? _i0p7zxkz.OrganisationMaterial.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i5po148l.OrganisationMember?>()) {
      return (data != null ? _i5po148l.OrganisationMember.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iharvsa6.CapabilityType?>()) {
      return (data != null ? _iharvsa6.CapabilityType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i61dyv4h.ErrorCode?>()) {
      return (data != null ? _i61dyv4h.ErrorCode.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ift90bnm.GreenLinkException?>()) {
      return (data != null ? _ift90bnm.GreenLinkException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iih2we42.LocationType?>()) {
      return (data != null ? _iih2we42.LocationType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0iklkwt.MaterialCategory?>()) {
      return (data != null ? _i0iklkwt.MaterialCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i02fx3wv.OrganisationRole?>()) {
      return (data != null ? _i02fx3wv.OrganisationRole.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iiy022u8.OrganisationType?>()) {
      return (data != null ? _iiy022u8.OrganisationType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq86wf2k.VerificationStatus?>()) {
      return (data != null ? _iq86wf2k.VerificationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_if1uqcdu.UserProfile?>()) {
      return (data != null ? _if1uqcdu.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_i5po148l.OrganisationMember>) {
      return (data as List)
              .map((e) => deserialize<_i5po148l.OrganisationMember>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_i5po148l.OrganisationMember>?>()) {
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
    if (t == _is.getType<List<_in5ttqyr.OrganisationCapability>?>()) {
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
    if (t == _is.getType<List<_i0p7zxkz.OrganisationMaterial>?>()) {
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
    if (t == _is.getType<List<_ir85engm.OrganisationLocation>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ir85engm.OrganisationLocation>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_il0l0n96.Organisation>) {
      return (data as List)
              .map((e) => deserialize<_il0l0n96.Organisation>(e))
              .toList()
          as T;
    }
    if (t == List<_id8rhg4x.OrganisationLocation>) {
      return (data as List)
              .map((e) => deserialize<_id8rhg4x.OrganisationLocation>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('greenlink', this);
    _iacs.Protocol().registerHostProtocol('greenlink', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iqoajvzr.Organisation:
        return _iqoajvzr.Organisation.t;
      case _in5ttqyr.OrganisationCapability:
        return _in5ttqyr.OrganisationCapability.t;
      case _ir85engm.OrganisationLocation:
        return _ir85engm.OrganisationLocation.t;
      case _i0p7zxkz.OrganisationMaterial:
        return _i0p7zxkz.OrganisationMaterial.t;
      case _i5po148l.OrganisationMember:
        return _i5po148l.OrganisationMember.t;
      case _if1uqcdu.UserProfile:
        return _if1uqcdu.UserProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
