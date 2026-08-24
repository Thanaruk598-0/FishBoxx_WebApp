-- CreateTable
CREATE TABLE "users" (
    "id" UUID NOT NULL,
    "user_code" VARCHAR(30) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "password_hash" TEXT NOT NULL,
    "display_name" VARCHAR(100),
    "role" VARCHAR(20) NOT NULL DEFAULT 'USER',
    "status" VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "species" (
    "id" UUID NOT NULL,
    "species_code" VARCHAR(30) NOT NULL,
    "scientific_name" VARCHAR(150) NOT NULL,
    "common_name" VARCHAR(150),
    "description" TEXT,
    "status" VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "species_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "parameters" (
    "id" UUID NOT NULL,
    "parameter_code" VARCHAR(30) NOT NULL,
    "parameter_name" VARCHAR(100) NOT NULL,
    "component" VARCHAR(10) NOT NULL,
    "data_type" VARCHAR(20) NOT NULL,
    "default_unit" VARCHAR(30),
    "required_flag" BOOLEAN NOT NULL DEFAULT false,
    "status" VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "parameters_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "species_profiles" (
    "id" UUID NOT NULL,
    "species_id" UUID NOT NULL,
    "parameter_id" UUID NOT NULL,
    "reference_type" VARCHAR(30) NOT NULL,
    "reference_min" DECIMAL(12,4),
    "reference_max" DECIMAL(12,4),
    "reference_value" DECIMAL(12,4),
    "reference_unit" VARCHAR(30),
    "reference_data" JSONB,
    "status" VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "species_profiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "aquariums" (
    "id" UUID NOT NULL,
    "aquarium_code" VARCHAR(30) NOT NULL,
    "user_id" UUID NOT NULL,
    "species_id" UUID NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "fish_count" INTEGER NOT NULL,
    "shape" VARCHAR(20) NOT NULL,
    "length" DECIMAL(10,2),
    "width" DECIMAL(10,2),
    "height" DECIMAL(10,2),
    "dimension_unit" VARCHAR(10),
    "actual_water_volume" DECIMAL(12,3) NOT NULL,
    "volume_unit" VARCHAR(10) NOT NULL,
    "status" VARCHAR(20) NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "aquariums_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "devices" (
    "id" UUID NOT NULL,
    "device_code" VARCHAR(50) NOT NULL,
    "aquarium_id" UUID NOT NULL,
    "device_type" VARCHAR(30) NOT NULL,
    "status" VARCHAR(20) NOT NULL,
    "paired_at" TIMESTAMPTZ(6),
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "devices_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "assessments" (
    "id" UUID NOT NULL,
    "assessment_code" VARCHAR(30) NOT NULL,
    "aquarium_id" UUID NOT NULL,
    "species_id" UUID NOT NULL,
    "assessed_at" TIMESTAMPTZ(6) NOT NULL,
    "wq_score" DECIMAL(6,3),
    "fb_score" DECIMAL(6,3),
    "tc_score" DECIMAL(6,3),
    "ahs" DECIMAL(6,3) NOT NULL,
    "wq_coverage" DECIMAL(6,3) NOT NULL,
    "fb_coverage" DECIMAL(6,3) NOT NULL,
    "tc_coverage" DECIMAL(6,3) NOT NULL,
    "overall_coverage" DECIMAL(6,3) NOT NULL,
    "status" VARCHAR(20) NOT NULL,
    "snapshot_data" JSONB NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "assessments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "water_quality_records" (
    "id" UUID NOT NULL,
    "aquarium_id" UUID NOT NULL,
    "assessment_id" UUID,
    "parameter_id" UUID NOT NULL,
    "value" DECIMAL(14,6) NOT NULL,
    "unit" VARCHAR(30) NOT NULL,
    "source" VARCHAR(20) NOT NULL,
    "measured_at" TIMESTAMPTZ(6) NOT NULL,
    "data_quality" VARCHAR(20) NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "water_quality_records_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "videos" (
    "id" UUID NOT NULL,
    "aquarium_id" UUID NOT NULL,
    "assessment_id" UUID,
    "file_name" VARCHAR(255) NOT NULL,
    "storage_path" TEXT NOT NULL,
    "duration_seconds" DECIMAL(8,2) NOT NULL,
    "fps" DECIMAL(8,2) NOT NULL,
    "width" INTEGER NOT NULL,
    "height" INTEGER NOT NULL,
    "quality_status" VARCHAR(20) NOT NULL,
    "quality_checked_at" TIMESTAMPTZ(6),
    "analysis_status" VARCHAR(20) NOT NULL,
    "analysis_started_at" TIMESTAMPTZ(6),
    "analysis_completed_at" TIMESTAMPTZ(6),
    "analysis_error" TEXT,
    "uploaded_at" TIMESTAMPTZ(6) NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "videos_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "behavior_measurements" (
    "id" UUID NOT NULL,
    "video_id" UUID NOT NULL,
    "parameter_id" UUID NOT NULL,
    "value" DECIMAL(14,6) NOT NULL,
    "unit" VARCHAR(30) NOT NULL,
    "valid_duration_seconds" DECIMAL(10,3),
    "measurement_status" VARCHAR(20) NOT NULL,
    "measured_at" TIMESTAMPTZ(6) NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "behavior_measurements_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "assessment_parameter_scores" (
    "id" UUID NOT NULL,
    "assessment_id" UUID NOT NULL,
    "parameter_id" UUID NOT NULL,
    "raw_value" DECIMAL(14,6),
    "raw_unit" VARCHAR(30),
    "score" DECIMAL(6,3),
    "weight" DECIMAL(10,6),
    "effective_weight" DECIMAL(10,6),
    "coverage" DECIMAL(6,3) NOT NULL,
    "status" VARCHAR(20) NOT NULL,
    "reference_snapshot" JSONB,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "assessment_parameter_scores_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "recommendations" (
    "id" UUID NOT NULL,
    "assessment_id" UUID NOT NULL,
    "status" VARCHAR(20) NOT NULL,
    "summary" TEXT,
    "generated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "recommendations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RecommendationItem" (
    "id" UUID NOT NULL,
    "recommendationId" UUID NOT NULL,
    "parameterId" UUID NOT NULL,
    "severity" TEXT NOT NULL,
    "observedValue" DECIMAL(14,6),
    "observedUnit" TEXT,
    "parameterScore" DECIMAL(6,3),
    "action" TEXT NOT NULL,
    "explanation" TEXT,
    "priority" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RecommendationItem_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "users_user_code_key" ON "users"("user_code");

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "users"("email");

-- CreateIndex
CREATE UNIQUE INDEX "species_species_code_key" ON "species"("species_code");

-- CreateIndex
CREATE UNIQUE INDEX "species_scientific_name_key" ON "species"("scientific_name");

-- CreateIndex
CREATE UNIQUE INDEX "parameters_parameter_code_key" ON "parameters"("parameter_code");

-- CreateIndex
CREATE UNIQUE INDEX "species_profiles_species_id_parameter_id_key" ON "species_profiles"("species_id", "parameter_id");

-- CreateIndex
CREATE UNIQUE INDEX "aquariums_aquarium_code_key" ON "aquariums"("aquarium_code");

-- CreateIndex
CREATE UNIQUE INDEX "devices_device_code_key" ON "devices"("device_code");

-- CreateIndex
CREATE UNIQUE INDEX "assessments_assessment_code_key" ON "assessments"("assessment_code");

-- CreateIndex
CREATE UNIQUE INDEX "assessment_parameter_scores_assessment_id_parameter_id_key" ON "assessment_parameter_scores"("assessment_id", "parameter_id");

-- CreateIndex
CREATE UNIQUE INDEX "recommendations_assessment_id_key" ON "recommendations"("assessment_id");

-- AddForeignKey
ALTER TABLE "species_profiles" ADD CONSTRAINT "species_profiles_species_id_fkey" FOREIGN KEY ("species_id") REFERENCES "species"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "species_profiles" ADD CONSTRAINT "species_profiles_parameter_id_fkey" FOREIGN KEY ("parameter_id") REFERENCES "parameters"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "aquariums" ADD CONSTRAINT "aquariums_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "aquariums" ADD CONSTRAINT "aquariums_species_id_fkey" FOREIGN KEY ("species_id") REFERENCES "species"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "devices" ADD CONSTRAINT "devices_aquarium_id_fkey" FOREIGN KEY ("aquarium_id") REFERENCES "aquariums"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "assessments" ADD CONSTRAINT "assessments_aquarium_id_fkey" FOREIGN KEY ("aquarium_id") REFERENCES "aquariums"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "assessments" ADD CONSTRAINT "assessments_species_id_fkey" FOREIGN KEY ("species_id") REFERENCES "species"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "water_quality_records" ADD CONSTRAINT "water_quality_records_aquarium_id_fkey" FOREIGN KEY ("aquarium_id") REFERENCES "aquariums"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "water_quality_records" ADD CONSTRAINT "water_quality_records_assessment_id_fkey" FOREIGN KEY ("assessment_id") REFERENCES "assessments"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "water_quality_records" ADD CONSTRAINT "water_quality_records_parameter_id_fkey" FOREIGN KEY ("parameter_id") REFERENCES "parameters"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "videos" ADD CONSTRAINT "videos_aquarium_id_fkey" FOREIGN KEY ("aquarium_id") REFERENCES "aquariums"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "videos" ADD CONSTRAINT "videos_assessment_id_fkey" FOREIGN KEY ("assessment_id") REFERENCES "assessments"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "behavior_measurements" ADD CONSTRAINT "behavior_measurements_video_id_fkey" FOREIGN KEY ("video_id") REFERENCES "videos"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "behavior_measurements" ADD CONSTRAINT "behavior_measurements_parameter_id_fkey" FOREIGN KEY ("parameter_id") REFERENCES "parameters"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "assessment_parameter_scores" ADD CONSTRAINT "assessment_parameter_scores_assessment_id_fkey" FOREIGN KEY ("assessment_id") REFERENCES "assessments"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "assessment_parameter_scores" ADD CONSTRAINT "assessment_parameter_scores_parameter_id_fkey" FOREIGN KEY ("parameter_id") REFERENCES "parameters"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "recommendations" ADD CONSTRAINT "recommendations_assessment_id_fkey" FOREIGN KEY ("assessment_id") REFERENCES "assessments"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RecommendationItem" ADD CONSTRAINT "RecommendationItem_recommendationId_fkey" FOREIGN KEY ("recommendationId") REFERENCES "recommendations"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RecommendationItem" ADD CONSTRAINT "RecommendationItem_parameterId_fkey" FOREIGN KEY ("parameterId") REFERENCES "parameters"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
