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
import 'package:re_cycle1_server/src/generated/waste/dust_reading.dart'
    as _ixn4m6e5;
import 'package:re_cycle1_server/src/generated/waste/marketplace.dart'
    as _ivruf8qe;
import 'package:re_cycle1_server/src/generated/waste/recycler.dart'
    as _imjqvhv8;
import 'package:re_cycle1_server/src/generated/waste/waste.dart' as _iyjlz7vz;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../../waste/admin_dashboard_endpoint.dart' as _iom74m6q;
import '../../waste/dust_reading_endpoint.dart' as _iehf95hs;
import '../../waste/marketplace_endpoint.dart' as _iv1la7cm;
import '../../waste/recycler_endpoint.dart' as _i6kdvrvq;
import '../../waste/waste_endpoint.dart' as _iz4udcfw;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'adminDashboard': _iom74m6q.AdminDashboardEndpoint()
        ..initialize(
          server,
          'adminDashboard',
          null,
        ),
      'dustReading': _iehf95hs.DustReadingEndpoint()
        ..initialize(
          server,
          'dustReading',
          null,
        ),
      'marketplace': _iv1la7cm.MarketplaceEndpoint()
        ..initialize(
          server,
          'marketplace',
          null,
        ),
      'recycler': _i6kdvrvq.RecyclerEndpoint()
        ..initialize(
          server,
          'recycler',
          null,
        ),
      'waste': _iz4udcfw.WasteEndpoint()
        ..initialize(
          server,
          'waste',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['adminDashboard'] = _is.EndpointConnector(
      name: 'adminDashboard',
      endpoint: endpoints['adminDashboard']!,
      methodConnectors: {
        'getDashboardStats': _is.MethodConnector(
          name: 'getDashboardStats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminDashboard']
                          as _iom74m6q.AdminDashboardEndpoint)
                      .getDashboardStats(session),
        ),
      },
    );
    connectors['dustReading'] = _is.EndpointConnector(
      name: 'dustReading',
      endpoint: endpoints['dustReading']!,
      methodConnectors: {
        'addReading': _is.MethodConnector(
          name: 'addReading',
          params: {
            'reading': _is.ParameterDescription(
              name: 'reading',
              type: _is.getType<_ixn4m6e5.DustReading>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustReading'] as _iehf95hs.DustReadingEndpoint)
                      .addReading(
                        session,
                        params['reading'],
                      ),
        ),
        'getAllReadings': _is.MethodConnector(
          name: 'getAllReadings',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustReading'] as _iehf95hs.DustReadingEndpoint)
                      .getAllReadings(session),
        ),
        'getReadingsBySite': _is.MethodConnector(
          name: 'getReadingsBySite',
          params: {
            'siteName': _is.ParameterDescription(
              name: 'siteName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustReading'] as _iehf95hs.DustReadingEndpoint)
                      .getReadingsBySite(
                        session,
                        params['siteName'],
                      ),
        ),
        'deleteReading': _is.MethodConnector(
          name: 'deleteReading',
          params: {
            'readingId': _is.ParameterDescription(
              name: 'readingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustReading'] as _iehf95hs.DustReadingEndpoint)
                      .deleteReading(
                        session,
                        params['readingId'],
                      ),
        ),
      },
    );
    connectors['marketplace'] = _is.EndpointConnector(
      name: 'marketplace',
      endpoint: endpoints['marketplace']!,
      methodConnectors: {
        'createListing': _is.MethodConnector(
          name: 'createListing',
          params: {
            'listing': _is.ParameterDescription(
              name: 'listing',
              type: _is.getType<_ivruf8qe.Marketplace>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['marketplace'] as _iv1la7cm.MarketplaceEndpoint)
                      .createListing(
                        session,
                        params['listing'],
                      ),
        ),
        'getAvailableListings': _is.MethodConnector(
          name: 'getAvailableListings',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['marketplace'] as _iv1la7cm.MarketplaceEndpoint)
                      .getAvailableListings(session),
        ),
        'requestWaste': _is.MethodConnector(
          name: 'requestWaste',
          params: {
            'listingId': _is.ParameterDescription(
              name: 'listingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'buyerId': _is.ParameterDescription(
              name: 'buyerId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['marketplace'] as _iv1la7cm.MarketplaceEndpoint)
                      .requestWaste(
                        session,
                        params['listingId'],
                        params['buyerId'],
                      ),
        ),
      },
    );
    connectors['recycler'] = _is.EndpointConnector(
      name: 'recycler',
      endpoint: endpoints['recycler']!,
      methodConnectors: {
        'registerRecycler': _is.MethodConnector(
          name: 'registerRecycler',
          params: {
            'recycler': _is.ParameterDescription(
              name: 'recycler',
              type: _is.getType<_imjqvhv8.Recycler>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recycler'] as _i6kdvrvq.RecyclerEndpoint)
                  .registerRecycler(
                    session,
                    params['recycler'],
                  ),
        ),
        'getAllRecyclers': _is.MethodConnector(
          name: 'getAllRecyclers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recycler'] as _i6kdvrvq.RecyclerEndpoint)
                  .getAllRecyclers(session),
        ),
        'getVerifiedRecyclers': _is.MethodConnector(
          name: 'getVerifiedRecyclers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recycler'] as _i6kdvrvq.RecyclerEndpoint)
                  .getVerifiedRecyclers(session),
        ),
        'verifyRecycler': _is.MethodConnector(
          name: 'verifyRecycler',
          params: {
            'recyclerId': _is.ParameterDescription(
              name: 'recyclerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recycler'] as _i6kdvrvq.RecyclerEndpoint)
                  .verifyRecycler(
                    session,
                    params['recyclerId'],
                  ),
        ),
        'deleteRecycler': _is.MethodConnector(
          name: 'deleteRecycler',
          params: {
            'recyclerId': _is.ParameterDescription(
              name: 'recyclerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recycler'] as _i6kdvrvq.RecyclerEndpoint)
                  .deleteRecycler(
                    session,
                    params['recyclerId'],
                  ),
        ),
      },
    );
    connectors['waste'] = _is.EndpointConnector(
      name: 'waste',
      endpoint: endpoints['waste']!,
      methodConnectors: {
        'test': _is.MethodConnector(
          name: 'test',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['waste'] as _iz4udcfw.WasteEndpoint).test(session),
        ),
        'createWaste': _is.MethodConnector(
          name: 'createWaste',
          params: {
            'waste': _is.ParameterDescription(
              name: 'waste',
              type: _is.getType<_iyjlz7vz.Waste>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['waste'] as _iz4udcfw.WasteEndpoint).createWaste(
                    session,
                    params['waste'],
                  ),
        ),
        'getAllWastes': _is.MethodConnector(
          name: 'getAllWastes',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['waste'] as _iz4udcfw.WasteEndpoint)
                  .getAllWastes(session),
        ),
        'updateWasteStatus': _is.MethodConnector(
          name: 'updateWasteStatus',
          params: {
            'wasteId': _is.ParameterDescription(
              name: 'wasteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newStatus': _is.ParameterDescription(
              name: 'newStatus',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['waste'] as _iz4udcfw.WasteEndpoint)
                  .updateWasteStatus(
                    session,
                    params['wasteId'],
                    params['newStatus'],
                  ),
        ),
        'deleteWaste': _is.MethodConnector(
          name: 'deleteWaste',
          params: {
            'wasteId': _is.ParameterDescription(
              name: 'wasteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['waste'] as _iz4udcfw.WasteEndpoint).deleteWaste(
                    session,
                    params['wasteId'],
                  ),
        ),
      },
    );
  }
}
