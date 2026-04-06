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
import 'package:serverpod/protocol.dart' as _i2;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i3;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i4;
import 'accounts/account.dart' as _i5;
import 'accounts/account_store.dart' as _i6;
import 'accounts/api_key.dart' as _i7;
import 'accounts/subscription.dart' as _i8;
import 'accounts/webhook.dart' as _i9;
import 'audit/audit_log.dart' as _i10;
import 'customers/customer.dart' as _i11;
import 'customers/loyalty_settings.dart' as _i12;
import 'customers/loyalty_transaction.dart' as _i13;
import 'employees/employee.dart' as _i14;
import 'employees/employee_role.dart' as _i15;
import 'employees/time_entry.dart' as _i16;
import 'expenses/expense.dart' as _i17;
import 'expenses/expense_category.dart' as _i18;
import 'greetings/greeting.dart' as _i19;
import 'inventory/inventory_count.dart' as _i20;
import 'inventory/inventory_count_item.dart' as _i21;
import 'inventory/inventory_level.dart' as _i22;
import 'inventory/stock_adjustment.dart' as _i23;
import 'items/category.dart' as _i24;
import 'items/item.dart' as _i25;
import 'items/item_modifier_group.dart' as _i26;
import 'items/modifier.dart' as _i27;
import 'items/modifier_group.dart' as _i28;
import 'items/variant.dart' as _i29;
import 'items/variant_group.dart' as _i30;
import 'production/production_log.dart' as _i31;
import 'production/recipe.dart' as _i32;
import 'production/recipe_item.dart' as _i33;
import 'purchasing/purchase_order.dart' as _i34;
import 'purchasing/purchase_order_item.dart' as _i35;
import 'purchasing/supplier.dart' as _i36;
import 'purchasing/transfer_order.dart' as _i37;
import 'purchasing/transfer_order_item.dart' as _i38;
import 'restaurant/kds_routing.dart' as _i39;
import 'restaurant/open_ticket.dart' as _i40;
import 'restaurant/open_ticket_item.dart' as _i41;
import 'restaurant/restaurant_table.dart' as _i42;
import 'sales/payment.dart' as _i43;
import 'sales/receipt.dart' as _i44;
import 'sales/receipt_item.dart' as _i45;
import 'shifts/cash_movement.dart' as _i46;
import 'shifts/shift.dart' as _i47;
import 'stores/setting.dart' as _i48;
import 'stores/store.dart' as _i49;
import 'sync/sync_record.dart' as _i50;
import 'sync/sync_request.dart' as _i51;
import 'sync/sync_response.dart' as _i52;
import 'tax/item_tax_rate.dart' as _i53;
import 'tax/tax_rate.dart' as _i54;
import 'package:lumluay_server/src/generated/accounts/account_store.dart'
    as _i55;
import 'package:lumluay_server/src/generated/audit/audit_log.dart' as _i56;
import 'package:lumluay_server/src/generated/customers/customer.dart' as _i57;
import 'package:lumluay_server/src/generated/customers/loyalty_transaction.dart'
    as _i58;
import 'package:lumluay_server/src/generated/employees/employee.dart' as _i59;
import 'package:lumluay_server/src/generated/employees/employee_role.dart'
    as _i60;
import 'package:lumluay_server/src/generated/employees/time_entry.dart' as _i61;
import 'package:lumluay_server/src/generated/accounts/api_key.dart' as _i62;
import 'package:lumluay_server/src/generated/accounts/webhook.dart' as _i63;
import 'package:lumluay_server/src/generated/expenses/expense.dart' as _i64;
import 'package:lumluay_server/src/generated/expenses/expense_category.dart'
    as _i65;
import 'package:lumluay_server/src/generated/inventory/inventory_level.dart'
    as _i66;
import 'package:lumluay_server/src/generated/inventory/inventory_count_item.dart'
    as _i67;
import 'package:lumluay_server/src/generated/purchasing/purchase_order.dart'
    as _i68;
import 'package:lumluay_server/src/generated/purchasing/transfer_order.dart'
    as _i69;
import 'package:lumluay_server/src/generated/items/item.dart' as _i70;
import 'package:lumluay_server/src/generated/items/category.dart' as _i71;
import 'package:lumluay_server/src/generated/items/variant.dart' as _i72;
import 'package:lumluay_server/src/generated/items/variant_group.dart' as _i73;
import 'package:lumluay_server/src/generated/items/modifier_group.dart' as _i74;
import 'package:lumluay_server/src/generated/items/modifier.dart' as _i75;
import 'package:lumluay_server/src/generated/restaurant/restaurant_table.dart'
    as _i76;
import 'package:lumluay_server/src/generated/restaurant/open_ticket.dart'
    as _i77;
import 'package:lumluay_server/src/generated/restaurant/open_ticket_item.dart'
    as _i78;
import 'package:lumluay_server/src/generated/restaurant/kds_routing.dart'
    as _i79;
import 'package:lumluay_server/src/generated/sales/receipt.dart' as _i80;
import 'package:lumluay_server/src/generated/sales/receipt_item.dart' as _i81;
import 'package:lumluay_server/src/generated/sales/payment.dart' as _i82;
import 'package:lumluay_server/src/generated/shifts/shift.dart' as _i83;
import 'package:lumluay_server/src/generated/shifts/cash_movement.dart' as _i84;
import 'package:lumluay_server/src/generated/stores/store.dart' as _i85;
import 'package:lumluay_server/src/generated/stores/setting.dart' as _i86;
export 'accounts/account.dart';
export 'accounts/account_store.dart';
export 'accounts/api_key.dart';
export 'accounts/subscription.dart';
export 'accounts/webhook.dart';
export 'audit/audit_log.dart';
export 'customers/customer.dart';
export 'customers/loyalty_settings.dart';
export 'customers/loyalty_transaction.dart';
export 'employees/employee.dart';
export 'employees/employee_role.dart';
export 'employees/time_entry.dart';
export 'expenses/expense.dart';
export 'expenses/expense_category.dart';
export 'greetings/greeting.dart';
export 'inventory/inventory_count.dart';
export 'inventory/inventory_count_item.dart';
export 'inventory/inventory_level.dart';
export 'inventory/stock_adjustment.dart';
export 'items/category.dart';
export 'items/item.dart';
export 'items/item_modifier_group.dart';
export 'items/modifier.dart';
export 'items/modifier_group.dart';
export 'items/variant.dart';
export 'items/variant_group.dart';
export 'production/production_log.dart';
export 'production/recipe.dart';
export 'production/recipe_item.dart';
export 'purchasing/purchase_order.dart';
export 'purchasing/purchase_order_item.dart';
export 'purchasing/supplier.dart';
export 'purchasing/transfer_order.dart';
export 'purchasing/transfer_order_item.dart';
export 'restaurant/kds_routing.dart';
export 'restaurant/open_ticket.dart';
export 'restaurant/open_ticket_item.dart';
export 'restaurant/restaurant_table.dart';
export 'sales/payment.dart';
export 'sales/receipt.dart';
export 'sales/receipt_item.dart';
export 'shifts/cash_movement.dart';
export 'shifts/shift.dart';
export 'stores/setting.dart';
export 'stores/store.dart';
export 'sync/sync_record.dart';
export 'sync/sync_request.dart';
export 'sync/sync_response.dart';
export 'tax/item_tax_rate.dart';
export 'tax/tax_rate.dart';

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
    _i2.TableDefinition(
      name: 'account_stores',
      dartName: 'AccountStore',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'account_stores_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'accountId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'account_stores_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'acct_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'accountId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'accounts',
      dartName: 'Account',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'accounts_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'uuid',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'email',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'passwordHash',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'accounts_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'account_email_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'account_uuid_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'uuid',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'api_keys',
      dartName: 'ApiKey',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'api_keys_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'accountId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'keyHash',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'permissions',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'active',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'api_keys_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'api_key_hash_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'keyHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'audit_logs',
      dartName: 'AuditLog',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'audit_logs_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'employeeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'action',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'entityType',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'entityId',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'oldValues',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'newValues',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'ipAddress',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'audit_logs_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'audit_store_created_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'audit_entity_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'entityType',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'entityId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'cash_movements',
      dartName: 'CashMovement',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'cash_movements_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'shiftId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'type',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'amount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'reason',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'cash_movements_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'cash_movement_shift_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'shiftId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'categories',
      dartName: 'Category',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'categories_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'color',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'icon',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'active',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'categories_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'category_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'customers',
      dartName: 'Customer',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'customers_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'phone',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'email',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'address',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'notes',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'loyaltyPoints',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'totalSpent',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'visitCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'birthday',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'customers_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'customer_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'customer_phone_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'phone',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'employee_roles',
      dartName: 'EmployeeRole',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'employee_roles_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'permissions',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'employee_roles_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'employees',
      dartName: 'Employee',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'employees_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'pinHash',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'pinSalt',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'roleId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'active',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'employees_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'employee_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'expense_categories',
      dartName: 'ExpenseCategory',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'expense_categories_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'icon',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'expense_categories_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'expenses',
      dartName: 'Expense',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'expenses_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'categoryId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'amount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'currency',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'LAK\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'date',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'employeeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'receiptImagePath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'expenses_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'expense_store_date_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'date',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'inventory_count_items',
      dartName: 'InventoryCountItem',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'inventory_count_items_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'countId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'variantId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'expectedQty',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'countedQty',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'inventory_count_items_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'inventory_counts',
      dartName: 'InventoryCount',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'inventory_counts_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'in_progress\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'completedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'inventory_counts_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'inventory_levels',
      dartName: 'InventoryLevel',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'inventory_levels_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'variantId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'quantity',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'lowStockThreshold',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'inventory_levels_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'inv_level_item_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'itemId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'item_modifier_groups',
      dartName: 'ItemModifierGroup',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'item_modifier_groups_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'modifierGroupId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'item_modifier_groups_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'item_modifier_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'itemId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'modifierGroupId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'item_tax_rates',
      dartName: 'ItemTaxRate',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'item_tax_rates_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'taxRateId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'item_tax_rates_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'item_tax_rate_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'itemId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'taxRateId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'items',
      dartName: 'Item',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'items_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'categoryId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sku',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'barcode',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'price',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'cost',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'taxGroupId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'trackStock',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'soldByWeight',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'imagePath',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'active',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'items_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'item_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'item_barcode_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'barcode',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'item_sku_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'sku',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'kds_routing',
      dartName: 'KdsRouting',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'kds_routing_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'categoryId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'station',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'kitchen\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'kds_routing_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'loyalty_settings',
      dartName: 'LoyaltySetting',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'loyalty_settings_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'pointsPerCurrency',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1',
        ),
        _i2.ColumnDefinition(
          name: 'currencyPerPoint',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'loyalty_settings_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'loyalty_transactions',
      dartName: 'LoyaltyTransaction',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'loyalty_transactions_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'customerId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'receiptId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'points',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'type',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'loyalty_transactions_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'loyalty_tx_customer_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'customerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'modifier_groups',
      dartName: 'ModifierGroup',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'modifier_groups_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'minSelect',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'maxSelect',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'modifier_groups_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'modifiers',
      dartName: 'Modifier',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'modifiers_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'modifierGroupId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'priceAdjustment',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'modifiers_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'open_ticket_items',
      dartName: 'OpenTicketItem',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'open_ticket_items_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'ticketId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'variantId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'quantity',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1',
        ),
        _i2.ColumnDefinition(
          name: 'unitPrice',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'discount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'total',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'modifiers',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'notes',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'kdsStatus',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'pending\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'kdsStation',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'open_ticket_items_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'open_ticket_item_ticket_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'ticketId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'open_tickets',
      dartName: 'OpenTicket',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'open_tickets_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'employeeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'customerId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'tableId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'ticketName',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'diningOption',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'dine_in\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'subtotal',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'discountTotal',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'taxTotal',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'total',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'open\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'open_tickets_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'open_ticket_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'payments',
      dartName: 'Payment',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'payments_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'receiptId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'method',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'cash\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'amount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'currency',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'LAK\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'reference',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'payments_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'payment_receipt_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'receiptId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'production_logs',
      dartName: 'ProductionLog',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'production_logs_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'recipeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'quantityProduced',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'employeeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'notes',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'production_logs_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'purchase_order_items',
      dartName: 'PurchaseOrderItem',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'purchase_order_items_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'poId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'variantId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'quantity',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'cost',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'purchase_order_items_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'purchase_orders',
      dartName: 'PurchaseOrder',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'purchase_orders_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'supplierId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'draft\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'total',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'currency',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'LAK\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'purchase_orders_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'receipt_items',
      dartName: 'ReceiptItem',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'receipt_items_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'receiptId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'variantId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'quantity',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1',
        ),
        _i2.ColumnDefinition(
          name: 'unitPrice',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'discount',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'tax',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'total',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'modifiers',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'notes',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'receipt_items_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'receipt_item_receipt_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'receiptId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'receipts',
      dartName: 'Receipt',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'receipts_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'receiptNumber',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'employeeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'customerId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'subtotal',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'discountTotal',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'taxTotal',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'total',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'currency',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'LAK\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'exchangeRate',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1',
        ),
        _i2.ColumnDefinition(
          name: 'diningOption',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'dine_in\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'completed\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'receipts_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'receipt_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'receipt_created_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'receipt_employee_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'employeeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'receipt_customer_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'customerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'recipe_items',
      dartName: 'RecipeItem',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'recipe_items_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'recipeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'ingredientItemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'quantity',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'recipe_items_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'recipes',
      dartName: 'Recipe',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'recipes_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'finishedItemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'outputQuantity',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1',
        ),
        _i2.ColumnDefinition(
          name: 'notes',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'active',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'recipes_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'restaurant_tables',
      dartName: 'RestaurantTable',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'restaurant_tables_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'seats',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '4',
        ),
        _i2.ColumnDefinition(
          name: 'zone',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'posX',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'posY',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'available\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'restaurant_tables_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'rest_table_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'settings',
      dartName: 'Setting',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'settings_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'key',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'value',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'settings_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'setting_store_key_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'key',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'shifts',
      dartName: 'Shift',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'shifts_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'employeeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'openedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'closedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'openingCash',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'closingCash',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'expectedCash',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'shifts_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'shift_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'shift_employee_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'employeeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'stock_adjustments',
      dartName: 'StockAdjustment',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'stock_adjustments_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'variantId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'quantityChange',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'reason',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'employeeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'stock_adjustments_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'stock_adj_store_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'stores',
      dartName: 'Store',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'stores_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'uuid',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'address',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'phone',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'currency',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'LAK\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'timezone',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'Asia/Vientiane\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'logo',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'secondaryCurrencies',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'exchangeRates',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'stores_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'store_uuid_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'uuid',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'subscriptions',
      dartName: 'Subscription',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'subscriptions_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'accountId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'plan',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'free\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'active\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'activatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'expiresAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'activatedByAdmin',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'subscriptions_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'sub_account_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'accountId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'suppliers',
      dartName: 'Supplier',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'suppliers_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'phone',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'email',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'address',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'suppliers_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'tax_rates',
      dartName: 'TaxRate',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'tax_rates_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'storeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'rate',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'isInclusive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'isDefault',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'country',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'LA\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'tax_rates_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'time_entries',
      dartName: 'TimeEntry',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'time_entries_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'employeeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'clockIn',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'clockOut',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'time_entries_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'transfer_order_items',
      dartName: 'TransferOrderItem',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'transfer_order_items_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'transferId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'variantId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'quantity',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'transfer_order_items_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'transfer_orders',
      dartName: 'TransferOrder',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'transfer_orders_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'fromStoreId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'toStoreId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'pending\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'transfer_orders_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'variant_groups',
      dartName: 'VariantGroup',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'variant_groups_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'variant_groups_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'variants',
      dartName: 'Variant',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'variants_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'variantGroupId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'itemId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sku',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'barcode',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'price',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'cost',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'variants_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'variant_item_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'itemId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'webhooks',
      dartName: 'Webhook',
      schema: 'public',
      module: 'lumluay',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'webhooks_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'accountId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'url',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'events',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'active',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'secret',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'webhooks_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    ..._i3.Protocol.targetTableDefinitions,
    ..._i4.Protocol.targetTableDefinitions,
    ..._i2.Protocol.targetTableDefinitions,
  ];

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i5.Account) {
      return _i5.Account.fromJson(data) as T;
    }
    if (t == _i6.AccountStore) {
      return _i6.AccountStore.fromJson(data) as T;
    }
    if (t == _i7.ApiKey) {
      return _i7.ApiKey.fromJson(data) as T;
    }
    if (t == _i8.Subscription) {
      return _i8.Subscription.fromJson(data) as T;
    }
    if (t == _i9.Webhook) {
      return _i9.Webhook.fromJson(data) as T;
    }
    if (t == _i10.AuditLog) {
      return _i10.AuditLog.fromJson(data) as T;
    }
    if (t == _i11.Customer) {
      return _i11.Customer.fromJson(data) as T;
    }
    if (t == _i12.LoyaltySetting) {
      return _i12.LoyaltySetting.fromJson(data) as T;
    }
    if (t == _i13.LoyaltyTransaction) {
      return _i13.LoyaltyTransaction.fromJson(data) as T;
    }
    if (t == _i14.Employee) {
      return _i14.Employee.fromJson(data) as T;
    }
    if (t == _i15.EmployeeRole) {
      return _i15.EmployeeRole.fromJson(data) as T;
    }
    if (t == _i16.TimeEntry) {
      return _i16.TimeEntry.fromJson(data) as T;
    }
    if (t == _i17.Expense) {
      return _i17.Expense.fromJson(data) as T;
    }
    if (t == _i18.ExpenseCategory) {
      return _i18.ExpenseCategory.fromJson(data) as T;
    }
    if (t == _i19.Greeting) {
      return _i19.Greeting.fromJson(data) as T;
    }
    if (t == _i20.InventoryCount) {
      return _i20.InventoryCount.fromJson(data) as T;
    }
    if (t == _i21.InventoryCountItem) {
      return _i21.InventoryCountItem.fromJson(data) as T;
    }
    if (t == _i22.InventoryLevel) {
      return _i22.InventoryLevel.fromJson(data) as T;
    }
    if (t == _i23.StockAdjustment) {
      return _i23.StockAdjustment.fromJson(data) as T;
    }
    if (t == _i24.Category) {
      return _i24.Category.fromJson(data) as T;
    }
    if (t == _i25.Item) {
      return _i25.Item.fromJson(data) as T;
    }
    if (t == _i26.ItemModifierGroup) {
      return _i26.ItemModifierGroup.fromJson(data) as T;
    }
    if (t == _i27.Modifier) {
      return _i27.Modifier.fromJson(data) as T;
    }
    if (t == _i28.ModifierGroup) {
      return _i28.ModifierGroup.fromJson(data) as T;
    }
    if (t == _i29.Variant) {
      return _i29.Variant.fromJson(data) as T;
    }
    if (t == _i30.VariantGroup) {
      return _i30.VariantGroup.fromJson(data) as T;
    }
    if (t == _i31.ProductionLog) {
      return _i31.ProductionLog.fromJson(data) as T;
    }
    if (t == _i32.Recipe) {
      return _i32.Recipe.fromJson(data) as T;
    }
    if (t == _i33.RecipeItem) {
      return _i33.RecipeItem.fromJson(data) as T;
    }
    if (t == _i34.PurchaseOrder) {
      return _i34.PurchaseOrder.fromJson(data) as T;
    }
    if (t == _i35.PurchaseOrderItem) {
      return _i35.PurchaseOrderItem.fromJson(data) as T;
    }
    if (t == _i36.Supplier) {
      return _i36.Supplier.fromJson(data) as T;
    }
    if (t == _i37.TransferOrder) {
      return _i37.TransferOrder.fromJson(data) as T;
    }
    if (t == _i38.TransferOrderItem) {
      return _i38.TransferOrderItem.fromJson(data) as T;
    }
    if (t == _i39.KdsRouting) {
      return _i39.KdsRouting.fromJson(data) as T;
    }
    if (t == _i40.OpenTicket) {
      return _i40.OpenTicket.fromJson(data) as T;
    }
    if (t == _i41.OpenTicketItem) {
      return _i41.OpenTicketItem.fromJson(data) as T;
    }
    if (t == _i42.RestaurantTable) {
      return _i42.RestaurantTable.fromJson(data) as T;
    }
    if (t == _i43.Payment) {
      return _i43.Payment.fromJson(data) as T;
    }
    if (t == _i44.Receipt) {
      return _i44.Receipt.fromJson(data) as T;
    }
    if (t == _i45.ReceiptItem) {
      return _i45.ReceiptItem.fromJson(data) as T;
    }
    if (t == _i46.CashMovement) {
      return _i46.CashMovement.fromJson(data) as T;
    }
    if (t == _i47.Shift) {
      return _i47.Shift.fromJson(data) as T;
    }
    if (t == _i48.Setting) {
      return _i48.Setting.fromJson(data) as T;
    }
    if (t == _i49.Store) {
      return _i49.Store.fromJson(data) as T;
    }
    if (t == _i50.SyncRecord) {
      return _i50.SyncRecord.fromJson(data) as T;
    }
    if (t == _i51.SyncRequest) {
      return _i51.SyncRequest.fromJson(data) as T;
    }
    if (t == _i52.SyncResponse) {
      return _i52.SyncResponse.fromJson(data) as T;
    }
    if (t == _i53.ItemTaxRate) {
      return _i53.ItemTaxRate.fromJson(data) as T;
    }
    if (t == _i54.TaxRate) {
      return _i54.TaxRate.fromJson(data) as T;
    }
    if (t == _i1.getType<_i5.Account?>()) {
      return (data != null ? _i5.Account.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.AccountStore?>()) {
      return (data != null ? _i6.AccountStore.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.ApiKey?>()) {
      return (data != null ? _i7.ApiKey.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Subscription?>()) {
      return (data != null ? _i8.Subscription.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Webhook?>()) {
      return (data != null ? _i9.Webhook.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.AuditLog?>()) {
      return (data != null ? _i10.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.Customer?>()) {
      return (data != null ? _i11.Customer.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.LoyaltySetting?>()) {
      return (data != null ? _i12.LoyaltySetting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.LoyaltyTransaction?>()) {
      return (data != null ? _i13.LoyaltyTransaction.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i14.Employee?>()) {
      return (data != null ? _i14.Employee.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.EmployeeRole?>()) {
      return (data != null ? _i15.EmployeeRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.TimeEntry?>()) {
      return (data != null ? _i16.TimeEntry.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.Expense?>()) {
      return (data != null ? _i17.Expense.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.ExpenseCategory?>()) {
      return (data != null ? _i18.ExpenseCategory.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.Greeting?>()) {
      return (data != null ? _i19.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.InventoryCount?>()) {
      return (data != null ? _i20.InventoryCount.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.InventoryCountItem?>()) {
      return (data != null ? _i21.InventoryCountItem.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.InventoryLevel?>()) {
      return (data != null ? _i22.InventoryLevel.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.StockAdjustment?>()) {
      return (data != null ? _i23.StockAdjustment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.Category?>()) {
      return (data != null ? _i24.Category.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.Item?>()) {
      return (data != null ? _i25.Item.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i26.ItemModifierGroup?>()) {
      return (data != null ? _i26.ItemModifierGroup.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.Modifier?>()) {
      return (data != null ? _i27.Modifier.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i28.ModifierGroup?>()) {
      return (data != null ? _i28.ModifierGroup.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i29.Variant?>()) {
      return (data != null ? _i29.Variant.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i30.VariantGroup?>()) {
      return (data != null ? _i30.VariantGroup.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i31.ProductionLog?>()) {
      return (data != null ? _i31.ProductionLog.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.Recipe?>()) {
      return (data != null ? _i32.Recipe.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.RecipeItem?>()) {
      return (data != null ? _i33.RecipeItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i34.PurchaseOrder?>()) {
      return (data != null ? _i34.PurchaseOrder.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i35.PurchaseOrderItem?>()) {
      return (data != null ? _i35.PurchaseOrderItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i36.Supplier?>()) {
      return (data != null ? _i36.Supplier.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i37.TransferOrder?>()) {
      return (data != null ? _i37.TransferOrder.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i38.TransferOrderItem?>()) {
      return (data != null ? _i38.TransferOrderItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i39.KdsRouting?>()) {
      return (data != null ? _i39.KdsRouting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i40.OpenTicket?>()) {
      return (data != null ? _i40.OpenTicket.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i41.OpenTicketItem?>()) {
      return (data != null ? _i41.OpenTicketItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i42.RestaurantTable?>()) {
      return (data != null ? _i42.RestaurantTable.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i43.Payment?>()) {
      return (data != null ? _i43.Payment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i44.Receipt?>()) {
      return (data != null ? _i44.Receipt.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i45.ReceiptItem?>()) {
      return (data != null ? _i45.ReceiptItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i46.CashMovement?>()) {
      return (data != null ? _i46.CashMovement.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i47.Shift?>()) {
      return (data != null ? _i47.Shift.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i48.Setting?>()) {
      return (data != null ? _i48.Setting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i49.Store?>()) {
      return (data != null ? _i49.Store.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i50.SyncRecord?>()) {
      return (data != null ? _i50.SyncRecord.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i51.SyncRequest?>()) {
      return (data != null ? _i51.SyncRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i52.SyncResponse?>()) {
      return (data != null ? _i52.SyncResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i53.ItemTaxRate?>()) {
      return (data != null ? _i53.ItemTaxRate.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i54.TaxRate?>()) {
      return (data != null ? _i54.TaxRate.fromJson(data) : null) as T;
    }
    if (t == List<_i50.SyncRecord>) {
      return (data as List).map((e) => deserialize<_i50.SyncRecord>(e)).toList()
          as T;
    }
    if (t == List<_i55.AccountStore>) {
      return (data as List)
              .map((e) => deserialize<_i55.AccountStore>(e))
              .toList()
          as T;
    }
    if (t == Map<String, dynamic>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<dynamic>(v)),
          )
          as T;
    }
    if (t == List<Map<String, dynamic>>) {
      return (data as List)
              .map((e) => deserialize<Map<String, dynamic>>(e))
              .toList()
          as T;
    }
    if (t == List<_i56.AuditLog>) {
      return (data as List).map((e) => deserialize<_i56.AuditLog>(e)).toList()
          as T;
    }
    if (t == List<_i57.Customer>) {
      return (data as List).map((e) => deserialize<_i57.Customer>(e)).toList()
          as T;
    }
    if (t == List<_i58.LoyaltyTransaction>) {
      return (data as List)
              .map((e) => deserialize<_i58.LoyaltyTransaction>(e))
              .toList()
          as T;
    }
    if (t == List<_i59.Employee>) {
      return (data as List).map((e) => deserialize<_i59.Employee>(e)).toList()
          as T;
    }
    if (t == List<_i60.EmployeeRole>) {
      return (data as List)
              .map((e) => deserialize<_i60.EmployeeRole>(e))
              .toList()
          as T;
    }
    if (t == List<_i61.TimeEntry>) {
      return (data as List).map((e) => deserialize<_i61.TimeEntry>(e)).toList()
          as T;
    }
    if (t == List<_i62.ApiKey>) {
      return (data as List).map((e) => deserialize<_i62.ApiKey>(e)).toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i63.Webhook>) {
      return (data as List).map((e) => deserialize<_i63.Webhook>(e)).toList()
          as T;
    }
    if (t == List<_i64.Expense>) {
      return (data as List).map((e) => deserialize<_i64.Expense>(e)).toList()
          as T;
    }
    if (t == List<_i65.ExpenseCategory>) {
      return (data as List)
              .map((e) => deserialize<_i65.ExpenseCategory>(e))
              .toList()
          as T;
    }
    if (t == List<_i66.InventoryLevel>) {
      return (data as List)
              .map((e) => deserialize<_i66.InventoryLevel>(e))
              .toList()
          as T;
    }
    if (t == List<_i67.InventoryCountItem>) {
      return (data as List)
              .map((e) => deserialize<_i67.InventoryCountItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i68.PurchaseOrder>) {
      return (data as List)
              .map((e) => deserialize<_i68.PurchaseOrder>(e))
              .toList()
          as T;
    }
    if (t == List<_i69.TransferOrder>) {
      return (data as List)
              .map((e) => deserialize<_i69.TransferOrder>(e))
              .toList()
          as T;
    }
    if (t == List<_i70.Item>) {
      return (data as List).map((e) => deserialize<_i70.Item>(e)).toList() as T;
    }
    if (t == List<_i71.Category>) {
      return (data as List).map((e) => deserialize<_i71.Category>(e)).toList()
          as T;
    }
    if (t == List<_i72.Variant>) {
      return (data as List).map((e) => deserialize<_i72.Variant>(e)).toList()
          as T;
    }
    if (t == List<_i73.VariantGroup>) {
      return (data as List)
              .map((e) => deserialize<_i73.VariantGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_i74.ModifierGroup>) {
      return (data as List)
              .map((e) => deserialize<_i74.ModifierGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_i75.Modifier>) {
      return (data as List).map((e) => deserialize<_i75.Modifier>(e)).toList()
          as T;
    }
    if (t == List<_i76.RestaurantTable>) {
      return (data as List)
              .map((e) => deserialize<_i76.RestaurantTable>(e))
              .toList()
          as T;
    }
    if (t == List<_i77.OpenTicket>) {
      return (data as List).map((e) => deserialize<_i77.OpenTicket>(e)).toList()
          as T;
    }
    if (t == List<_i78.OpenTicketItem>) {
      return (data as List)
              .map((e) => deserialize<_i78.OpenTicketItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i79.KdsRouting>) {
      return (data as List).map((e) => deserialize<_i79.KdsRouting>(e)).toList()
          as T;
    }
    if (t == List<_i80.Receipt>) {
      return (data as List).map((e) => deserialize<_i80.Receipt>(e)).toList()
          as T;
    }
    if (t == List<_i81.ReceiptItem>) {
      return (data as List)
              .map((e) => deserialize<_i81.ReceiptItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i82.Payment>) {
      return (data as List).map((e) => deserialize<_i82.Payment>(e)).toList()
          as T;
    }
    if (t == List<_i83.Shift>) {
      return (data as List).map((e) => deserialize<_i83.Shift>(e)).toList()
          as T;
    }
    if (t == List<_i84.CashMovement>) {
      return (data as List)
              .map((e) => deserialize<_i84.CashMovement>(e))
              .toList()
          as T;
    }
    if (t == List<_i85.Store>) {
      return (data as List).map((e) => deserialize<_i85.Store>(e)).toList()
          as T;
    }
    if (t == List<_i86.Setting>) {
      return (data as List).map((e) => deserialize<_i86.Setting>(e)).toList()
          as T;
    }
    try {
      return _i3.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i4.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i2.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i5.Account => 'Account',
      _i6.AccountStore => 'AccountStore',
      _i7.ApiKey => 'ApiKey',
      _i8.Subscription => 'Subscription',
      _i9.Webhook => 'Webhook',
      _i10.AuditLog => 'AuditLog',
      _i11.Customer => 'Customer',
      _i12.LoyaltySetting => 'LoyaltySetting',
      _i13.LoyaltyTransaction => 'LoyaltyTransaction',
      _i14.Employee => 'Employee',
      _i15.EmployeeRole => 'EmployeeRole',
      _i16.TimeEntry => 'TimeEntry',
      _i17.Expense => 'Expense',
      _i18.ExpenseCategory => 'ExpenseCategory',
      _i19.Greeting => 'Greeting',
      _i20.InventoryCount => 'InventoryCount',
      _i21.InventoryCountItem => 'InventoryCountItem',
      _i22.InventoryLevel => 'InventoryLevel',
      _i23.StockAdjustment => 'StockAdjustment',
      _i24.Category => 'Category',
      _i25.Item => 'Item',
      _i26.ItemModifierGroup => 'ItemModifierGroup',
      _i27.Modifier => 'Modifier',
      _i28.ModifierGroup => 'ModifierGroup',
      _i29.Variant => 'Variant',
      _i30.VariantGroup => 'VariantGroup',
      _i31.ProductionLog => 'ProductionLog',
      _i32.Recipe => 'Recipe',
      _i33.RecipeItem => 'RecipeItem',
      _i34.PurchaseOrder => 'PurchaseOrder',
      _i35.PurchaseOrderItem => 'PurchaseOrderItem',
      _i36.Supplier => 'Supplier',
      _i37.TransferOrder => 'TransferOrder',
      _i38.TransferOrderItem => 'TransferOrderItem',
      _i39.KdsRouting => 'KdsRouting',
      _i40.OpenTicket => 'OpenTicket',
      _i41.OpenTicketItem => 'OpenTicketItem',
      _i42.RestaurantTable => 'RestaurantTable',
      _i43.Payment => 'Payment',
      _i44.Receipt => 'Receipt',
      _i45.ReceiptItem => 'ReceiptItem',
      _i46.CashMovement => 'CashMovement',
      _i47.Shift => 'Shift',
      _i48.Setting => 'Setting',
      _i49.Store => 'Store',
      _i50.SyncRecord => 'SyncRecord',
      _i51.SyncRequest => 'SyncRequest',
      _i52.SyncResponse => 'SyncResponse',
      _i53.ItemTaxRate => 'ItemTaxRate',
      _i54.TaxRate => 'TaxRate',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('lumluay.', '');
    }

    switch (data) {
      case _i5.Account():
        return 'Account';
      case _i6.AccountStore():
        return 'AccountStore';
      case _i7.ApiKey():
        return 'ApiKey';
      case _i8.Subscription():
        return 'Subscription';
      case _i9.Webhook():
        return 'Webhook';
      case _i10.AuditLog():
        return 'AuditLog';
      case _i11.Customer():
        return 'Customer';
      case _i12.LoyaltySetting():
        return 'LoyaltySetting';
      case _i13.LoyaltyTransaction():
        return 'LoyaltyTransaction';
      case _i14.Employee():
        return 'Employee';
      case _i15.EmployeeRole():
        return 'EmployeeRole';
      case _i16.TimeEntry():
        return 'TimeEntry';
      case _i17.Expense():
        return 'Expense';
      case _i18.ExpenseCategory():
        return 'ExpenseCategory';
      case _i19.Greeting():
        return 'Greeting';
      case _i20.InventoryCount():
        return 'InventoryCount';
      case _i21.InventoryCountItem():
        return 'InventoryCountItem';
      case _i22.InventoryLevel():
        return 'InventoryLevel';
      case _i23.StockAdjustment():
        return 'StockAdjustment';
      case _i24.Category():
        return 'Category';
      case _i25.Item():
        return 'Item';
      case _i26.ItemModifierGroup():
        return 'ItemModifierGroup';
      case _i27.Modifier():
        return 'Modifier';
      case _i28.ModifierGroup():
        return 'ModifierGroup';
      case _i29.Variant():
        return 'Variant';
      case _i30.VariantGroup():
        return 'VariantGroup';
      case _i31.ProductionLog():
        return 'ProductionLog';
      case _i32.Recipe():
        return 'Recipe';
      case _i33.RecipeItem():
        return 'RecipeItem';
      case _i34.PurchaseOrder():
        return 'PurchaseOrder';
      case _i35.PurchaseOrderItem():
        return 'PurchaseOrderItem';
      case _i36.Supplier():
        return 'Supplier';
      case _i37.TransferOrder():
        return 'TransferOrder';
      case _i38.TransferOrderItem():
        return 'TransferOrderItem';
      case _i39.KdsRouting():
        return 'KdsRouting';
      case _i40.OpenTicket():
        return 'OpenTicket';
      case _i41.OpenTicketItem():
        return 'OpenTicketItem';
      case _i42.RestaurantTable():
        return 'RestaurantTable';
      case _i43.Payment():
        return 'Payment';
      case _i44.Receipt():
        return 'Receipt';
      case _i45.ReceiptItem():
        return 'ReceiptItem';
      case _i46.CashMovement():
        return 'CashMovement';
      case _i47.Shift():
        return 'Shift';
      case _i48.Setting():
        return 'Setting';
      case _i49.Store():
        return 'Store';
      case _i50.SyncRecord():
        return 'SyncRecord';
      case _i51.SyncRequest():
        return 'SyncRequest';
      case _i52.SyncResponse():
        return 'SyncResponse';
      case _i53.ItemTaxRate():
        return 'ItemTaxRate';
      case _i54.TaxRate():
        return 'TaxRate';
    }
    className = _i2.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod.$className';
    }
    className = _i3.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i4.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Account') {
      return deserialize<_i5.Account>(data['data']);
    }
    if (dataClassName == 'AccountStore') {
      return deserialize<_i6.AccountStore>(data['data']);
    }
    if (dataClassName == 'ApiKey') {
      return deserialize<_i7.ApiKey>(data['data']);
    }
    if (dataClassName == 'Subscription') {
      return deserialize<_i8.Subscription>(data['data']);
    }
    if (dataClassName == 'Webhook') {
      return deserialize<_i9.Webhook>(data['data']);
    }
    if (dataClassName == 'AuditLog') {
      return deserialize<_i10.AuditLog>(data['data']);
    }
    if (dataClassName == 'Customer') {
      return deserialize<_i11.Customer>(data['data']);
    }
    if (dataClassName == 'LoyaltySetting') {
      return deserialize<_i12.LoyaltySetting>(data['data']);
    }
    if (dataClassName == 'LoyaltyTransaction') {
      return deserialize<_i13.LoyaltyTransaction>(data['data']);
    }
    if (dataClassName == 'Employee') {
      return deserialize<_i14.Employee>(data['data']);
    }
    if (dataClassName == 'EmployeeRole') {
      return deserialize<_i15.EmployeeRole>(data['data']);
    }
    if (dataClassName == 'TimeEntry') {
      return deserialize<_i16.TimeEntry>(data['data']);
    }
    if (dataClassName == 'Expense') {
      return deserialize<_i17.Expense>(data['data']);
    }
    if (dataClassName == 'ExpenseCategory') {
      return deserialize<_i18.ExpenseCategory>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i19.Greeting>(data['data']);
    }
    if (dataClassName == 'InventoryCount') {
      return deserialize<_i20.InventoryCount>(data['data']);
    }
    if (dataClassName == 'InventoryCountItem') {
      return deserialize<_i21.InventoryCountItem>(data['data']);
    }
    if (dataClassName == 'InventoryLevel') {
      return deserialize<_i22.InventoryLevel>(data['data']);
    }
    if (dataClassName == 'StockAdjustment') {
      return deserialize<_i23.StockAdjustment>(data['data']);
    }
    if (dataClassName == 'Category') {
      return deserialize<_i24.Category>(data['data']);
    }
    if (dataClassName == 'Item') {
      return deserialize<_i25.Item>(data['data']);
    }
    if (dataClassName == 'ItemModifierGroup') {
      return deserialize<_i26.ItemModifierGroup>(data['data']);
    }
    if (dataClassName == 'Modifier') {
      return deserialize<_i27.Modifier>(data['data']);
    }
    if (dataClassName == 'ModifierGroup') {
      return deserialize<_i28.ModifierGroup>(data['data']);
    }
    if (dataClassName == 'Variant') {
      return deserialize<_i29.Variant>(data['data']);
    }
    if (dataClassName == 'VariantGroup') {
      return deserialize<_i30.VariantGroup>(data['data']);
    }
    if (dataClassName == 'ProductionLog') {
      return deserialize<_i31.ProductionLog>(data['data']);
    }
    if (dataClassName == 'Recipe') {
      return deserialize<_i32.Recipe>(data['data']);
    }
    if (dataClassName == 'RecipeItem') {
      return deserialize<_i33.RecipeItem>(data['data']);
    }
    if (dataClassName == 'PurchaseOrder') {
      return deserialize<_i34.PurchaseOrder>(data['data']);
    }
    if (dataClassName == 'PurchaseOrderItem') {
      return deserialize<_i35.PurchaseOrderItem>(data['data']);
    }
    if (dataClassName == 'Supplier') {
      return deserialize<_i36.Supplier>(data['data']);
    }
    if (dataClassName == 'TransferOrder') {
      return deserialize<_i37.TransferOrder>(data['data']);
    }
    if (dataClassName == 'TransferOrderItem') {
      return deserialize<_i38.TransferOrderItem>(data['data']);
    }
    if (dataClassName == 'KdsRouting') {
      return deserialize<_i39.KdsRouting>(data['data']);
    }
    if (dataClassName == 'OpenTicket') {
      return deserialize<_i40.OpenTicket>(data['data']);
    }
    if (dataClassName == 'OpenTicketItem') {
      return deserialize<_i41.OpenTicketItem>(data['data']);
    }
    if (dataClassName == 'RestaurantTable') {
      return deserialize<_i42.RestaurantTable>(data['data']);
    }
    if (dataClassName == 'Payment') {
      return deserialize<_i43.Payment>(data['data']);
    }
    if (dataClassName == 'Receipt') {
      return deserialize<_i44.Receipt>(data['data']);
    }
    if (dataClassName == 'ReceiptItem') {
      return deserialize<_i45.ReceiptItem>(data['data']);
    }
    if (dataClassName == 'CashMovement') {
      return deserialize<_i46.CashMovement>(data['data']);
    }
    if (dataClassName == 'Shift') {
      return deserialize<_i47.Shift>(data['data']);
    }
    if (dataClassName == 'Setting') {
      return deserialize<_i48.Setting>(data['data']);
    }
    if (dataClassName == 'Store') {
      return deserialize<_i49.Store>(data['data']);
    }
    if (dataClassName == 'SyncRecord') {
      return deserialize<_i50.SyncRecord>(data['data']);
    }
    if (dataClassName == 'SyncRequest') {
      return deserialize<_i51.SyncRequest>(data['data']);
    }
    if (dataClassName == 'SyncResponse') {
      return deserialize<_i52.SyncResponse>(data['data']);
    }
    if (dataClassName == 'ItemTaxRate') {
      return deserialize<_i53.ItemTaxRate>(data['data']);
    }
    if (dataClassName == 'TaxRate') {
      return deserialize<_i54.TaxRate>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _i2.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i3.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i4.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _i1.Table? getTableForType(Type t) {
    {
      var table = _i3.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i4.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i2.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i5.Account:
        return _i5.Account.t;
      case _i6.AccountStore:
        return _i6.AccountStore.t;
      case _i7.ApiKey:
        return _i7.ApiKey.t;
      case _i8.Subscription:
        return _i8.Subscription.t;
      case _i9.Webhook:
        return _i9.Webhook.t;
      case _i10.AuditLog:
        return _i10.AuditLog.t;
      case _i11.Customer:
        return _i11.Customer.t;
      case _i12.LoyaltySetting:
        return _i12.LoyaltySetting.t;
      case _i13.LoyaltyTransaction:
        return _i13.LoyaltyTransaction.t;
      case _i14.Employee:
        return _i14.Employee.t;
      case _i15.EmployeeRole:
        return _i15.EmployeeRole.t;
      case _i16.TimeEntry:
        return _i16.TimeEntry.t;
      case _i17.Expense:
        return _i17.Expense.t;
      case _i18.ExpenseCategory:
        return _i18.ExpenseCategory.t;
      case _i20.InventoryCount:
        return _i20.InventoryCount.t;
      case _i21.InventoryCountItem:
        return _i21.InventoryCountItem.t;
      case _i22.InventoryLevel:
        return _i22.InventoryLevel.t;
      case _i23.StockAdjustment:
        return _i23.StockAdjustment.t;
      case _i24.Category:
        return _i24.Category.t;
      case _i25.Item:
        return _i25.Item.t;
      case _i26.ItemModifierGroup:
        return _i26.ItemModifierGroup.t;
      case _i27.Modifier:
        return _i27.Modifier.t;
      case _i28.ModifierGroup:
        return _i28.ModifierGroup.t;
      case _i29.Variant:
        return _i29.Variant.t;
      case _i30.VariantGroup:
        return _i30.VariantGroup.t;
      case _i31.ProductionLog:
        return _i31.ProductionLog.t;
      case _i32.Recipe:
        return _i32.Recipe.t;
      case _i33.RecipeItem:
        return _i33.RecipeItem.t;
      case _i34.PurchaseOrder:
        return _i34.PurchaseOrder.t;
      case _i35.PurchaseOrderItem:
        return _i35.PurchaseOrderItem.t;
      case _i36.Supplier:
        return _i36.Supplier.t;
      case _i37.TransferOrder:
        return _i37.TransferOrder.t;
      case _i38.TransferOrderItem:
        return _i38.TransferOrderItem.t;
      case _i39.KdsRouting:
        return _i39.KdsRouting.t;
      case _i40.OpenTicket:
        return _i40.OpenTicket.t;
      case _i41.OpenTicketItem:
        return _i41.OpenTicketItem.t;
      case _i42.RestaurantTable:
        return _i42.RestaurantTable.t;
      case _i43.Payment:
        return _i43.Payment.t;
      case _i44.Receipt:
        return _i44.Receipt.t;
      case _i45.ReceiptItem:
        return _i45.ReceiptItem.t;
      case _i46.CashMovement:
        return _i46.CashMovement.t;
      case _i47.Shift:
        return _i47.Shift.t;
      case _i48.Setting:
        return _i48.Setting.t;
      case _i49.Store:
        return _i49.Store.t;
      case _i53.ItemTaxRate:
        return _i53.ItemTaxRate.t;
      case _i54.TaxRate:
        return _i54.TaxRate.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'lumluay';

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
      return _i3.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i4.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
