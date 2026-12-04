BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "orders" ADD COLUMN "paymentTxnId" text;
ALTER TABLE "orders" ADD COLUMN "fcmToken" text;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_addresses" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "label" text NOT NULL,
    "address" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "isDefault" boolean NOT NULL DEFAULT false
);

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_addresses"
    ADD CONSTRAINT "user_addresses_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR kiko
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kiko', '20261204143423960', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261204143423960', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261015164015382', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261015164015382', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260924105232991', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105232991', "timestamp" = now();


COMMIT;
