BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "wastes" (
    "id" bigserial PRIMARY KEY,
    "siteName" text NOT NULL,
    "wasteType" text NOT NULL,
    "quantity" double precision NOT NULL,
    "unit" text NOT NULL,
    "description" text,
    "imageUrl" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "uploadedBy" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);


--
-- MIGRATION VERSION FOR re_cycle1
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('re_cycle1', '20261219114855749', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219114855749', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
