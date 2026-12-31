-- =============================================================================
-- Compatibilidad de esquema ESX sin `esx_skin`
-- =============================================================================
-- `esx_multicharacter` selecciona la columna `skin` de la tabla `users`.
-- Al usar `illenium-appearance` en lugar de `esx_skin`, añadimos la columna
-- `skin` si no existe para evitar el error "Unknown column 'skin' in 'SELECT'".
-- =============================================================================

ALTER TABLE `users`
    ADD COLUMN IF NOT EXISTS `skin` LONGTEXT NULL DEFAULT NULL;
