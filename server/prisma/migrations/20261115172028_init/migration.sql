-- CreateTable
CREATE TABLE `usuarios` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `email` VARCHAR(191) NOT NULL,
    `passwordHash` VARCHAR(191) NOT NULL,
    `rol` ENUM('EMPLEADO', 'SUPERVISOR', 'ADMINISTRADOR') NOT NULL DEFAULT 'EMPLEADO',
    `activo` BOOLEAN NOT NULL DEFAULT true,
    `ultimoAcceso` DATETIME(3) NULL,
    `creadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `actualizadoEn` DATETIME(3) NOT NULL,

    UNIQUE INDEX `usuarios_email_key`(`email`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `areas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(191) NOT NULL,
    `descripcion` VARCHAR(191) NULL,
    `activo` BOOLEAN NOT NULL DEFAULT true,
    `creadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `areas_nombre_key`(`nombre`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `empleados` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `numeroEmpleado` VARCHAR(191) NOT NULL,
    `nombre` VARCHAR(191) NOT NULL,
    `apellidos` VARCHAR(191) NOT NULL,
    `alias` VARCHAR(191) NULL,
    `puesto` VARCHAR(191) NULL,
    `telefono` VARCHAR(191) NULL,
    `fechaIngreso` DATE NOT NULL,
    `fechaBaja` DATE NULL,
    `motivoBaja` VARCHAR(191) NULL,
    `activo` BOOLEAN NOT NULL DEFAULT true,
    `participaEnBonos` BOOLEAN NOT NULL DEFAULT true,
    `creadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `actualizadoEn` DATETIME(3) NOT NULL,
    `usuarioId` INTEGER NOT NULL,
    `areaId` INTEGER NOT NULL,
    `supervisorId` INTEGER NULL,

    UNIQUE INDEX `empleados_numeroEmpleado_key`(`numeroEmpleado`),
    UNIQUE INDEX `empleados_usuarioId_key`(`usuarioId`),
    INDEX `empleados_areaId_idx`(`areaId`),
    INDEX `empleados_supervisorId_idx`(`supervisorId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `turnos` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(191) NOT NULL,
    `horaEntrada` TIME(0) NOT NULL,
    `horaSalida` TIME(0) NOT NULL,
    `horaEntrada2` TIME(0) NULL,
    `horaSalida2` TIME(0) NULL,
    `activo` BOOLEAN NOT NULL DEFAULT true,

    UNIQUE INDEX `turnos_nombre_key`(`nombre`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `periodos_quincenales` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `anio` INTEGER NOT NULL,
    `mes` INTEGER NOT NULL,
    `numero` INTEGER NOT NULL,
    `fechaInicio` DATE NOT NULL,
    `fechaFin` DATE NOT NULL,
    `estado` ENUM('ABIERTO', 'CERRADO') NOT NULL DEFAULT 'ABIERTO',

    UNIQUE INDEX `periodos_quincenales_anio_mes_numero_key`(`anio`, `mes`, `numero`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `horarios` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `fecha` DATE NOT NULL,
    `tipoDia` ENUM('LABORAL', 'DESCANSO', 'DESCANSO_OBLIGATORIO', 'VACACIONES', 'PERMISO', 'INCAPACIDAD', 'CAPACITACION', 'GUARDIA', 'FESTIVO', 'SIN_ASIGNAR') NOT NULL DEFAULT 'LABORAL',
    `horaEntrada` TIME(0) NULL,
    `horaSalida` TIME(0) NULL,
    `horaEntrada2` TIME(0) NULL,
    `horaSalida2` TIME(0) NULL,
    `requiereOficina` BOOLEAN NOT NULL DEFAULT false,
    `nota` VARCHAR(191) NULL,
    `empleadoId` INTEGER NOT NULL,
    `turnoId` INTEGER NULL,
    `periodoId` INTEGER NOT NULL,

    INDEX `horarios_periodoId_idx`(`periodoId`),
    UNIQUE INDEX `horarios_empleadoId_fecha_key`(`empleadoId`, `fecha`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `eventos_calendario` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `fecha` DATE NOT NULL,
    `tipo` ENUM('CORTE', 'SUSPENSION', 'FESTIVO', 'INTEGRACION', 'OTRO') NOT NULL,
    `descripcion` VARCHAR(191) NULL,
    `areaId` INTEGER NULL,

    INDEX `eventos_calendario_fecha_idx`(`fecha`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ubicaciones_permitidas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(191) NOT NULL,
    `latitud` DECIMAL(10, 7) NOT NULL,
    `longitud` DECIMAL(10, 7) NOT NULL,
    `radioMetros` INTEGER NOT NULL DEFAULT 100,
    `activa` BOOLEAN NOT NULL DEFAULT true,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `registros_asistencia` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tipo` ENUM('ENTRADA', 'SALIDA') NOT NULL,
    `origen` ENUM('FOTO', 'MANUAL') NOT NULL DEFAULT 'FOTO',
    `registradoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `fotoRuta` VARCHAR(191) NULL,
    `fechaHoraFoto` DATETIME(3) NULL,
    `latitud` DECIMAL(10, 7) NULL,
    `longitud` DECIMAL(10, 7) NULL,
    `ubicacionTexto` VARCHAR(191) NULL,
    `dentroDeUbicacion` BOOLEAN NULL,
    `textoExtraido` TEXT NULL,
    `confianzaLectura` DECIMAL(5, 2) NULL,
    `estadoRevision` ENUM('VALIDO', 'REVISION_MANUAL', 'RECHAZADO') NOT NULL DEFAULT 'REVISION_MANUAL',
    `motivoRevision` VARCHAR(191) NULL,
    `revisadoEn` DATETIME(3) NULL,
    `empleadoId` INTEGER NOT NULL,
    `revisadoPorId` INTEGER NULL,
    `capturadoPorId` INTEGER NULL,

    INDEX `registros_asistencia_empleadoId_registradoEn_idx`(`empleadoId`, `registradoEn`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `asistencias_diarias` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `fecha` DATE NOT NULL,
    `estado` ENUM('PENDIENTE', 'ASISTENCIA', 'RETARDO', 'INASISTENCIA', 'SALIDA_ANTICIPADA', 'DESCANSO', 'VACACIONES', 'PERMISO', 'INCAPACIDAD', 'CAPACITACION') NOT NULL DEFAULT 'PENDIENTE',
    `minutosRetardo` INTEGER NOT NULL DEFAULT 0,
    `minutosTrabajados` INTEGER NOT NULL DEFAULT 0,
    `minutosSalidaAnticipada` INTEGER NOT NULL DEFAULT 0,
    `sinFoto` BOOLEAN NOT NULL DEFAULT false,
    `fueraDeOficina` BOOLEAN NOT NULL DEFAULT false,
    `sinSalida` BOOLEAN NOT NULL DEFAULT false,
    `sinChatAbierto` BOOLEAN NOT NULL DEFAULT false,
    `horarioExtra` BOOLEAN NOT NULL DEFAULT false,
    `pierdeBono` BOOLEAN NOT NULL DEFAULT false,
    `definitivo` BOOLEAN NOT NULL DEFAULT false,
    `observaciones` VARCHAR(191) NULL,
    `calculadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `empleadoId` INTEGER NOT NULL,
    `horarioId` INTEGER NULL,
    `entradaId` INTEGER NULL,
    `salidaId` INTEGER NULL,

    UNIQUE INDEX `asistencias_diarias_horarioId_key`(`horarioId`),
    UNIQUE INDEX `asistencias_diarias_empleadoId_fecha_key`(`empleadoId`, `fecha`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `incidencias` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tipo` ENUM('RETARDO', 'INASISTENCIA', 'SALIDA_ANTICIPADA', 'SIN_FOTO', 'FUERA_DE_OFICINA', 'OTRO') NOT NULL,
    `descripcion` TEXT NOT NULL,
    `evidenciaRuta` VARCHAR(191) NULL,
    `estado` ENUM('PENDIENTE', 'APROBADA', 'RECHAZADA') NOT NULL DEFAULT 'PENDIENTE',
    `observacionesResolucion` VARCHAR(191) NULL,
    `resueltaEn` DATETIME(3) NULL,
    `creadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `empleadoId` INTEGER NOT NULL,
    `asistenciaId` INTEGER NULL,
    `resueltaPorId` INTEGER NULL,

    INDEX `incidencias_empleadoId_estado_idx`(`empleadoId`, `estado`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `politica_vacaciones` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `aniosAntiguedad` INTEGER NOT NULL,
    `diasCorresponden` INTEGER NOT NULL,

    UNIQUE INDEX `politica_vacaciones_aniosAntiguedad_key`(`aniosAntiguedad`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `saldos_vacaciones` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `anio` INTEGER NOT NULL,
    `aniosLaborados` INTEGER NOT NULL,
    `diasCorresponden` INTEGER NOT NULL,
    `diasTomados` INTEGER NOT NULL DEFAULT 0,
    `estado` ENUM('PENDIENTE', 'PARCIAL', 'TOMADAS', 'NO_APLICA') NOT NULL DEFAULT 'PENDIENTE',
    `observaciones` VARCHAR(191) NULL,
    `empleadoId` INTEGER NOT NULL,

    UNIQUE INDEX `saldos_vacaciones_empleadoId_anio_key`(`empleadoId`, `anio`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `solicitudes_ausencia` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tipo` ENUM('VACACIONES', 'PERMISO_ECONOMICO', 'PERMISO', 'TIEMPO_POR_TIEMPO', 'PERMUTA', 'INCAPACIDAD') NOT NULL,
    `fechaInicio` DATE NOT NULL,
    `fechaFin` DATE NOT NULL,
    `diasSolicitados` INTEGER NULL,
    `esEmergencia` BOOLEAN NOT NULL DEFAULT false,
    `motivo` VARCHAR(191) NULL,
    `evidenciaRuta` VARCHAR(191) NULL,
    `fechaCompensacion` DATE NULL,
    `estado` ENUM('PENDIENTE', 'APROBADA', 'RECHAZADA') NOT NULL DEFAULT 'PENDIENTE',
    `observacionesResolucion` VARCHAR(191) NULL,
    `resueltaEn` DATETIME(3) NULL,
    `creadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `empleadoId` INTEGER NOT NULL,
    `empleadoCompensaId` INTEGER NULL,
    `resueltaPorId` INTEGER NULL,

    INDEX `solicitudes_ausencia_empleadoId_estado_idx`(`empleadoId`, `estado`),
    INDEX `solicitudes_ausencia_fechaInicio_fechaFin_idx`(`fechaInicio`, `fechaFin`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `clientes` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `wisphubId` VARCHAR(191) NOT NULL,
    `nombre` VARCHAR(191) NULL,
    `ultimaSincronizacion` DATETIME(3) NULL,
    `creadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `clientes_wisphubId_key`(`wisphubId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ventas` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `folioOperacion` VARCHAR(191) NULL,
    `fecha` DATE NOT NULL,
    `descripcion` VARCHAR(191) NULL,
    `monto` DECIMAL(12, 2) NULL,
    `creadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `empleadoId` INTEGER NOT NULL,
    `clienteId` INTEGER NOT NULL,
    `periodoId` INTEGER NOT NULL,

    UNIQUE INDEX `ventas_folioOperacion_key`(`folioOperacion`),
    UNIQUE INDEX `ventas_clienteId_key`(`clienteId`),
    INDEX `ventas_empleadoId_periodoId_idx`(`empleadoId`, `periodoId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `reglas_bono` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(191) NOT NULL,
    `tipo` ENUM('POR_VENTA', 'PUNTUALIDAD_ASISTENCIA') NOT NULL,
    `monto` DECIMAL(10, 2) NOT NULL,
    `montoConVacaciones` DECIMAL(10, 2) NULL,
    `condiciones` JSON NULL,
    `vigenteDesde` DATE NOT NULL,
    `vigenteHasta` DATE NULL,
    `activa` BOOLEAN NOT NULL DEFAULT true,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `comisiones` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `importe` DECIMAL(12, 2) NOT NULL,
    `estado` ENUM('BORRADOR', 'REVISADO', 'AUTORIZADO') NOT NULL DEFAULT 'BORRADOR',
    `calculadaEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `ventaId` INTEGER NOT NULL,
    `empleadoId` INTEGER NOT NULL,
    `reglaId` INTEGER NOT NULL,
    `periodoId` INTEGER NOT NULL,

    INDEX `comisiones_empleadoId_periodoId_idx`(`empleadoId`, `periodoId`),
    UNIQUE INDEX `comisiones_ventaId_reglaId_key`(`ventaId`, `reglaId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `bonos_quincenales` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `totalVentas` INTEGER NOT NULL DEFAULT 0,
    `importeVentas` DECIMAL(12, 2) NOT NULL DEFAULT 0,
    `importePuntualidad` DECIMAL(12, 2) NOT NULL DEFAULT 0,
    `conVacaciones` BOOLEAN NOT NULL DEFAULT false,
    `perdioPuntualidad` BOOLEAN NOT NULL DEFAULT false,
    `total` DECIMAL(12, 2) NOT NULL DEFAULT 0,
    `observaciones` TEXT NULL,
    `estado` ENUM('BORRADOR', 'REVISADO', 'AUTORIZADO') NOT NULL DEFAULT 'BORRADOR',
    `calculadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `empleadoId` INTEGER NOT NULL,
    `periodoId` INTEGER NOT NULL,

    UNIQUE INDEX `bonos_quincenales_empleadoId_periodoId_key`(`empleadoId`, `periodoId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `conceptos_nomina` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(191) NOT NULL,
    `tipo` ENUM('PERCEPCION', 'DESCUENTO') NOT NULL,
    `descripcion` VARCHAR(191) NULL,
    `activo` BOOLEAN NOT NULL DEFAULT true,

    UNIQUE INDEX `conceptos_nomina_nombre_key`(`nombre`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `movimientos_nomina` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `importe` DECIMAL(12, 2) NOT NULL,
    `origen` VARCHAR(191) NULL,
    `referenciaId` INTEGER NULL,
    `detalle` VARCHAR(191) NULL,
    `estado` ENUM('PENDIENTE', 'VALIDADO', 'RECHAZADO') NOT NULL DEFAULT 'PENDIENTE',
    `creadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `empleadoId` INTEGER NOT NULL,
    `periodoId` INTEGER NOT NULL,
    `conceptoId` INTEGER NOT NULL,

    INDEX `movimientos_nomina_empleadoId_periodoId_idx`(`empleadoId`, `periodoId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `notificaciones` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tipo` VARCHAR(191) NOT NULL,
    `titulo` VARCHAR(191) NOT NULL,
    `mensaje` TEXT NOT NULL,
    `canal` ENUM('INTERNA', 'CORREO') NOT NULL DEFAULT 'INTERNA',
    `leida` BOOLEAN NOT NULL DEFAULT false,
    `enviadaEn` DATETIME(3) NULL,
    `creadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `usuarioId` INTEGER NOT NULL,

    INDEX `notificaciones_usuarioId_leida_idx`(`usuarioId`, `leida`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `historial_operaciones` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `accion` VARCHAR(191) NOT NULL,
    `entidad` VARCHAR(191) NOT NULL,
    `entidadId` INTEGER NULL,
    `datosAnteriores` JSON NULL,
    `datosNuevos` JSON NULL,
    `creadoEn` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `usuarioId` INTEGER NULL,

    INDEX `historial_operaciones_entidad_entidadId_idx`(`entidad`, `entidadId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `configuracion` (
    `clave` VARCHAR(191) NOT NULL,
    `valor` JSON NOT NULL,
    `descripcion` VARCHAR(191) NULL,

    PRIMARY KEY (`clave`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `empleados` ADD CONSTRAINT `empleados_usuarioId_fkey` FOREIGN KEY (`usuarioId`) REFERENCES `usuarios`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `empleados` ADD CONSTRAINT `empleados_areaId_fkey` FOREIGN KEY (`areaId`) REFERENCES `areas`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `empleados` ADD CONSTRAINT `empleados_supervisorId_fkey` FOREIGN KEY (`supervisorId`) REFERENCES `empleados`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `horarios` ADD CONSTRAINT `horarios_empleadoId_fkey` FOREIGN KEY (`empleadoId`) REFERENCES `empleados`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `horarios` ADD CONSTRAINT `horarios_turnoId_fkey` FOREIGN KEY (`turnoId`) REFERENCES `turnos`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `horarios` ADD CONSTRAINT `horarios_periodoId_fkey` FOREIGN KEY (`periodoId`) REFERENCES `periodos_quincenales`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `eventos_calendario` ADD CONSTRAINT `eventos_calendario_areaId_fkey` FOREIGN KEY (`areaId`) REFERENCES `areas`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `registros_asistencia` ADD CONSTRAINT `registros_asistencia_empleadoId_fkey` FOREIGN KEY (`empleadoId`) REFERENCES `empleados`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `registros_asistencia` ADD CONSTRAINT `registros_asistencia_revisadoPorId_fkey` FOREIGN KEY (`revisadoPorId`) REFERENCES `usuarios`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `registros_asistencia` ADD CONSTRAINT `registros_asistencia_capturadoPorId_fkey` FOREIGN KEY (`capturadoPorId`) REFERENCES `usuarios`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `asistencias_diarias` ADD CONSTRAINT `asistencias_diarias_empleadoId_fkey` FOREIGN KEY (`empleadoId`) REFERENCES `empleados`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `asistencias_diarias` ADD CONSTRAINT `asistencias_diarias_horarioId_fkey` FOREIGN KEY (`horarioId`) REFERENCES `horarios`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `asistencias_diarias` ADD CONSTRAINT `asistencias_diarias_entradaId_fkey` FOREIGN KEY (`entradaId`) REFERENCES `registros_asistencia`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `asistencias_diarias` ADD CONSTRAINT `asistencias_diarias_salidaId_fkey` FOREIGN KEY (`salidaId`) REFERENCES `registros_asistencia`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `incidencias` ADD CONSTRAINT `incidencias_empleadoId_fkey` FOREIGN KEY (`empleadoId`) REFERENCES `empleados`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `incidencias` ADD CONSTRAINT `incidencias_asistenciaId_fkey` FOREIGN KEY (`asistenciaId`) REFERENCES `asistencias_diarias`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `incidencias` ADD CONSTRAINT `incidencias_resueltaPorId_fkey` FOREIGN KEY (`resueltaPorId`) REFERENCES `usuarios`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `saldos_vacaciones` ADD CONSTRAINT `saldos_vacaciones_empleadoId_fkey` FOREIGN KEY (`empleadoId`) REFERENCES `empleados`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `solicitudes_ausencia` ADD CONSTRAINT `solicitudes_ausencia_empleadoId_fkey` FOREIGN KEY (`empleadoId`) REFERENCES `empleados`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `solicitudes_ausencia` ADD CONSTRAINT `solicitudes_ausencia_empleadoCompensaId_fkey` FOREIGN KEY (`empleadoCompensaId`) REFERENCES `empleados`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `solicitudes_ausencia` ADD CONSTRAINT `solicitudes_ausencia_resueltaPorId_fkey` FOREIGN KEY (`resueltaPorId`) REFERENCES `usuarios`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ventas` ADD CONSTRAINT `ventas_empleadoId_fkey` FOREIGN KEY (`empleadoId`) REFERENCES `empleados`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ventas` ADD CONSTRAINT `ventas_clienteId_fkey` FOREIGN KEY (`clienteId`) REFERENCES `clientes`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ventas` ADD CONSTRAINT `ventas_periodoId_fkey` FOREIGN KEY (`periodoId`) REFERENCES `periodos_quincenales`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `comisiones` ADD CONSTRAINT `comisiones_ventaId_fkey` FOREIGN KEY (`ventaId`) REFERENCES `ventas`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `comisiones` ADD CONSTRAINT `comisiones_empleadoId_fkey` FOREIGN KEY (`empleadoId`) REFERENCES `empleados`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `comisiones` ADD CONSTRAINT `comisiones_reglaId_fkey` FOREIGN KEY (`reglaId`) REFERENCES `reglas_bono`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `comisiones` ADD CONSTRAINT `comisiones_periodoId_fkey` FOREIGN KEY (`periodoId`) REFERENCES `periodos_quincenales`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `bonos_quincenales` ADD CONSTRAINT `bonos_quincenales_empleadoId_fkey` FOREIGN KEY (`empleadoId`) REFERENCES `empleados`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `bonos_quincenales` ADD CONSTRAINT `bonos_quincenales_periodoId_fkey` FOREIGN KEY (`periodoId`) REFERENCES `periodos_quincenales`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `movimientos_nomina` ADD CONSTRAINT `movimientos_nomina_empleadoId_fkey` FOREIGN KEY (`empleadoId`) REFERENCES `empleados`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `movimientos_nomina` ADD CONSTRAINT `movimientos_nomina_periodoId_fkey` FOREIGN KEY (`periodoId`) REFERENCES `periodos_quincenales`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `movimientos_nomina` ADD CONSTRAINT `movimientos_nomina_conceptoId_fkey` FOREIGN KEY (`conceptoId`) REFERENCES `conceptos_nomina`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `notificaciones` ADD CONSTRAINT `notificaciones_usuarioId_fkey` FOREIGN KEY (`usuarioId`) REFERENCES `usuarios`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `historial_operaciones` ADD CONSTRAINT `historial_operaciones_usuarioId_fkey` FOREIGN KEY (`usuarioId`) REFERENCES `usuarios`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;
