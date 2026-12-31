-- =============================================================================
-- ED ESX Legacy + Overextended — Jobs y rangos en español
-- =============================================================================
-- Edita libremente esta lista para cambiar nombres, salarios o cantidad de
-- rangos (grade) de cada trabajo antes de publicar tu recipe en GitHub.
--
-- Columnas de `jobs`:
--   name  = identificador interno (sin espacios ni tildes)
--   label = nombre visible en español
--
-- Columnas de `job_grades`:
--   job_name    = debe coincidir con `jobs.name`
--   grade       = número de rango (0, 1, 2, ...)
--   name        = identificador interno del rango (ej: 'boss' para jefe)
--   label       = nombre visible en español
--   salary      = salario por tick
--   skin_male   = JSON vacío '{}' (se usa illenium-appearance)
--   skin_female = JSON vacío '{}' (se usa illenium-appearance)
-- =============================================================================

-- Limpiar solo los trabajos base que vamos a redefinir en español
DELETE FROM `job_grades` WHERE `job_name` IN (
    'unemployed', 'police', 'ambulance',
    'miner', 'lumberjack', 'garbage', 'trucker',
    'mechanic', 'taxi'
);
DELETE FROM `jobs` WHERE `name` IN (
    'unemployed', 'police', 'ambulance',
    'miner', 'lumberjack', 'garbage', 'trucker',
    'mechanic', 'taxi'
);

-- -----------------------------------------------------------------------------
-- Trabajos (`jobs`)
-- -----------------------------------------------------------------------------
INSERT INTO `jobs` (`name`, `label`) VALUES
    -- Base
    ('unemployed', 'Desempleado'),

    -- Emergencias / Whitelist (6 rangos cada uno)
    ('police', 'Policía'),
    ('ambulance', 'EMS'),

    -- Civiles (1 solo rango)
    ('miner', 'Minero'),
    ('lumberjack', 'Leñador'),
    ('garbage', 'Basurero'),
    ('trucker', 'Mensajero / Camionero'),

    -- Whitelist (5 rangos cada uno)
    ('mechanic', 'Mecánico'),
    ('taxi', 'Taxi');

-- -----------------------------------------------------------------------------
-- Rangos (`job_grades`)
-- -----------------------------------------------------------------------------
INSERT INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`) VALUES
    -- Desempleado (1 rango)
    ('unemployed', 0, 'unemployed', 'Desempleado', 200, '{}', '{}'),

    -- Policía (6 rangos: 0 a 5)
    ('police', 0, 'recruit', 'Cadete', 400, '{}', '{}'),
    ('police', 1, 'officer', 'Oficial', 550, '{}', '{}'),
    ('police', 2, 'senior_officer', 'Oficial Primero', 700, '{}', '{}'),
    ('police', 3, 'sergeant', 'Sargento', 850, '{}', '{}'),
    ('police', 4, 'lieutenant', 'Teniente', 1050, '{}', '{}'),
    ('police', 5, 'boss', 'Comisario', 1300, '{}', '{}'),

    -- EMS / Ambulancia (6 rangos: 0 a 5)
    ('ambulance', 0, 'trainee', 'En Prácticas', 400, '{}', '{}'),
    ('ambulance', 1, 'ambulance', 'Paramédico', 550, '{}', '{}'),
    ('ambulance', 2, 'senior_paramedic', 'Paramédico Senior', 700, '{}', '{}'),
    ('ambulance', 3, 'doctor', 'Médico', 850, '{}', '{}'),
    ('ambulance', 4, 'chief_doctor', 'Jefe de Médicos', 1050, '{}', '{}'),
    ('ambulance', 5, 'boss', 'Director EMS', 1300, '{}', '{}'),

    -- Trabajos civiles (1 solo rango cada uno)
    ('miner', 0, 'employee', 'Minero', 300, '{}', '{}'),
    ('lumberjack', 0, 'employee', 'Leñador', 300, '{}', '{}'),
    ('garbage', 0, 'employee', 'Basurero', 300, '{}', '{}'),
    ('trucker', 0, 'employee', 'Mensajero / Camionero', 320, '{}', '{}'),

    -- Mecánico - Whitelist (5 rangos: 0 a 4)
    ('mechanic', 0, 'apprentice', 'Aprendiz', 350, '{}', '{}'),
    ('mechanic', 1, 'mechanic', 'Mecánico', 500, '{}', '{}'),
    ('mechanic', 2, 'specialist', 'Especialista', 650, '{}', '{}'),
    ('mechanic', 3, 'supervisor', 'Jefe de Taller', 850, '{}', '{}'),
    ('mechanic', 4, 'boss', 'Dueño', 1100, '{}', '{}'),

    -- Taxi - Whitelist (5 rangos: 0 a 4)
    ('taxi', 0, 'trainee', 'En Prácticas', 320, '{}', '{}'),
    ('taxi', 1, 'driver', 'Taxista', 450, '{}', '{}'),
    ('taxi', 2, 'senior_driver', 'Conductor Senior', 600, '{}', '{}'),
    ('taxi', 3, 'supervisor', 'Supervisor', 780, '{}', '{}'),
    ('taxi', 4, 'boss', 'Gerente', 1000, '{}', '{}');
