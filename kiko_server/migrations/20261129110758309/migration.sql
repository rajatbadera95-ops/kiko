BEGIN;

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
    "brandName" text NOT NULL,
    "name" text NOT NULL,
    "quantity" bigint NOT NULL,
    "unitPrice" double precision NOT NULL
);

--
-- ACTION ALTER TABLE
--
ALTER TABLE "orders" DROP CONSTRAINT IF EXISTS "orders_fk_0";
ALTER TABLE "orders" DROP COLUMN "restaurantId";
--
-- ACTION ALTER TABLE
--
ALTER TABLE "restaurants" ADD COLUMN "placeId" text;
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
-- MIGRATION VERSION FOR kiko
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kiko', '20261129110758309', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261129110758309', "timestamp" = now();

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
