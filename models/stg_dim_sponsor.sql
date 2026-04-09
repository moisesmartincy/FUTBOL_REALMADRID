SELECT
    sponsor_id,
    nombre,
    UPPER(TRIM(sector)) as sector_estandarizado, -- T7: Consistencia en categorías
    DATEDIFF(day, fecha_inicio, fecha_fin) as duracion_contrato_dias, -- T8: Cálculo de duración
    REPLACE(REPLACE(pais_origen, 'http://', ''), 'https://', '') as origen_limpio, -- T9: Limpieza de strings
    COALESCE(tipo_patrocinio, 'Regional') as tipo_normalizado -- T10: Tratamiento de nulos persistentes
FROM {{ source('estrella3', 'DIM_SPONSOR') }}