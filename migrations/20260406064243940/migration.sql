BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "accounts" CASCADE;

--
-- ACTION CREATE TABLE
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
-- ACTION DROP TABLE
--
DROP TABLE "stores" CASCADE;

--
-- ACTION CREATE TABLE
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
-- ACTION DROP TABLE
--
DROP TABLE "webhooks" CASCADE;

--
-- ACTION CREATE TABLE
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
