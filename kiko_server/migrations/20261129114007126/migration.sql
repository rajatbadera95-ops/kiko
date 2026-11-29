BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_users" (
    "id" bigserial PRIMARY KEY,
    "firstName" text NOT NULL,
    "lastName" text NOT NULL,
    "phone" text NOT NULL,
    "gender" text NOT NULL,
    "address" text NOT NULL,
    "email" text NOT NULL,
    "birthday" timestamp without time zone NOT NULL,
    "otpCount" bigint NOT NULL DEFAULT 0,
    "lastOtpWindow" timestamp without time zone
);

--
-- ACTION DROP TABLE
--
DROP TABLE "menu_items" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "menu_items" (
    "id" bigserial PRIMARY KEY,
    "restaurantId" bigint NOT NULL,
    "category" text NOT NULL,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "calories" bigint NOT NULL,
    "servesPeople" text NOT NULL,
    "tag" text,
    "originalPrice" double precision NOT NULL,
    "offerPrice" double precision,
    "isVeg" boolean NOT NULL,
    "customizationJson" text NOT NULL,
    "imageUrl" text NOT NULL
);

--
-- ACTION DROP TABLE
--
DROP TABLE "order_items" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "order_items" (
    "id" bigserial PRIMARY KEY,
    "orderId" bigint NOT NULL,
    "menuItemId" bigint NOT NULL,
    "name" text NOT NULL,
    "customizations" text NOT NULL,
    "quantity" bigint NOT NULL,
    "unitPrice" double precision NOT NULL
);

--
-- ACTION DROP TABLE
--
DROP TABLE "orders" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "orders" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "restaurantId" bigint NOT NULL,
    "deliveryAddress" text NOT NULL,
    "destLat" double precision NOT NULL,
    "destLng" double precision NOT NULL,
    "cutleryRequired" boolean NOT NULL DEFAULT false,
    "chefSuggestion" text,
    "donationAmount" double precision NOT NULL DEFAULT 0,
    "appliedCoupons" json NOT NULL,
    "deliveryMode" text NOT NULL DEFAULT 'NOW'::text,
    "scheduledTime" timestamp without time zone,
    "paymentMethod" text NOT NULL DEFAULT 'UPI'::text,
    "isPaid" boolean NOT NULL DEFAULT false,
    "itemTotal" double precision NOT NULL,
    "discountTotal" double precision NOT NULL,
    "taxAndFees" double precision NOT NULL,
    "finalAmount" double precision NOT NULL,
    "status" text NOT NULL DEFAULT 'PLACED'::text,
    "riderName" text,
    "riderPhone" text,
    "rating" bigint
);

--
-- ACTION DROP TABLE
--
DROP TABLE "restaurants" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "restaurants" (
    "id" bigserial PRIMARY KEY,
    "placeId" text,
    "name" text NOT NULL,
    "history" text NOT NULL,
    "prestigiousSpecialty" text NOT NULL,
    "specialties" json NOT NULL,
    "cuisine" text NOT NULL,
    "address" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "rating" double precision NOT NULL DEFAULT 4.5,
    "deliveryTimeMins" bigint NOT NULL DEFAULT 30,
    "imageUrl" text NOT NULL
);

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "menu_items"
    ADD CONSTRAINT "menu_items_fk_0"
    FOREIGN KEY("restaurantId")
    REFERENCES "restaurants"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "order_items"
    ADD CONSTRAINT "order_items_fk_0"
    FOREIGN KEY("orderId")
    REFERENCES "orders"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "order_items"
    ADD CONSTRAINT "order_items_fk_1"
    FOREIGN KEY("menuItemId")
    REFERENCES "menu_items"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "orders"
    ADD CONSTRAINT "orders_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_users"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "orders"
    ADD CONSTRAINT "orders_fk_1"
    FOREIGN KEY("restaurantId")
    REFERENCES "restaurants"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR kiko
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kiko', '20261129114007126', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261129114007126', "timestamp" = now();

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
