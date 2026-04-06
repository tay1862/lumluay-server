BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- Class AccountStore as table account_stores
--
CREATE TABLE "account_stores" (
    "id" bigserial PRIMARY KEY,
    "accountId" uuid NOT NULL,
    "storeId" uuid NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "acct_store_idx" ON "account_stores" USING btree ("accountId", "storeId");

--
-- Class Account as table accounts
--
CREATE TABLE "accounts" (
    "id" bigserial PRIMARY KEY,
    "uuid" uuid NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL,
    "name" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "account_email_idx" ON "accounts" USING btree ("email");
CREATE UNIQUE INDEX "account_uuid_idx" ON "accounts" USING btree ("uuid");

--
-- Class ApiKey as table api_keys
--
CREATE TABLE "api_keys" (
    "id" bigserial PRIMARY KEY,
    "accountId" uuid NOT NULL,
    "keyHash" text NOT NULL,
    "name" text NOT NULL,
    "permissions" text,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "api_key_hash_idx" ON "api_keys" USING btree ("keyHash");

--
-- Class AuditLog as table audit_logs
--
CREATE TABLE "audit_logs" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "employeeId" uuid,
    "action" text NOT NULL,
    "entityType" text,
    "entityId" text,
    "oldValues" text,
    "newValues" text,
    "ipAddress" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "audit_store_created_idx" ON "audit_logs" USING btree ("storeId", "createdAt");
CREATE INDEX "audit_entity_idx" ON "audit_logs" USING btree ("entityType", "entityId");

--
-- Class CashMovement as table cash_movements
--
CREATE TABLE "cash_movements" (
    "id" bigserial PRIMARY KEY,
    "shiftId" uuid NOT NULL,
    "type" text NOT NULL,
    "amount" double precision NOT NULL DEFAULT 0,
    "reason" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "cash_movement_shift_idx" ON "cash_movements" USING btree ("shiftId");

--
-- Class Category as table categories
--
CREATE TABLE "categories" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "name" text NOT NULL,
    "color" text,
    "icon" text,
    "sortOrder" bigint NOT NULL DEFAULT 0,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "category_store_idx" ON "categories" USING btree ("storeId");

--
-- Class Customer as table customers
--
CREATE TABLE "customers" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "name" text NOT NULL,
    "phone" text,
    "email" text,
    "address" text,
    "notes" text,
    "loyaltyPoints" bigint NOT NULL DEFAULT 0,
    "totalSpent" double precision NOT NULL DEFAULT 0,
    "visitCount" bigint NOT NULL DEFAULT 0,
    "birthday" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "customer_store_idx" ON "customers" USING btree ("storeId");
CREATE INDEX "customer_phone_idx" ON "customers" USING btree ("phone");

--
-- Class EmployeeRole as table employee_roles
--
CREATE TABLE "employee_roles" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "name" text NOT NULL,
    "permissions" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class Employee as table employees
--
CREATE TABLE "employees" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "name" text NOT NULL,
    "pinHash" text NOT NULL,
    "pinSalt" text,
    "roleId" uuid,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "employee_store_idx" ON "employees" USING btree ("storeId");

--
-- Class ExpenseCategory as table expense_categories
--
CREATE TABLE "expense_categories" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "name" text NOT NULL,
    "icon" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class Expense as table expenses
--
CREATE TABLE "expenses" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "categoryId" uuid,
    "description" text,
    "amount" double precision NOT NULL DEFAULT 0,
    "currency" text NOT NULL DEFAULT 'LAK'::text,
    "date" timestamp without time zone NOT NULL,
    "employeeId" uuid,
    "receiptImagePath" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "expense_store_date_idx" ON "expenses" USING btree ("storeId", "date");

--
-- Class InventoryCountItem as table inventory_count_items
--
CREATE TABLE "inventory_count_items" (
    "id" bigserial PRIMARY KEY,
    "countId" uuid NOT NULL,
    "itemId" uuid NOT NULL,
    "variantId" uuid,
    "expectedQty" double precision NOT NULL DEFAULT 0,
    "countedQty" double precision
);

--
-- Class InventoryCount as table inventory_counts
--
CREATE TABLE "inventory_counts" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "status" text NOT NULL DEFAULT 'in_progress'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "completedAt" timestamp without time zone
);

--
-- Class InventoryLevel as table inventory_levels
--
CREATE TABLE "inventory_levels" (
    "id" bigserial PRIMARY KEY,
    "itemId" uuid NOT NULL,
    "variantId" uuid,
    "storeId" uuid NOT NULL,
    "quantity" double precision NOT NULL DEFAULT 0,
    "lowStockThreshold" double precision,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "inv_level_item_store_idx" ON "inventory_levels" USING btree ("itemId", "storeId");

--
-- Class ItemModifierGroup as table item_modifier_groups
--
CREATE TABLE "item_modifier_groups" (
    "id" bigserial PRIMARY KEY,
    "itemId" uuid NOT NULL,
    "modifierGroupId" uuid NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "item_modifier_idx" ON "item_modifier_groups" USING btree ("itemId", "modifierGroupId");

--
-- Class ItemTaxRate as table item_tax_rates
--
CREATE TABLE "item_tax_rates" (
    "id" bigserial PRIMARY KEY,
    "itemId" uuid NOT NULL,
    "taxRateId" uuid NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "item_tax_rate_idx" ON "item_tax_rates" USING btree ("itemId", "taxRateId");

--
-- Class Item as table items
--
CREATE TABLE "items" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "categoryId" uuid,
    "name" text NOT NULL,
    "sku" text,
    "barcode" text,
    "price" double precision NOT NULL DEFAULT 0,
    "cost" double precision,
    "taxGroupId" uuid,
    "trackStock" boolean NOT NULL DEFAULT false,
    "soldByWeight" boolean NOT NULL DEFAULT false,
    "imagePath" text,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "item_store_idx" ON "items" USING btree ("storeId");
CREATE INDEX "item_barcode_idx" ON "items" USING btree ("barcode");
CREATE INDEX "item_sku_idx" ON "items" USING btree ("sku");

--
-- Class KdsRouting as table kds_routing
--
CREATE TABLE "kds_routing" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "categoryId" uuid NOT NULL,
    "station" text NOT NULL DEFAULT 'kitchen'::text,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class LoyaltySetting as table loyalty_settings
--
CREATE TABLE "loyalty_settings" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "pointsPerCurrency" double precision NOT NULL DEFAULT 1,
    "currencyPerPoint" double precision NOT NULL DEFAULT 1,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class LoyaltyTransaction as table loyalty_transactions
--
CREATE TABLE "loyalty_transactions" (
    "id" bigserial PRIMARY KEY,
    "customerId" uuid NOT NULL,
    "receiptId" uuid,
    "points" bigint NOT NULL,
    "type" text NOT NULL,
    "description" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "loyalty_tx_customer_idx" ON "loyalty_transactions" USING btree ("customerId");

--
-- Class ModifierGroup as table modifier_groups
--
CREATE TABLE "modifier_groups" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "name" text NOT NULL,
    "minSelect" bigint NOT NULL DEFAULT 0,
    "maxSelect" bigint NOT NULL DEFAULT 1,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class Modifier as table modifiers
--
CREATE TABLE "modifiers" (
    "id" bigserial PRIMARY KEY,
    "modifierGroupId" uuid NOT NULL,
    "name" text NOT NULL,
    "priceAdjustment" double precision NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class OpenTicketItem as table open_ticket_items
--
CREATE TABLE "open_ticket_items" (
    "id" bigserial PRIMARY KEY,
    "ticketId" uuid NOT NULL,
    "itemId" uuid,
    "variantId" uuid,
    "name" text NOT NULL,
    "quantity" double precision NOT NULL DEFAULT 1,
    "unitPrice" double precision NOT NULL DEFAULT 0,
    "discount" double precision NOT NULL DEFAULT 0,
    "total" double precision NOT NULL DEFAULT 0,
    "modifiers" text,
    "notes" text,
    "kdsStatus" text NOT NULL DEFAULT 'pending'::text,
    "kdsStation" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "open_ticket_item_ticket_idx" ON "open_ticket_items" USING btree ("ticketId");

--
-- Class OpenTicket as table open_tickets
--
CREATE TABLE "open_tickets" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "employeeId" uuid,
    "customerId" uuid,
    "tableId" uuid,
    "ticketName" text,
    "diningOption" text NOT NULL DEFAULT 'dine_in'::text,
    "subtotal" double precision NOT NULL DEFAULT 0,
    "discountTotal" double precision NOT NULL DEFAULT 0,
    "taxTotal" double precision NOT NULL DEFAULT 0,
    "total" double precision NOT NULL DEFAULT 0,
    "status" text NOT NULL DEFAULT 'open'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "open_ticket_store_idx" ON "open_tickets" USING btree ("storeId");

--
-- Class Payment as table payments
--
CREATE TABLE "payments" (
    "id" bigserial PRIMARY KEY,
    "receiptId" uuid NOT NULL,
    "method" text NOT NULL DEFAULT 'cash'::text,
    "amount" double precision NOT NULL DEFAULT 0,
    "currency" text NOT NULL DEFAULT 'LAK'::text,
    "reference" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "payment_receipt_idx" ON "payments" USING btree ("receiptId");

--
-- Class ProductionLog as table production_logs
--
CREATE TABLE "production_logs" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "recipeId" uuid NOT NULL,
    "quantityProduced" double precision NOT NULL,
    "employeeId" uuid,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class PurchaseOrderItem as table purchase_order_items
--
CREATE TABLE "purchase_order_items" (
    "id" bigserial PRIMARY KEY,
    "poId" uuid NOT NULL,
    "itemId" uuid NOT NULL,
    "variantId" uuid,
    "quantity" double precision NOT NULL DEFAULT 0,
    "cost" double precision NOT NULL DEFAULT 0
);

--
-- Class PurchaseOrder as table purchase_orders
--
CREATE TABLE "purchase_orders" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "supplierId" uuid,
    "status" text NOT NULL DEFAULT 'draft'::text,
    "total" double precision NOT NULL DEFAULT 0,
    "currency" text NOT NULL DEFAULT 'LAK'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class ReceiptItem as table receipt_items
--
CREATE TABLE "receipt_items" (
    "id" bigserial PRIMARY KEY,
    "receiptId" uuid NOT NULL,
    "itemId" uuid,
    "variantId" uuid,
    "name" text NOT NULL,
    "quantity" double precision NOT NULL DEFAULT 1,
    "unitPrice" double precision NOT NULL DEFAULT 0,
    "discount" double precision NOT NULL DEFAULT 0,
    "tax" double precision NOT NULL DEFAULT 0,
    "total" double precision NOT NULL DEFAULT 0,
    "modifiers" text,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "receipt_item_receipt_idx" ON "receipt_items" USING btree ("receiptId");

--
-- Class Receipt as table receipts
--
CREATE TABLE "receipts" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "receiptNumber" text NOT NULL,
    "employeeId" uuid NOT NULL,
    "customerId" uuid,
    "subtotal" double precision NOT NULL DEFAULT 0,
    "discountTotal" double precision NOT NULL DEFAULT 0,
    "taxTotal" double precision NOT NULL DEFAULT 0,
    "total" double precision NOT NULL DEFAULT 0,
    "currency" text NOT NULL DEFAULT 'LAK'::text,
    "exchangeRate" double precision NOT NULL DEFAULT 1,
    "diningOption" text NOT NULL DEFAULT 'dine_in'::text,
    "status" text NOT NULL DEFAULT 'completed'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "receipt_store_idx" ON "receipts" USING btree ("storeId");
CREATE INDEX "receipt_created_idx" ON "receipts" USING btree ("storeId", "createdAt");
CREATE INDEX "receipt_employee_idx" ON "receipts" USING btree ("employeeId");
CREATE INDEX "receipt_customer_idx" ON "receipts" USING btree ("customerId");

--
-- Class RecipeItem as table recipe_items
--
CREATE TABLE "recipe_items" (
    "id" bigserial PRIMARY KEY,
    "recipeId" uuid NOT NULL,
    "ingredientItemId" uuid NOT NULL,
    "quantity" double precision NOT NULL DEFAULT 1,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class Recipe as table recipes
--
CREATE TABLE "recipes" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "finishedItemId" uuid NOT NULL,
    "outputQuantity" double precision NOT NULL DEFAULT 1,
    "notes" text,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class RestaurantTable as table restaurant_tables
--
CREATE TABLE "restaurant_tables" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "name" text NOT NULL,
    "seats" bigint NOT NULL DEFAULT 4,
    "zone" text,
    "posX" double precision NOT NULL DEFAULT 0,
    "posY" double precision NOT NULL DEFAULT 0,
    "status" text NOT NULL DEFAULT 'available'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "rest_table_store_idx" ON "restaurant_tables" USING btree ("storeId");

--
-- Class Setting as table settings
--
CREATE TABLE "settings" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "key" text NOT NULL,
    "value" text,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "setting_store_key_idx" ON "settings" USING btree ("storeId", "key");

--
-- Class Shift as table shifts
--
CREATE TABLE "shifts" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "employeeId" uuid NOT NULL,
    "openedAt" timestamp without time zone NOT NULL,
    "closedAt" timestamp without time zone,
    "openingCash" double precision NOT NULL DEFAULT 0,
    "closingCash" double precision,
    "expectedCash" double precision,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "shift_store_idx" ON "shifts" USING btree ("storeId");
CREATE INDEX "shift_employee_idx" ON "shifts" USING btree ("employeeId");

--
-- Class StockAdjustment as table stock_adjustments
--
CREATE TABLE "stock_adjustments" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "itemId" uuid NOT NULL,
    "variantId" uuid,
    "quantityChange" double precision NOT NULL,
    "reason" text,
    "employeeId" uuid,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "stock_adj_store_idx" ON "stock_adjustments" USING btree ("storeId", "createdAt");

--
-- Class Store as table stores
--
CREATE TABLE "stores" (
    "id" bigserial PRIMARY KEY,
    "uuid" uuid NOT NULL,
    "name" text NOT NULL,
    "address" text,
    "phone" text,
    "currency" text NOT NULL DEFAULT 'LAK'::text,
    "timezone" text NOT NULL DEFAULT 'Asia/Vientiane'::text,
    "logo" text,
    "secondaryCurrencies" text,
    "exchangeRates" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "store_uuid_idx" ON "stores" USING btree ("uuid");

--
-- Class Subscription as table subscriptions
--
CREATE TABLE "subscriptions" (
    "id" bigserial PRIMARY KEY,
    "accountId" uuid NOT NULL,
    "plan" text NOT NULL DEFAULT 'free'::text,
    "status" text NOT NULL DEFAULT 'active'::text,
    "activatedAt" timestamp without time zone NOT NULL,
    "expiresAt" timestamp without time zone,
    "activatedByAdmin" text
);

-- Indexes
CREATE INDEX "sub_account_idx" ON "subscriptions" USING btree ("accountId");

--
-- Class Supplier as table suppliers
--
CREATE TABLE "suppliers" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "name" text NOT NULL,
    "phone" text,
    "email" text,
    "address" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class TaxRate as table tax_rates
--
CREATE TABLE "tax_rates" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "name" text NOT NULL,
    "rate" double precision NOT NULL DEFAULT 0,
    "isInclusive" boolean NOT NULL DEFAULT false,
    "isDefault" boolean NOT NULL DEFAULT false,
    "country" text NOT NULL DEFAULT 'LA'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class TimeEntry as table time_entries
--
CREATE TABLE "time_entries" (
    "id" bigserial PRIMARY KEY,
    "employeeId" uuid NOT NULL,
    "clockIn" timestamp without time zone NOT NULL,
    "clockOut" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class TransferOrderItem as table transfer_order_items
--
CREATE TABLE "transfer_order_items" (
    "id" bigserial PRIMARY KEY,
    "transferId" uuid NOT NULL,
    "itemId" uuid NOT NULL,
    "variantId" uuid,
    "quantity" double precision NOT NULL DEFAULT 0
);

--
-- Class TransferOrder as table transfer_orders
--
CREATE TABLE "transfer_orders" (
    "id" bigserial PRIMARY KEY,
    "fromStoreId" uuid NOT NULL,
    "toStoreId" uuid NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class VariantGroup as table variant_groups
--
CREATE TABLE "variant_groups" (
    "id" bigserial PRIMARY KEY,
    "itemId" uuid NOT NULL,
    "name" text NOT NULL,
    "sortOrder" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- Class Variant as table variants
--
CREATE TABLE "variants" (
    "id" bigserial PRIMARY KEY,
    "variantGroupId" uuid NOT NULL,
    "itemId" uuid NOT NULL,
    "name" text NOT NULL,
    "sku" text,
    "barcode" text,
    "price" double precision NOT NULL DEFAULT 0,
    "cost" double precision,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "variant_item_idx" ON "variants" USING btree ("itemId");

--
-- Class Webhook as table webhooks
--
CREATE TABLE "webhooks" (
    "id" bigserial PRIMARY KEY,
    "accountId" uuid NOT NULL,
    "url" text NOT NULL,
    "events" text,
    "active" boolean NOT NULL DEFAULT true,
    "secret" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Class AnonymousAccount as table serverpod_auth_idp_anonymous_account
--
CREATE TABLE "serverpod_auth_idp_anonymous_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class AppleAccount as table serverpod_auth_idp_apple_account
--
CREATE TABLE "serverpod_auth_idp_apple_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_apple_account_identifier" ON "serverpod_auth_idp_apple_account" USING btree ("userIdentifier");

--
-- Class EmailAccount as table serverpod_auth_idp_email_account
--
CREATE TABLE "serverpod_auth_idp_email_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_email" ON "serverpod_auth_idp_email_account" USING btree ("email");

--
-- Class EmailAccountPasswordResetRequest as table serverpod_auth_idp_email_account_password_reset_request
--
CREATE TABLE "serverpod_auth_idp_email_account_password_reset_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);

--
-- Class EmailAccountRequest as table serverpod_auth_idp_email_account_request
--
CREATE TABLE "serverpod_auth_idp_email_account_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_request_email" ON "serverpod_auth_idp_email_account_request" USING btree ("email");

--
-- Class FacebookAccount as table serverpod_auth_idp_facebook_account
--
CREATE TABLE "serverpod_auth_idp_facebook_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "fullName" text,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_facebook_account_user_identifier" ON "serverpod_auth_idp_facebook_account" USING btree ("userIdentifier");

--
-- Class FirebaseAccount as table serverpod_auth_idp_firebase_account
--
CREATE TABLE "serverpod_auth_idp_firebase_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text,
    "phone" text,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_firebase_account_user_identifier" ON "serverpod_auth_idp_firebase_account" USING btree ("userIdentifier");

--
-- Class GitHubAccount as table serverpod_auth_idp_github_account
--
CREATE TABLE "serverpod_auth_idp_github_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_github_account_user_identifier" ON "serverpod_auth_idp_github_account" USING btree ("userIdentifier");

--
-- Class GoogleAccount as table serverpod_auth_idp_google_account
--
CREATE TABLE "serverpod_auth_idp_google_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_google_account_user_identifier" ON "serverpod_auth_idp_google_account" USING btree ("userIdentifier");

--
-- Class MicrosoftAccount as table serverpod_auth_idp_microsoft_account
--
CREATE TABLE "serverpod_auth_idp_microsoft_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_microsoft_account_user_identifier" ON "serverpod_auth_idp_microsoft_account" USING btree ("userIdentifier");

--
-- Class PasskeyAccount as table serverpod_auth_idp_passkey_account
--
CREATE TABLE "serverpod_auth_idp_passkey_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_passkey_account_key_id_base64" ON "serverpod_auth_idp_passkey_account" USING btree ("keyIdBase64");

--
-- Class PasskeyChallenge as table serverpod_auth_idp_passkey_challenge
--
CREATE TABLE "serverpod_auth_idp_passkey_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "challenge" bytea NOT NULL
);

--
-- Class RateLimitedRequestAttempt as table serverpod_auth_idp_rate_limited_request_attempt
--
CREATE TABLE "serverpod_auth_idp_rate_limited_request_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "domain" text NOT NULL,
    "source" text NOT NULL,
    "nonce" text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);

-- Indexes
CREATE INDEX "serverpod_auth_idp_rate_limited_request_attempt_composite" ON "serverpod_auth_idp_rate_limited_request_attempt" USING btree ("domain", "source", "nonce", "attemptedAt");

--
-- Class SecretChallenge as table serverpod_auth_idp_secret_challenge
--
CREATE TABLE "serverpod_auth_idp_secret_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "challengeCodeHash" text NOT NULL
);

--
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_anonymous_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_anonymous_account"
    ADD CONSTRAINT "serverpod_auth_idp_anonymous_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_apple_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_apple_account"
    ADD CONSTRAINT "serverpod_auth_idp_apple_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_password_reset_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_0"
    FOREIGN KEY("emailAccountId")
    REFERENCES "serverpod_auth_idp_email_account"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_2"
    FOREIGN KEY("setPasswordChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_1"
    FOREIGN KEY("createAccountChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_facebook_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_facebook_account"
    ADD CONSTRAINT "serverpod_auth_idp_facebook_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_firebase_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_firebase_account"
    ADD CONSTRAINT "serverpod_auth_idp_firebase_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_github_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_github_account"
    ADD CONSTRAINT "serverpod_auth_idp_github_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_google_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_google_account"
    ADD CONSTRAINT "serverpod_auth_idp_google_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_microsoft_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_microsoft_account"
    ADD CONSTRAINT "serverpod_auth_idp_microsoft_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_passkey_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_passkey_account"
    ADD CONSTRAINT "serverpod_auth_idp_passkey_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR lumluay
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('lumluay', '20260406064243940', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260406064243940', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260129180959368', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129180959368', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260213194423028', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260213194423028', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260129181112269', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129181112269', "timestamp" = now();


COMMIT;
