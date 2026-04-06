BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "account_stores" (
    "id" bigserial PRIMARY KEY,
    "accountId" uuid NOT NULL,
    "storeId" uuid NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "acct_store_idx" ON "account_stores" USING btree ("accountId", "storeId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "accounts" (
    "id" bigserial PRIMARY KEY,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL,
    "name" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "account_email_idx" ON "accounts" USING btree ("email");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "inventory_counts" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "status" text NOT NULL DEFAULT 'in_progress'::text,
    "createdAt" timestamp without time zone NOT NULL,
    "completedAt" timestamp without time zone
);

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "item_modifier_groups" (
    "id" bigserial PRIMARY KEY,
    "itemId" uuid NOT NULL,
    "modifierGroupId" uuid NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "item_modifier_idx" ON "item_modifier_groups" USING btree ("itemId", "modifierGroupId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "item_tax_rates" (
    "id" bigserial PRIMARY KEY,
    "itemId" uuid NOT NULL,
    "taxRateId" uuid NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "item_tax_rate_idx" ON "item_tax_rates" USING btree ("itemId", "taxRateId");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "kds_routing" (
    "id" bigserial PRIMARY KEY,
    "storeId" uuid NOT NULL,
    "categoryId" uuid NOT NULL,
    "station" text NOT NULL DEFAULT 'kitchen'::text,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "recipe_items" (
    "id" bigserial PRIMARY KEY,
    "recipeId" uuid NOT NULL,
    "ingredientItemId" uuid NOT NULL,
    "quantity" double precision NOT NULL DEFAULT 1,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "stores" (
    "id" bigserial PRIMARY KEY,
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

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "time_entries" (
    "id" bigserial PRIMARY KEY,
    "employeeId" uuid NOT NULL,
    "clockIn" timestamp without time zone NOT NULL,
    "clockOut" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "transfer_order_items" (
    "id" bigserial PRIMARY KEY,
    "transferId" uuid NOT NULL,
    "itemId" uuid NOT NULL,
    "variantId" uuid,
    "quantity" double precision NOT NULL DEFAULT 0
);

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "webhooks" (
    "id" bigserial PRIMARY KEY,
    "accountId" uuid NOT NULL,
    "url" text NOT NULL,
    "events" text,
    "active" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR lumluay
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('lumluay', '20260406033452717', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260406033452717', "timestamp" = now();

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
