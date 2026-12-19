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
import 'dart:async' as _ida;
import 'package:greenlink_client/src/protocol/greetings/greeting.dart'
    as _ix6e8bva;
import 'package:greenlink_client/src/protocol/organisations/organisation.dart'
    as _ibxrhw2v;
import 'package:greenlink_client/src/protocol/organisations/organisation_capability.dart'
    as _iuti0xod;
import 'package:greenlink_client/src/protocol/organisations/organisation_location.dart'
    as _idc906q2;
import 'package:greenlink_client/src/protocol/organisations/organisation_material.dart'
    as _ic8lv60t;
import 'package:greenlink_client/src/protocol/organisations/organisation_member.dart'
    as _ic9pgojt;
import 'package:greenlink_client/src/protocol/shared/models/capability_type.dart'
    as _ixykp5ws;
import 'package:greenlink_client/src/protocol/shared/models/location_type.dart'
    as _iw0o7w5r;
import 'package:greenlink_client/src/protocol/shared/models/material_category.dart'
    as _iwthyz98;
import 'package:greenlink_client/src/protocol/shared/models/organisation_role.dart'
    as _i8b3196m;
import 'package:greenlink_client/src/protocol/shared/models/organisation_type.dart'
    as _ieaehzd0;
import 'package:greenlink_client/src/protocol/shared/models/verification_status.dart'
    as _ix0rmnv3;
import 'package:greenlink_client/src/protocol/users/user_profile.dart'
    as _iem0cz2e;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ix6e8bva.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ix6e8bva.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Admin-only endpoint for reviewing and verifying organisations.
/// {@category Endpoint}
class EndpointOrganisationAdmin extends _isc.EndpointRef {
  EndpointOrganisationAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'organisationAdmin';

  /// Lists organisations filtered by [status] (defaults to `pending`).
  _ida.Future<List<_ibxrhw2v.Organisation>> listOrganisations({
    required _ix0rmnv3.VerificationStatus status,
  }) => caller.callServerEndpoint<List<_ibxrhw2v.Organisation>>(
    'organisationAdmin',
    'listOrganisations',
    {'status': status},
  );

  /// Verifies or rejects an organisation.
  _ida.Future<_ibxrhw2v.Organisation> verifyOrganisation({
    required int organisationId,
    required _ix0rmnv3.VerificationStatus decision,
    String? verificationNotes,
  }) => caller.callServerEndpoint<_ibxrhw2v.Organisation>(
    'organisationAdmin',
    'verifyOrganisation',
    {
      'organisationId': organisationId,
      'decision': decision,
      'verificationNotes': verificationNotes,
    },
  );
}

/// Endpoint for organisation registration, membership, capabilities,
/// materials, and locations.
/// {@category Endpoint}
class EndpointOrganisation extends _isc.EndpointRef {
  EndpointOrganisation(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'organisation';

  /// Creates a new [Organisation] in `pending` status with the caller as owner.
  _ida.Future<_ibxrhw2v.Organisation> createOrganisation({
    required String name,
    required _ieaehzd0.OrganisationType organisationType,
    required String contactEmail,
    String? registrationNumber,
    String? description,
    String? contactPhone,
    String? website,
  }) => caller.callServerEndpoint<_ibxrhw2v.Organisation>(
    'organisation',
    'createOrganisation',
    {
      'name': name,
      'organisationType': organisationType,
      'contactEmail': contactEmail,
      'registrationNumber': registrationNumber,
      'description': description,
      'contactPhone': contactPhone,
      'website': website,
    },
  );

  /// Gets an organisation with its capabilities, materials, and locations.
  _ida.Future<_ibxrhw2v.Organisation> getOrganisation(int organisationId) =>
      caller.callServerEndpoint<_ibxrhw2v.Organisation>(
        'organisation',
        'getOrganisation',
        {'organisationId': organisationId},
      );

  /// Lists organisations where the caller is an active member.
  _ida.Future<List<_ibxrhw2v.Organisation>> listMyOrganisations() =>
      caller.callServerEndpoint<List<_ibxrhw2v.Organisation>>(
        'organisation',
        'listMyOrganisations',
        {},
      );

  /// Lists verified, active organisations for discovery.
  _ida.Future<List<_ibxrhw2v.Organisation>> listVerifiedOrganisations({
    _ieaehzd0.OrganisationType? organisationType,
  }) => caller.callServerEndpoint<List<_ibxrhw2v.Organisation>>(
    'organisation',
    'listVerifiedOrganisations',
    {'organisationType': organisationType},
  );

  /// Adds a member to an organisation.
  _ida.Future<_ic9pgojt.OrganisationMember> addMember({
    required int organisationId,
    required int targetUserProfileId,
    required _i8b3196m.OrganisationRole role,
  }) => caller.callServerEndpoint<_ic9pgojt.OrganisationMember>(
    'organisation',
    'addMember',
    {
      'organisationId': organisationId,
      'targetUserProfileId': targetUserProfileId,
      'role': role,
    },
  );

  /// Updates an existing member's role.
  _ida.Future<_ic9pgojt.OrganisationMember> updateMemberRole({
    required int organisationId,
    required int targetUserProfileId,
    required _i8b3196m.OrganisationRole newRole,
  }) => caller.callServerEndpoint<_ic9pgojt.OrganisationMember>(
    'organisation',
    'updateMemberRole',
    {
      'organisationId': organisationId,
      'targetUserProfileId': targetUserProfileId,
      'newRole': newRole,
    },
  );

  /// Deactivates a member from an organisation.
  _ida.Future<_ic9pgojt.OrganisationMember> removeMember({
    required int organisationId,
    required int targetUserProfileId,
  }) => caller.callServerEndpoint<_ic9pgojt.OrganisationMember>(
    'organisation',
    'removeMember',
    {
      'organisationId': organisationId,
      'targetUserProfileId': targetUserProfileId,
    },
  );

  /// Assigns or reactivates a capability for an organisation.
  _ida.Future<_iuti0xod.OrganisationCapability> assignCapability({
    required int organisationId,
    required _ixykp5ws.CapabilityType capability,
    String? notes,
  }) => caller.callServerEndpoint<_iuti0xod.OrganisationCapability>(
    'organisation',
    'assignCapability',
    {
      'organisationId': organisationId,
      'capability': capability,
      'notes': notes,
    },
  );

  /// Activates or deactivates an organisation capability.
  _ida.Future<_iuti0xod.OrganisationCapability> setCapabilityActive({
    required int organisationId,
    required _ixykp5ws.CapabilityType capability,
    required bool isActive,
  }) => caller.callServerEndpoint<_iuti0xod.OrganisationCapability>(
    'organisation',
    'setCapabilityActive',
    {
      'organisationId': organisationId,
      'capability': capability,
      'isActive': isActive,
    },
  );

  /// Assigns or reactivates a supported material category for an organisation.
  _ida.Future<_ic8lv60t.OrganisationMaterial> assignMaterial({
    required int organisationId,
    required _iwthyz98.MaterialCategory materialCategory,
    String? notes,
  }) => caller.callServerEndpoint<_ic8lv60t.OrganisationMaterial>(
    'organisation',
    'assignMaterial',
    {
      'organisationId': organisationId,
      'materialCategory': materialCategory,
      'notes': notes,
    },
  );

  /// Activates or deactivates a supported material category.
  _ida.Future<_ic8lv60t.OrganisationMaterial> setMaterialActive({
    required int organisationId,
    required _iwthyz98.MaterialCategory materialCategory,
    required bool isActive,
  }) => caller.callServerEndpoint<_ic8lv60t.OrganisationMaterial>(
    'organisation',
    'setMaterialActive',
    {
      'organisationId': organisationId,
      'materialCategory': materialCategory,
      'isActive': isActive,
    },
  );

  /// Adds a physical location to an organisation.
  _ida.Future<_idc906q2.OrganisationLocation> addLocation({
    required int organisationId,
    required String label,
    required _iw0o7w5r.LocationType locationType,
    required String addressLine1,
    String? addressLine2,
    required String city,
    required String state,
    required String postalCode,
    required String country,
    double? latitude,
    double? longitude,
    double? serviceRadiusKm,
    required bool isPrimary,
  }) => caller.callServerEndpoint<_idc906q2.OrganisationLocation>(
    'organisation',
    'addLocation',
    {
      'organisationId': organisationId,
      'label': label,
      'locationType': locationType,
      'addressLine1': addressLine1,
      'addressLine2': addressLine2,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'serviceRadiusKm': serviceRadiusKm,
      'isPrimary': isPrimary,
    },
  );

  /// Updates an existing organisation location.
  _ida.Future<_idc906q2.OrganisationLocation> updateLocation({
    required int locationId,
    String? label,
    _iw0o7w5r.LocationType? locationType,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    double? latitude,
    double? longitude,
    double? serviceRadiusKm,
    bool? isPrimary,
    bool? isActive,
  }) => caller.callServerEndpoint<_idc906q2.OrganisationLocation>(
    'organisation',
    'updateLocation',
    {
      'locationId': locationId,
      'label': label,
      'locationType': locationType,
      'addressLine1': addressLine1,
      'addressLine2': addressLine2,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'serviceRadiusKm': serviceRadiusKm,
      'isPrimary': isPrimary,
      'isActive': isActive,
    },
  );

  /// Lists active locations for an organisation.
  _ida.Future<List<_idc906q2.OrganisationLocation>> listLocations(
    int organisationId,
  ) => caller.callServerEndpoint<List<_idc906q2.OrganisationLocation>>(
    'organisation',
    'listLocations',
    {'organisationId': organisationId},
  );
}

/// Endpoint for managing the authenticated user's GreenLink profile.
/// {@category Endpoint}
class EndpointUserProfile extends _isc.EndpointRef {
  EndpointUserProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userProfile';

  /// Creates the caller's [UserProfile] linked to their Serverpod auth user.
  _ida.Future<_iem0cz2e.UserProfile> createProfile({
    String? phone,
    String? preferredMode,
  }) => caller.callServerEndpoint<_iem0cz2e.UserProfile>(
    'userProfile',
    'createProfile',
    {
      'phone': phone,
      'preferredMode': preferredMode,
    },
  );

  /// Returns the caller's [UserProfile].
  _ida.Future<_iem0cz2e.UserProfile> getMyProfile() =>
      caller.callServerEndpoint<_iem0cz2e.UserProfile>(
        'userProfile',
        'getMyProfile',
        {},
      );

  /// Updates the caller's [UserProfile] contact/UI preference fields.
  _ida.Future<_iem0cz2e.UserProfile> updateMyProfile({
    String? phone,
    String? preferredMode,
  }) => caller.callServerEndpoint<_iem0cz2e.UserProfile>(
    'userProfile',
    'updateMyProfile',
    {
      'phone': phone,
      'preferredMode': preferredMode,
    },
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointOrganisationAdmin organisationAdmin =
      EndpointOrganisationAdmin(this);

  late final EndpointOrganisation organisation = EndpointOrganisation(this);

  late final EndpointUserProfile userProfile = EndpointUserProfile(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'greeting': greeting,
    'organisationAdmin': organisationAdmin,
    'organisation': organisation,
    'userProfile': userProfile,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
