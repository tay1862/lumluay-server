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
import '../accounts/account_endpoint.dart' as _i2;
import '../accounts/dashboard_endpoint.dart' as _i3;
import '../audit/audit_endpoint.dart' as _i4;
import '../auth/email_idp_endpoint.dart' as _i5;
import '../auth/jwt_refresh_endpoint.dart' as _i6;
import '../customers/customer_endpoint.dart' as _i7;
import '../employees/employee_endpoint.dart' as _i8;
import '../endpoints/api_key_endpoint.dart' as _i9;
import '../expenses/expense_endpoint.dart' as _i10;
import '../greetings/greeting_endpoint.dart' as _i11;
import '../inventory/inventory_endpoint.dart' as _i12;
import '../items/item_endpoint.dart' as _i13;
import '../restaurant/restaurant_endpoint.dart' as _i14;
import '../sales/receipt_endpoint.dart' as _i15;
import '../sales/report_endpoint.dart' as _i16;
import '../shifts/shift_endpoint.dart' as _i17;
import '../stores/store_endpoint.dart' as _i18;
import '../sync/sync_endpoint.dart' as _i19;
import 'package:lumluay_server/src/generated/audit/audit_log.dart' as _i20;
import 'package:lumluay_server/src/generated/customers/customer.dart' as _i21;
import 'package:lumluay_server/src/generated/customers/loyalty_settings.dart'
    as _i22;
import 'package:lumluay_server/src/generated/customers/loyalty_transaction.dart'
    as _i23;
import 'package:lumluay_server/src/generated/employees/employee.dart' as _i24;
import 'package:lumluay_server/src/generated/employees/employee_role.dart'
    as _i25;
import 'package:lumluay_server/src/generated/employees/time_entry.dart' as _i26;
import 'package:lumluay_server/src/generated/expenses/expense.dart' as _i27;
import 'package:lumluay_server/src/generated/expenses/expense_category.dart'
    as _i28;
import 'package:lumluay_server/src/generated/inventory/inventory_level.dart'
    as _i29;
import 'package:lumluay_server/src/generated/inventory/stock_adjustment.dart'
    as _i30;
import 'package:lumluay_server/src/generated/inventory/inventory_count.dart'
    as _i31;
import 'package:lumluay_server/src/generated/inventory/inventory_count_item.dart'
    as _i32;
import 'package:lumluay_server/src/generated/purchasing/purchase_order.dart'
    as _i33;
import 'package:lumluay_server/src/generated/items/item.dart' as _i34;
import 'package:lumluay_server/src/generated/items/category.dart' as _i35;
import 'package:lumluay_server/src/generated/items/variant.dart' as _i36;
import 'package:lumluay_server/src/generated/items/variant_group.dart' as _i37;
import 'package:lumluay_server/src/generated/items/modifier_group.dart' as _i38;
import 'package:lumluay_server/src/generated/items/modifier.dart' as _i39;
import 'package:lumluay_server/src/generated/restaurant/restaurant_table.dart'
    as _i40;
import 'package:lumluay_server/src/generated/restaurant/open_ticket.dart'
    as _i41;
import 'package:lumluay_server/src/generated/restaurant/open_ticket_item.dart'
    as _i42;
import 'package:lumluay_server/src/generated/restaurant/kds_routing.dart'
    as _i43;
import 'package:lumluay_server/src/generated/sales/receipt.dart' as _i44;
import 'package:lumluay_server/src/generated/sales/receipt_item.dart' as _i45;
import 'package:lumluay_server/src/generated/sales/payment.dart' as _i46;
import 'package:lumluay_server/src/generated/shifts/shift.dart' as _i47;
import 'package:lumluay_server/src/generated/shifts/cash_movement.dart' as _i48;
import 'package:lumluay_server/src/generated/stores/store.dart' as _i49;
import 'package:lumluay_server/src/generated/stores/setting.dart' as _i50;
import 'package:lumluay_server/src/generated/sync/sync_request.dart' as _i51;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i52;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i53;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'account': _i2.AccountEndpoint()
        ..initialize(
          server,
          'account',
          null,
        ),
      'dashboard': _i3.DashboardEndpoint()
        ..initialize(
          server,
          'dashboard',
          null,
        ),
      'audit': _i4.AuditEndpoint()
        ..initialize(
          server,
          'audit',
          null,
        ),
      'emailIdp': _i5.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _i6.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'customer': _i7.CustomerEndpoint()
        ..initialize(
          server,
          'customer',
          null,
        ),
      'employee': _i8.EmployeeEndpoint()
        ..initialize(
          server,
          'employee',
          null,
        ),
      'apiKey': _i9.ApiKeyEndpoint()
        ..initialize(
          server,
          'apiKey',
          null,
        ),
      'expense': _i10.ExpenseEndpoint()
        ..initialize(
          server,
          'expense',
          null,
        ),
      'greeting': _i11.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'inventory': _i12.InventoryEndpoint()
        ..initialize(
          server,
          'inventory',
          null,
        ),
      'item': _i13.ItemEndpoint()
        ..initialize(
          server,
          'item',
          null,
        ),
      'restaurant': _i14.RestaurantEndpoint()
        ..initialize(
          server,
          'restaurant',
          null,
        ),
      'receipt': _i15.ReceiptEndpoint()
        ..initialize(
          server,
          'receipt',
          null,
        ),
      'report': _i16.ReportEndpoint()
        ..initialize(
          server,
          'report',
          null,
        ),
      'shift': _i17.ShiftEndpoint()
        ..initialize(
          server,
          'shift',
          null,
        ),
      'store': _i18.StoreEndpoint()
        ..initialize(
          server,
          'store',
          null,
        ),
      'sync': _i19.SyncEndpoint()
        ..initialize(
          server,
          'sync',
          null,
        ),
    };
    connectors['account'] = _i1.EndpointConnector(
      name: 'account',
      endpoint: endpoints['account']!,
      methodConnectors: {
        'register': _i1.MethodConnector(
          name: 'register',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _i2.AccountEndpoint).register(
                session,
                params['email'],
                params['password'],
                params['name'],
              ),
        ),
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _i2.AccountEndpoint).login(
                session,
                params['email'],
                params['password'],
              ),
        ),
        'getSubscription': _i1.MethodConnector(
          name: 'getSubscription',
          params: {
            'accountId': _i1.ParameterDescription(
              name: 'accountId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['account'] as _i2.AccountEndpoint).getSubscription(
                    session,
                    params['accountId'],
                  ),
        ),
        'activateSubscription': _i1.MethodConnector(
          name: 'activateSubscription',
          params: {
            'accountId': _i1.ParameterDescription(
              name: 'accountId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'plan': _i1.ParameterDescription(
              name: 'plan',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'expiresAt': _i1.ParameterDescription(
              name: 'expiresAt',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'adminName': _i1.ParameterDescription(
              name: 'adminName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _i2.AccountEndpoint)
                  .activateSubscription(
                    session,
                    params['accountId'],
                    params['plan'],
                    params['expiresAt'],
                    params['adminName'],
                  ),
        ),
        'deactivateSubscription': _i1.MethodConnector(
          name: 'deactivateSubscription',
          params: {
            'subscriptionId': _i1.ParameterDescription(
              name: 'subscriptionId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _i2.AccountEndpoint)
                  .deactivateSubscription(
                    session,
                    params['subscriptionId'],
                  ),
        ),
        'isSubscriptionValid': _i1.MethodConnector(
          name: 'isSubscriptionValid',
          params: {
            'accountId': _i1.ParameterDescription(
              name: 'accountId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _i2.AccountEndpoint)
                  .isSubscriptionValid(
                    session,
                    params['accountId'],
                  ),
        ),
        'linkStore': _i1.MethodConnector(
          name: 'linkStore',
          params: {
            'accountId': _i1.ParameterDescription(
              name: 'accountId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['account'] as _i2.AccountEndpoint).linkStore(
                    session,
                    params['accountId'],
                    params['storeId'],
                  ),
        ),
        'getLinkedStores': _i1.MethodConnector(
          name: 'getLinkedStores',
          params: {
            'accountId': _i1.ParameterDescription(
              name: 'accountId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['account'] as _i2.AccountEndpoint).getLinkedStores(
                    session,
                    params['accountId'],
                  ),
        ),
      },
    );
    connectors['dashboard'] = _i1.EndpointConnector(
      name: 'dashboard',
      endpoint: endpoints['dashboard']!,
      methodConnectors: {
        'overview': _i1.MethodConnector(
          name: 'overview',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dashboard'] as _i3.DashboardEndpoint).overview(
                    session,
                    params['storeId'],
                  ),
        ),
        'dailySales': _i1.MethodConnector(
          name: 'dailySales',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'days': _i1.ParameterDescription(
              name: 'days',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dashboard'] as _i3.DashboardEndpoint).dailySales(
                    session,
                    params['storeId'],
                    params['days'],
                  ),
        ),
        'allAccounts': _i1.MethodConnector(
          name: 'allAccounts',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _i3.DashboardEndpoint)
                  .allAccounts(session),
        ),
        'salesByPaymentMethod': _i1.MethodConnector(
          name: 'salesByPaymentMethod',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'from': _i1.ParameterDescription(
              name: 'from',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'to': _i1.ParameterDescription(
              name: 'to',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _i3.DashboardEndpoint)
                  .salesByPaymentMethod(
                    session,
                    params['storeId'],
                    params['from'],
                    params['to'],
                  ),
        ),
      },
    );
    connectors['audit'] = _i1.EndpointConnector(
      name: 'audit',
      endpoint: endpoints['audit']!,
      methodConnectors: {
        'listAuditLogs': _i1.MethodConnector(
          name: 'listAuditLogs',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'from': _i1.ParameterDescription(
              name: 'from',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'to': _i1.ParameterDescription(
              name: 'to',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'action': _i1.ParameterDescription(
              name: 'action',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'entityType': _i1.ParameterDescription(
              name: 'entityType',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['audit'] as _i4.AuditEndpoint).listAuditLogs(
                    session,
                    params['storeId'],
                    from: params['from'],
                    to: params['to'],
                    action: params['action'],
                    entityType: params['entityType'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'saveAuditLog': _i1.MethodConnector(
          name: 'saveAuditLog',
          params: {
            'log': _i1.ParameterDescription(
              name: 'log',
              type: _i1.getType<_i20.AuditLog>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['audit'] as _i4.AuditEndpoint).saveAuditLog(
                session,
                params['log'],
              ),
        ),
        'bulkSaveAuditLogs': _i1.MethodConnector(
          name: 'bulkSaveAuditLogs',
          params: {
            'logs': _i1.ParameterDescription(
              name: 'logs',
              type: _i1.getType<List<_i20.AuditLog>>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['audit'] as _i4.AuditEndpoint).bulkSaveAuditLogs(
                    session,
                    params['logs'],
                  ),
        ),
      },
    );
    connectors['emailIdp'] = _i1.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint).login(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'startRegistration': _i1.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _i1.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _i1.ParameterDescription(
              name: 'accountRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _i1.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _i1.ParameterDescription(
              name: 'registrationToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _i1.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _i1.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _i1.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _i1.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _i1.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _i1.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i5.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _i1.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _i1.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _i1.ParameterDescription(
              name: 'refreshToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['jwtRefresh'] as _i6.JwtRefreshEndpoint)
                  .refreshAccessToken(
                    session,
                    refreshToken: params['refreshToken'],
                  ),
        ),
      },
    );
    connectors['customer'] = _i1.EndpointConnector(
      name: 'customer',
      endpoint: endpoints['customer']!,
      methodConnectors: {
        'listCustomers': _i1.MethodConnector(
          name: 'listCustomers',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'search': _i1.ParameterDescription(
              name: 'search',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['customer'] as _i7.CustomerEndpoint).listCustomers(
                    session,
                    params['storeId'],
                    search: params['search'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getCustomer': _i1.MethodConnector(
          name: 'getCustomer',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['customer'] as _i7.CustomerEndpoint).getCustomer(
                    session,
                    params['id'],
                  ),
        ),
        'saveCustomer': _i1.MethodConnector(
          name: 'saveCustomer',
          params: {
            'customer': _i1.ParameterDescription(
              name: 'customer',
              type: _i1.getType<_i21.Customer>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['customer'] as _i7.CustomerEndpoint).saveCustomer(
                    session,
                    params['customer'],
                  ),
        ),
        'deleteCustomer': _i1.MethodConnector(
          name: 'deleteCustomer',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['customer'] as _i7.CustomerEndpoint)
                  .deleteCustomer(
                    session,
                    params['id'],
                  ),
        ),
        'getLoyaltySettings': _i1.MethodConnector(
          name: 'getLoyaltySettings',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['customer'] as _i7.CustomerEndpoint)
                  .getLoyaltySettings(
                    session,
                    params['storeId'],
                  ),
        ),
        'saveLoyaltySettings': _i1.MethodConnector(
          name: 'saveLoyaltySettings',
          params: {
            'settings': _i1.ParameterDescription(
              name: 'settings',
              type: _i1.getType<_i22.LoyaltySetting>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['customer'] as _i7.CustomerEndpoint)
                  .saveLoyaltySettings(
                    session,
                    params['settings'],
                  ),
        ),
        'getLoyaltyHistory': _i1.MethodConnector(
          name: 'getLoyaltyHistory',
          params: {
            'customerId': _i1.ParameterDescription(
              name: 'customerId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['customer'] as _i7.CustomerEndpoint)
                  .getLoyaltyHistory(
                    session,
                    params['customerId'],
                  ),
        ),
        'addLoyaltyTransaction': _i1.MethodConnector(
          name: 'addLoyaltyTransaction',
          params: {
            'transaction': _i1.ParameterDescription(
              name: 'transaction',
              type: _i1.getType<_i23.LoyaltyTransaction>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['customer'] as _i7.CustomerEndpoint)
                  .addLoyaltyTransaction(
                    session,
                    params['transaction'],
                  ),
        ),
      },
    );
    connectors['employee'] = _i1.EndpointConnector(
      name: 'employee',
      endpoint: endpoints['employee']!,
      methodConnectors: {
        'listEmployees': _i1.MethodConnector(
          name: 'listEmployees',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'activeOnly': _i1.ParameterDescription(
              name: 'activeOnly',
              type: _i1.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['employee'] as _i8.EmployeeEndpoint).listEmployees(
                    session,
                    params['storeId'],
                    activeOnly: params['activeOnly'],
                  ),
        ),
        'getEmployee': _i1.MethodConnector(
          name: 'getEmployee',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['employee'] as _i8.EmployeeEndpoint).getEmployee(
                    session,
                    params['id'],
                  ),
        ),
        'saveEmployee': _i1.MethodConnector(
          name: 'saveEmployee',
          params: {
            'employee': _i1.ParameterDescription(
              name: 'employee',
              type: _i1.getType<_i24.Employee>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['employee'] as _i8.EmployeeEndpoint).saveEmployee(
                    session,
                    params['employee'],
                  ),
        ),
        'deactivateEmployee': _i1.MethodConnector(
          name: 'deactivateEmployee',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['employee'] as _i8.EmployeeEndpoint)
                  .deactivateEmployee(
                    session,
                    params['id'],
                  ),
        ),
        'listRoles': _i1.MethodConnector(
          name: 'listRoles',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['employee'] as _i8.EmployeeEndpoint).listRoles(
                    session,
                    params['storeId'],
                  ),
        ),
        'saveRole': _i1.MethodConnector(
          name: 'saveRole',
          params: {
            'role': _i1.ParameterDescription(
              name: 'role',
              type: _i1.getType<_i25.EmployeeRole>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['employee'] as _i8.EmployeeEndpoint).saveRole(
                    session,
                    params['role'],
                  ),
        ),
        'deleteRole': _i1.MethodConnector(
          name: 'deleteRole',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['employee'] as _i8.EmployeeEndpoint).deleteRole(
                    session,
                    params['id'],
                  ),
        ),
        'getTimeEntries': _i1.MethodConnector(
          name: 'getTimeEntries',
          params: {
            'employeeId': _i1.ParameterDescription(
              name: 'employeeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'from': _i1.ParameterDescription(
              name: 'from',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'to': _i1.ParameterDescription(
              name: 'to',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['employee'] as _i8.EmployeeEndpoint)
                  .getTimeEntries(
                    session,
                    params['employeeId'],
                    from: params['from'],
                    to: params['to'],
                  ),
        ),
        'saveTimeEntry': _i1.MethodConnector(
          name: 'saveTimeEntry',
          params: {
            'entry': _i1.ParameterDescription(
              name: 'entry',
              type: _i1.getType<_i26.TimeEntry>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['employee'] as _i8.EmployeeEndpoint).saveTimeEntry(
                    session,
                    params['entry'],
                  ),
        ),
      },
    );
    connectors['apiKey'] = _i1.EndpointConnector(
      name: 'apiKey',
      endpoint: endpoints['apiKey']!,
      methodConnectors: {
        'createApiKey': _i1.MethodConnector(
          name: 'createApiKey',
          params: {
            'accountId': _i1.ParameterDescription(
              name: 'accountId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'permissions': _i1.ParameterDescription(
              name: 'permissions',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['apiKey'] as _i9.ApiKeyEndpoint).createApiKey(
                    session,
                    accountId: params['accountId'],
                    name: params['name'],
                    permissions: params['permissions'],
                  ),
        ),
        'listApiKeys': _i1.MethodConnector(
          name: 'listApiKeys',
          params: {
            'accountId': _i1.ParameterDescription(
              name: 'accountId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['apiKey'] as _i9.ApiKeyEndpoint).listApiKeys(
                    session,
                    accountId: params['accountId'],
                  ),
        ),
        'revokeApiKey': _i1.MethodConnector(
          name: 'revokeApiKey',
          params: {
            'apiKeyId': _i1.ParameterDescription(
              name: 'apiKeyId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['apiKey'] as _i9.ApiKeyEndpoint).revokeApiKey(
                    session,
                    apiKeyId: params['apiKeyId'],
                  ),
        ),
        'createWebhook': _i1.MethodConnector(
          name: 'createWebhook',
          params: {
            'accountId': _i1.ParameterDescription(
              name: 'accountId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'url': _i1.ParameterDescription(
              name: 'url',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'events': _i1.ParameterDescription(
              name: 'events',
              type: _i1.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['apiKey'] as _i9.ApiKeyEndpoint).createWebhook(
                    session,
                    accountId: params['accountId'],
                    url: params['url'],
                    events: params['events'],
                  ),
        ),
        'listWebhooks': _i1.MethodConnector(
          name: 'listWebhooks',
          params: {
            'accountId': _i1.ParameterDescription(
              name: 'accountId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['apiKey'] as _i9.ApiKeyEndpoint).listWebhooks(
                    session,
                    accountId: params['accountId'],
                  ),
        ),
        'updateWebhook': _i1.MethodConnector(
          name: 'updateWebhook',
          params: {
            'webhookId': _i1.ParameterDescription(
              name: 'webhookId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'url': _i1.ParameterDescription(
              name: 'url',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'events': _i1.ParameterDescription(
              name: 'events',
              type: _i1.getType<List<String>?>(),
              nullable: true,
            ),
            'active': _i1.ParameterDescription(
              name: 'active',
              type: _i1.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['apiKey'] as _i9.ApiKeyEndpoint).updateWebhook(
                    session,
                    webhookId: params['webhookId'],
                    url: params['url'],
                    events: params['events'],
                    active: params['active'],
                  ),
        ),
        'deleteWebhook': _i1.MethodConnector(
          name: 'deleteWebhook',
          params: {
            'webhookId': _i1.ParameterDescription(
              name: 'webhookId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['apiKey'] as _i9.ApiKeyEndpoint).deleteWebhook(
                    session,
                    webhookId: params['webhookId'],
                  ),
        ),
      },
    );
    connectors['expense'] = _i1.EndpointConnector(
      name: 'expense',
      endpoint: endpoints['expense']!,
      methodConnectors: {
        'listExpenses': _i1.MethodConnector(
          name: 'listExpenses',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'from': _i1.ParameterDescription(
              name: 'from',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'to': _i1.ParameterDescription(
              name: 'to',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expense'] as _i10.ExpenseEndpoint).listExpenses(
                    session,
                    params['storeId'],
                    from: params['from'],
                    to: params['to'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'saveExpense': _i1.MethodConnector(
          name: 'saveExpense',
          params: {
            'expense': _i1.ParameterDescription(
              name: 'expense',
              type: _i1.getType<_i27.Expense>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expense'] as _i10.ExpenseEndpoint).saveExpense(
                    session,
                    params['expense'],
                  ),
        ),
        'deleteExpense': _i1.MethodConnector(
          name: 'deleteExpense',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expense'] as _i10.ExpenseEndpoint).deleteExpense(
                    session,
                    params['id'],
                  ),
        ),
        'listCategories': _i1.MethodConnector(
          name: 'listCategories',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expense'] as _i10.ExpenseEndpoint).listCategories(
                    session,
                    params['storeId'],
                  ),
        ),
        'saveCategory': _i1.MethodConnector(
          name: 'saveCategory',
          params: {
            'category': _i1.ParameterDescription(
              name: 'category',
              type: _i1.getType<_i28.ExpenseCategory>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expense'] as _i10.ExpenseEndpoint).saveCategory(
                    session,
                    params['category'],
                  ),
        ),
        'deleteCategory': _i1.MethodConnector(
          name: 'deleteCategory',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expense'] as _i10.ExpenseEndpoint).deleteCategory(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _i1.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['greeting'] as _i11.GreetingEndpoint).hello(
                session,
                params['name'],
              ),
        ),
      },
    );
    connectors['inventory'] = _i1.EndpointConnector(
      name: 'inventory',
      endpoint: endpoints['inventory']!,
      methodConnectors: {
        'getInventoryLevels': _i1.MethodConnector(
          name: 'getInventoryLevels',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['inventory'] as _i12.InventoryEndpoint)
                  .getInventoryLevels(
                    session,
                    params['storeId'],
                  ),
        ),
        'saveInventoryLevel': _i1.MethodConnector(
          name: 'saveInventoryLevel',
          params: {
            'level': _i1.ParameterDescription(
              name: 'level',
              type: _i1.getType<_i29.InventoryLevel>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['inventory'] as _i12.InventoryEndpoint)
                  .saveInventoryLevel(
                    session,
                    params['level'],
                  ),
        ),
        'createAdjustment': _i1.MethodConnector(
          name: 'createAdjustment',
          params: {
            'adjustment': _i1.ParameterDescription(
              name: 'adjustment',
              type: _i1.getType<_i30.StockAdjustment>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['inventory'] as _i12.InventoryEndpoint)
                  .createAdjustment(
                    session,
                    params['adjustment'],
                  ),
        ),
        'createCount': _i1.MethodConnector(
          name: 'createCount',
          params: {
            'count': _i1.ParameterDescription(
              name: 'count',
              type: _i1.getType<_i31.InventoryCount>(),
              nullable: false,
            ),
            'items': _i1.ParameterDescription(
              name: 'items',
              type: _i1.getType<List<_i32.InventoryCountItem>>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['inventory'] as _i12.InventoryEndpoint)
                  .createCount(
                    session,
                    params['count'],
                    params['items'],
                  ),
        ),
        'completeCount': _i1.MethodConnector(
          name: 'completeCount',
          params: {
            'countId': _i1.ParameterDescription(
              name: 'countId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['inventory'] as _i12.InventoryEndpoint)
                  .completeCount(
                    session,
                    params['countId'],
                  ),
        ),
        'listPurchaseOrders': _i1.MethodConnector(
          name: 'listPurchaseOrders',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['inventory'] as _i12.InventoryEndpoint)
                  .listPurchaseOrders(
                    session,
                    params['storeId'],
                  ),
        ),
        'savePurchaseOrder': _i1.MethodConnector(
          name: 'savePurchaseOrder',
          params: {
            'po': _i1.ParameterDescription(
              name: 'po',
              type: _i1.getType<_i33.PurchaseOrder>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['inventory'] as _i12.InventoryEndpoint)
                  .savePurchaseOrder(
                    session,
                    params['po'],
                  ),
        ),
        'listTransferOrders': _i1.MethodConnector(
          name: 'listTransferOrders',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['inventory'] as _i12.InventoryEndpoint)
                  .listTransferOrders(
                    session,
                    params['storeId'],
                  ),
        ),
      },
    );
    connectors['item'] = _i1.EndpointConnector(
      name: 'item',
      endpoint: endpoints['item']!,
      methodConnectors: {
        'listItems': _i1.MethodConnector(
          name: 'listItems',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'categoryId': _i1.ParameterDescription(
              name: 'categoryId',
              type: _i1.getType<_i1.UuidValue?>(),
              nullable: true,
            ),
            'activeOnly': _i1.ParameterDescription(
              name: 'activeOnly',
              type: _i1.getType<bool?>(),
              nullable: true,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).listItems(
                session,
                params['storeId'],
                categoryId: params['categoryId'],
                activeOnly: params['activeOnly'],
                limit: params['limit'],
                offset: params['offset'],
              ),
        ),
        'getItem': _i1.MethodConnector(
          name: 'getItem',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).getItem(
                session,
                params['id'],
              ),
        ),
        'saveItem': _i1.MethodConnector(
          name: 'saveItem',
          params: {
            'item': _i1.ParameterDescription(
              name: 'item',
              type: _i1.getType<_i34.Item>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).saveItem(
                session,
                params['item'],
              ),
        ),
        'deleteItem': _i1.MethodConnector(
          name: 'deleteItem',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).deleteItem(
                session,
                params['id'],
              ),
        ),
        'bulkSaveItems': _i1.MethodConnector(
          name: 'bulkSaveItems',
          params: {
            'items': _i1.ParameterDescription(
              name: 'items',
              type: _i1.getType<List<_i34.Item>>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).bulkSaveItems(
                session,
                params['items'],
              ),
        ),
        'listCategories': _i1.MethodConnector(
          name: 'listCategories',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['item'] as _i13.ItemEndpoint).listCategories(
                    session,
                    params['storeId'],
                  ),
        ),
        'saveCategory': _i1.MethodConnector(
          name: 'saveCategory',
          params: {
            'category': _i1.ParameterDescription(
              name: 'category',
              type: _i1.getType<_i35.Category>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).saveCategory(
                session,
                params['category'],
              ),
        ),
        'deleteCategory': _i1.MethodConnector(
          name: 'deleteCategory',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['item'] as _i13.ItemEndpoint).deleteCategory(
                    session,
                    params['id'],
                  ),
        ),
        'listVariants': _i1.MethodConnector(
          name: 'listVariants',
          params: {
            'itemId': _i1.ParameterDescription(
              name: 'itemId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).listVariants(
                session,
                params['itemId'],
              ),
        ),
        'saveVariant': _i1.MethodConnector(
          name: 'saveVariant',
          params: {
            'variant': _i1.ParameterDescription(
              name: 'variant',
              type: _i1.getType<_i36.Variant>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).saveVariant(
                session,
                params['variant'],
              ),
        ),
        'listVariantGroups': _i1.MethodConnector(
          name: 'listVariantGroups',
          params: {
            'itemId': _i1.ParameterDescription(
              name: 'itemId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['item'] as _i13.ItemEndpoint).listVariantGroups(
                    session,
                    params['itemId'],
                  ),
        ),
        'saveVariantGroup': _i1.MethodConnector(
          name: 'saveVariantGroup',
          params: {
            'group': _i1.ParameterDescription(
              name: 'group',
              type: _i1.getType<_i37.VariantGroup>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['item'] as _i13.ItemEndpoint).saveVariantGroup(
                    session,
                    params['group'],
                  ),
        ),
        'listModifierGroups': _i1.MethodConnector(
          name: 'listModifierGroups',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['item'] as _i13.ItemEndpoint).listModifierGroups(
                    session,
                    params['storeId'],
                  ),
        ),
        'saveModifierGroup': _i1.MethodConnector(
          name: 'saveModifierGroup',
          params: {
            'group': _i1.ParameterDescription(
              name: 'group',
              type: _i1.getType<_i38.ModifierGroup>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['item'] as _i13.ItemEndpoint).saveModifierGroup(
                    session,
                    params['group'],
                  ),
        ),
        'listModifiers': _i1.MethodConnector(
          name: 'listModifiers',
          params: {
            'groupId': _i1.ParameterDescription(
              name: 'groupId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).listModifiers(
                session,
                params['groupId'],
              ),
        ),
        'saveModifier': _i1.MethodConnector(
          name: 'saveModifier',
          params: {
            'modifier': _i1.ParameterDescription(
              name: 'modifier',
              type: _i1.getType<_i39.Modifier>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).saveModifier(
                session,
                params['modifier'],
              ),
        ),
        'searchItems': _i1.MethodConnector(
          name: 'searchItems',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'query': _i1.ParameterDescription(
              name: 'query',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['item'] as _i13.ItemEndpoint).searchItems(
                session,
                params['storeId'],
                params['query'],
              ),
        ),
      },
    );
    connectors['restaurant'] = _i1.EndpointConnector(
      name: 'restaurant',
      endpoint: endpoints['restaurant']!,
      methodConnectors: {
        'listTables': _i1.MethodConnector(
          name: 'listTables',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['restaurant'] as _i14.RestaurantEndpoint)
                  .listTables(
                    session,
                    params['storeId'],
                  ),
        ),
        'saveTable': _i1.MethodConnector(
          name: 'saveTable',
          params: {
            'table': _i1.ParameterDescription(
              name: 'table',
              type: _i1.getType<_i40.RestaurantTable>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['restaurant'] as _i14.RestaurantEndpoint)
                  .saveTable(
                    session,
                    params['table'],
                  ),
        ),
        'deleteTable': _i1.MethodConnector(
          name: 'deleteTable',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['restaurant'] as _i14.RestaurantEndpoint)
                  .deleteTable(
                    session,
                    params['id'],
                  ),
        ),
        'listOpenTickets': _i1.MethodConnector(
          name: 'listOpenTickets',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['restaurant'] as _i14.RestaurantEndpoint)
                  .listOpenTickets(
                    session,
                    params['storeId'],
                    status: params['status'],
                  ),
        ),
        'saveOpenTicket': _i1.MethodConnector(
          name: 'saveOpenTicket',
          params: {
            'ticket': _i1.ParameterDescription(
              name: 'ticket',
              type: _i1.getType<_i41.OpenTicket>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['restaurant'] as _i14.RestaurantEndpoint)
                  .saveOpenTicket(
                    session,
                    params['ticket'],
                  ),
        ),
        'getTicketItems': _i1.MethodConnector(
          name: 'getTicketItems',
          params: {
            'ticketId': _i1.ParameterDescription(
              name: 'ticketId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['restaurant'] as _i14.RestaurantEndpoint)
                  .getTicketItems(
                    session,
                    params['ticketId'],
                  ),
        ),
        'saveTicketItem': _i1.MethodConnector(
          name: 'saveTicketItem',
          params: {
            'item': _i1.ParameterDescription(
              name: 'item',
              type: _i1.getType<_i42.OpenTicketItem>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['restaurant'] as _i14.RestaurantEndpoint)
                  .saveTicketItem(
                    session,
                    params['item'],
                  ),
        ),
        'getKdsRouting': _i1.MethodConnector(
          name: 'getKdsRouting',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['restaurant'] as _i14.RestaurantEndpoint)
                  .getKdsRouting(
                    session,
                    params['storeId'],
                  ),
        ),
        'saveKdsRouting': _i1.MethodConnector(
          name: 'saveKdsRouting',
          params: {
            'routing': _i1.ParameterDescription(
              name: 'routing',
              type: _i1.getType<_i43.KdsRouting>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['restaurant'] as _i14.RestaurantEndpoint)
                  .saveKdsRouting(
                    session,
                    params['routing'],
                  ),
        ),
      },
    );
    connectors['receipt'] = _i1.EndpointConnector(
      name: 'receipt',
      endpoint: endpoints['receipt']!,
      methodConnectors: {
        'listReceipts': _i1.MethodConnector(
          name: 'listReceipts',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'from': _i1.ParameterDescription(
              name: 'from',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'to': _i1.ParameterDescription(
              name: 'to',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['receipt'] as _i15.ReceiptEndpoint).listReceipts(
                    session,
                    params['storeId'],
                    from: params['from'],
                    to: params['to'],
                    status: params['status'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getReceipt': _i1.MethodConnector(
          name: 'getReceipt',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['receipt'] as _i15.ReceiptEndpoint).getReceipt(
                    session,
                    params['id'],
                  ),
        ),
        'getReceiptItems': _i1.MethodConnector(
          name: 'getReceiptItems',
          params: {
            'receiptId': _i1.ParameterDescription(
              name: 'receiptId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['receipt'] as _i15.ReceiptEndpoint)
                  .getReceiptItems(
                    session,
                    params['receiptId'],
                  ),
        ),
        'getReceiptPayments': _i1.MethodConnector(
          name: 'getReceiptPayments',
          params: {
            'receiptId': _i1.ParameterDescription(
              name: 'receiptId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['receipt'] as _i15.ReceiptEndpoint)
                  .getReceiptPayments(
                    session,
                    params['receiptId'],
                  ),
        ),
        'createReceipt': _i1.MethodConnector(
          name: 'createReceipt',
          params: {
            'receipt': _i1.ParameterDescription(
              name: 'receipt',
              type: _i1.getType<_i44.Receipt>(),
              nullable: false,
            ),
            'items': _i1.ParameterDescription(
              name: 'items',
              type: _i1.getType<List<_i45.ReceiptItem>>(),
              nullable: false,
            ),
            'payments': _i1.ParameterDescription(
              name: 'payments',
              type: _i1.getType<List<_i46.Payment>>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['receipt'] as _i15.ReceiptEndpoint).createReceipt(
                    session,
                    params['receipt'],
                    params['items'],
                    params['payments'],
                  ),
        ),
        'updateReceiptStatus': _i1.MethodConnector(
          name: 'updateReceiptStatus',
          params: {
            'receiptId': _i1.ParameterDescription(
              name: 'receiptId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['receipt'] as _i15.ReceiptEndpoint)
                  .updateReceiptStatus(
                    session,
                    params['receiptId'],
                    params['status'],
                  ),
        ),
      },
    );
    connectors['report'] = _i1.EndpointConnector(
      name: 'report',
      endpoint: endpoints['report']!,
      methodConnectors: {
        'salesInRange': _i1.MethodConnector(
          name: 'salesInRange',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'from': _i1.ParameterDescription(
              name: 'from',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'to': _i1.ParameterDescription(
              name: 'to',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _i16.ReportEndpoint).salesInRange(
                    session,
                    params['storeId'],
                    params['from'],
                    params['to'],
                  ),
        ),
        'topSellingItems': _i1.MethodConnector(
          name: 'topSellingItems',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _i16.ReportEndpoint).topSellingItems(
                    session,
                    params['storeId'],
                    limit: params['limit'],
                  ),
        ),
        'expensesInRange': _i1.MethodConnector(
          name: 'expensesInRange',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'from': _i1.ParameterDescription(
              name: 'from',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'to': _i1.ParameterDescription(
              name: 'to',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _i16.ReportEndpoint).expensesInRange(
                    session,
                    params['storeId'],
                    params['from'],
                    params['to'],
                  ),
        ),
        'lowStockItems': _i1.MethodConnector(
          name: 'lowStockItems',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _i16.ReportEndpoint).lowStockItems(
                    session,
                    params['storeId'],
                  ),
        ),
      },
    );
    connectors['shift'] = _i1.EndpointConnector(
      name: 'shift',
      endpoint: endpoints['shift']!,
      methodConnectors: {
        'listShifts': _i1.MethodConnector(
          name: 'listShifts',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'from': _i1.ParameterDescription(
              name: 'from',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'to': _i1.ParameterDescription(
              name: 'to',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shift'] as _i17.ShiftEndpoint).listShifts(
                session,
                params['storeId'],
                from: params['from'],
                to: params['to'],
                limit: params['limit'],
                offset: params['offset'],
              ),
        ),
        'getShift': _i1.MethodConnector(
          name: 'getShift',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shift'] as _i17.ShiftEndpoint).getShift(
                session,
                params['id'],
              ),
        ),
        'saveShift': _i1.MethodConnector(
          name: 'saveShift',
          params: {
            'shift': _i1.ParameterDescription(
              name: 'shift',
              type: _i1.getType<_i47.Shift>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shift'] as _i17.ShiftEndpoint).saveShift(
                session,
                params['shift'],
              ),
        ),
        'getCashMovements': _i1.MethodConnector(
          name: 'getCashMovements',
          params: {
            'shiftId': _i1.ParameterDescription(
              name: 'shiftId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['shift'] as _i17.ShiftEndpoint).getCashMovements(
                    session,
                    params['shiftId'],
                  ),
        ),
        'saveCashMovement': _i1.MethodConnector(
          name: 'saveCashMovement',
          params: {
            'movement': _i1.ParameterDescription(
              name: 'movement',
              type: _i1.getType<_i48.CashMovement>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['shift'] as _i17.ShiftEndpoint).saveCashMovement(
                    session,
                    params['movement'],
                  ),
        ),
      },
    );
    connectors['store'] = _i1.EndpointConnector(
      name: 'store',
      endpoint: endpoints['store']!,
      methodConnectors: {
        'listStores': _i1.MethodConnector(
          name: 'listStores',
          params: {
            'accountId': _i1.ParameterDescription(
              name: 'accountId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['store'] as _i18.StoreEndpoint).listStores(
                session,
                params['accountId'],
              ),
        ),
        'getStore': _i1.MethodConnector(
          name: 'getStore',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['store'] as _i18.StoreEndpoint).getStore(
                session,
                params['id'],
              ),
        ),
        'saveStore': _i1.MethodConnector(
          name: 'saveStore',
          params: {
            'store': _i1.ParameterDescription(
              name: 'store',
              type: _i1.getType<_i49.Store>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['store'] as _i18.StoreEndpoint).saveStore(
                session,
                params['store'],
              ),
        ),
        'deleteStore': _i1.MethodConnector(
          name: 'deleteStore',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['store'] as _i18.StoreEndpoint).deleteStore(
                session,
                params['id'],
              ),
        ),
        'getSettings': _i1.MethodConnector(
          name: 'getSettings',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['store'] as _i18.StoreEndpoint).getSettings(
                session,
                params['storeId'],
              ),
        ),
        'saveSetting': _i1.MethodConnector(
          name: 'saveSetting',
          params: {
            'setting': _i1.ParameterDescription(
              name: 'setting',
              type: _i1.getType<_i50.Setting>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['store'] as _i18.StoreEndpoint).saveSetting(
                session,
                params['setting'],
              ),
        ),
      },
    );
    connectors['sync'] = _i1.EndpointConnector(
      name: 'sync',
      endpoint: endpoints['sync']!,
      methodConnectors: {
        'push': _i1.MethodConnector(
          name: 'push',
          params: {
            'request': _i1.ParameterDescription(
              name: 'request',
              type: _i1.getType<_i51.SyncRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['sync'] as _i19.SyncEndpoint).push(
                session,
                params['request'],
              ),
        ),
        'pull': _i1.MethodConnector(
          name: 'pull',
          params: {
            'storeId': _i1.ParameterDescription(
              name: 'storeId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'since': _i1.ParameterDescription(
              name: 'since',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['sync'] as _i19.SyncEndpoint).pull(
                session,
                params['storeId'],
                params['since'],
              ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _i52.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _i53.Endpoints()
      ..initializeEndpoints(server);
  }
}
