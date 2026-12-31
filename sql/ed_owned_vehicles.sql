-- =============================================================================
-- Tabla `owned_vehicles` estándar para ESX + lsrp_vehicleshop + ox_inventory
-- =============================================================================
-- Se incluye porque `lsrp_vehicleshop` no trae su propio archivo .sql.
-- =============================================================================

CREATE TABLE IF NOT EXISTS `owned_vehicles` (
    `owner` VARCHAR(60) DEFAULT NULL,
    `plate` VARCHAR(12) NOT NULL,
    `vehicle` LONGTEXT DEFAULT NULL,
    `type` VARCHAR(20) NOT NULL DEFAULT 'car',
    `job` VARCHAR(20) DEFAULT NULL,
    `stored` TINYINT(1) NOT NULL DEFAULT 0,
    `parking` VARCHAR(60) DEFAULT NULL,
    `pound` VARCHAR(60) DEFAULT NULL,
    PRIMARY KEY (`plate`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
