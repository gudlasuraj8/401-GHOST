BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_adoption" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_adoption_key_idx" ON "civic_adoption" USING btree ("recordkey");
CREATE INDEX "civic_adoption_owner_idx" ON "civic_adoption" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_authority" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_authority_key_idx" ON "civic_authority" USING btree ("recordkey");
CREATE INDEX "civic_authority_owner_idx" ON "civic_authority" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_complaint" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_complaint_key_idx" ON "civic_complaint" USING btree ("recordkey");
CREATE INDEX "civic_complaint_owner_idx" ON "civic_complaint" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_confirmation" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_confirmation_key_idx" ON "civic_confirmation" USING btree ("recordkey");
CREATE INDEX "civic_confirmation_owner_idx" ON "civic_confirmation" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_event" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_event_key_idx" ON "civic_event" USING btree ("recordkey");
CREATE INDEX "civic_event_owner_idx" ON "civic_event" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_evidence" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_evidence_key_idx" ON "civic_evidence" USING btree ("recordkey");
CREATE INDEX "civic_evidence_owner_idx" ON "civic_evidence" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_exchange" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_exchange_key_idx" ON "civic_exchange" USING btree ("recordkey");
CREATE INDEX "civic_exchange_owner_idx" ON "civic_exchange" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_group" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_group_key_idx" ON "civic_group" USING btree ("recordkey");
CREATE INDEX "civic_group_owner_idx" ON "civic_group" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_history" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_history_key_idx" ON "civic_history" USING btree ("recordkey");
CREATE INDEX "civic_history_owner_idx" ON "civic_history" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_impact" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_impact_key_idx" ON "civic_impact" USING btree ("recordkey");
CREATE INDEX "civic_impact_owner_idx" ON "civic_impact" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_notification" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_notification_key_idx" ON "civic_notification" USING btree ("recordkey");
CREATE INDEX "civic_notification_owner_idx" ON "civic_notification" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_poi" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_poi_key_idx" ON "civic_poi" USING btree ("recordkey");
CREATE INDEX "civic_poi_owner_idx" ON "civic_poi" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_points" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_points_key_idx" ON "civic_points" USING btree ("recordkey");
CREATE INDEX "civic_points_owner_idx" ON "civic_points" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_quest" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_quest_key_idx" ON "civic_quest" USING btree ("recordkey");
CREATE INDEX "civic_quest_owner_idx" ON "civic_quest" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_rate_limit" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_rate_limit_key_idx" ON "civic_rate_limit" USING btree ("recordkey");
CREATE INDEX "civic_rate_limit_owner_idx" ON "civic_rate_limit" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_redemption" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_redemption_key_idx" ON "civic_redemption" USING btree ("recordkey");
CREATE INDEX "civic_redemption_owner_idx" ON "civic_redemption" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_session" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_session_key_idx" ON "civic_session" USING btree ("recordkey");
CREATE INDEX "civic_session_owner_idx" ON "civic_session" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_transformation" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_transformation_key_idx" ON "civic_transformation" USING btree ("recordkey");
CREATE INDEX "civic_transformation_owner_idx" ON "civic_transformation" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_user" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_user_key_idx" ON "civic_user" USING btree ("recordkey");
CREATE INDEX "civic_user_owner_idx" ON "civic_user" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_volunteer" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_volunteer_key_idx" ON "civic_volunteer" USING btree ("recordkey");
CREATE INDEX "civic_volunteer_owner_idx" ON "civic_volunteer" USING btree ("owner");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "civic_waste_scan" (
    "id" bigserial PRIMARY KEY,
    "recordkey" text NOT NULL,
    "owner" text NOT NULL,
    "payload" text NOT NULL,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "civic_waste_scan_key_idx" ON "civic_waste_scan" USING btree ("recordkey");
CREATE INDEX "civic_waste_scan_owner_idx" ON "civic_waste_scan" USING btree ("owner");


--
-- MIGRATION VERSION FOR civicloop
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('civicloop', '20261219200039449', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219200039449', "timestamp" = now();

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
