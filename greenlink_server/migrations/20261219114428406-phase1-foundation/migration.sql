BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "organisation" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "organisationType" text NOT NULL,
    "registrationNumber" text,
    "description" text,
    "contactEmail" text NOT NULL,
    "contactPhone" text,
    "website" text,
    "verificationStatus" text NOT NULL DEFAULT 'pending'::text,
    "verificationNotes" text,
    "verifiedAt" timestamp without time zone,
    "verifiedById" bigint,
    "createdById" bigint NOT NULL,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "organisation_name_idx" ON "organisation" USING btree ("name");
CREATE UNIQUE INDEX "organisation_reg_num_idx" ON "organisation" USING btree ("registrationNumber");
CREATE INDEX "organisation_verification_idx" ON "organisation" USING btree ("verificationStatus");
CREATE INDEX "organisation_type_idx" ON "organisation" USING btree ("organisationType");
CREATE INDEX "organisation_created_by_idx" ON "organisation" USING btree ("createdById");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "organisation_capability" (
    "id" bigserial PRIMARY KEY,
    "organisationId" bigint NOT NULL,
    "capability" text NOT NULL,
    "isActive" boolean NOT NULL DEFAULT true,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "org_capability_unique_idx" ON "organisation_capability" USING btree ("organisationId", "capability");
CREATE INDEX "org_capability_type_idx" ON "organisation_capability" USING btree ("capability", "isActive");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "organisation_location" (
    "id" bigserial PRIMARY KEY,
    "organisationId" bigint NOT NULL,
    "label" text NOT NULL,
    "locationType" text NOT NULL,
    "addressLine1" text NOT NULL,
    "addressLine2" text,
    "city" text NOT NULL,
    "state" text NOT NULL,
    "postalCode" text NOT NULL,
    "country" text NOT NULL,
    "latitude" double precision,
    "longitude" double precision,
    "serviceRadiusKm" double precision,
    "isPrimary" boolean NOT NULL DEFAULT false,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "org_location_org_idx" ON "organisation_location" USING btree ("organisationId");
CREATE INDEX "org_location_city_state_idx" ON "organisation_location" USING btree ("city", "state");
CREATE INDEX "org_location_geo_idx" ON "organisation_location" USING btree ("latitude", "longitude");
CREATE INDEX "org_location_type_idx" ON "organisation_location" USING btree ("locationType", "isActive");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "organisation_material" (
    "id" bigserial PRIMARY KEY,
    "organisationId" bigint NOT NULL,
    "materialCategory" text NOT NULL,
    "isActive" boolean NOT NULL DEFAULT true,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "org_material_unique_idx" ON "organisation_material" USING btree ("organisationId", "materialCategory");
CREATE INDEX "org_material_category_idx" ON "organisation_material" USING btree ("materialCategory", "isActive");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "organisation_member" (
    "id" bigserial PRIMARY KEY,
    "organisationId" bigint NOT NULL,
    "userProfileId" bigint NOT NULL,
    "role" text NOT NULL DEFAULT 'member'::text,
    "isActive" boolean NOT NULL DEFAULT true,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "org_member_unique_idx" ON "organisation_member" USING btree ("organisationId", "userProfileId");
CREATE INDEX "org_member_user_idx" ON "organisation_member" USING btree ("userProfileId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "phone" text,
    "preferredMode" text,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_profile_auth_user_idx" ON "user_profile" USING btree ("authUserId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "organisation"
    ADD CONSTRAINT "organisation_fk_0"
    FOREIGN KEY("verifiedById")
    REFERENCES "user_profile"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "organisation"
    ADD CONSTRAINT "organisation_fk_1"
    FOREIGN KEY("createdById")
    REFERENCES "user_profile"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "organisation_capability"
    ADD CONSTRAINT "organisation_capability_fk_0"
    FOREIGN KEY("organisationId")
    REFERENCES "organisation"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "organisation_location"
    ADD CONSTRAINT "organisation_location_fk_0"
    FOREIGN KEY("organisationId")
    REFERENCES "organisation"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "organisation_material"
    ADD CONSTRAINT "organisation_material_fk_0"
    FOREIGN KEY("organisationId")
    REFERENCES "organisation"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "organisation_member"
    ADD CONSTRAINT "organisation_member_fk_0"
    FOREIGN KEY("organisationId")
    REFERENCES "organisation"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "organisation_member"
    ADD CONSTRAINT "organisation_member_fk_1"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_profile"
    ADD CONSTRAINT "user_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR greenlink
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('greenlink', '20261219114428406-phase1-foundation', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219114428406-phase1-foundation', "timestamp" = now();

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
