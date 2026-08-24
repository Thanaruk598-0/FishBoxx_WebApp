-- CreateTable
CREATE TABLE "component_weights" (
    "id" UUID NOT NULL,
    "component" VARCHAR(20) NOT NULL,
    "weight" DECIMAL(10,6) NOT NULL,
    "method" VARCHAR(20) NOT NULL DEFAULT 'AHP',
    "status" VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "component_weights_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "parameter_weights" (
    "id" UUID NOT NULL,
    "parameter_id" UUID NOT NULL,
    "weight" DECIMAL(10,6) NOT NULL,
    "method" VARCHAR(20) NOT NULL DEFAULT 'RESEARCH',
    "status" VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "parameter_weights_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "component_weights_component_key" ON "component_weights"("component");

-- CreateIndex
CREATE UNIQUE INDEX "parameter_weights_parameter_id_method_key" ON "parameter_weights"("parameter_id", "method");

-- AddForeignKey
ALTER TABLE "parameter_weights" ADD CONSTRAINT "parameter_weights_parameter_id_fkey" FOREIGN KEY ("parameter_id") REFERENCES "parameters"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
