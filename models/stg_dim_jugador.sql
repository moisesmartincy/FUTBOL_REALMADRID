SELECT
    jugador_id,
    UPPER(TRIM(nombre_completo)) as nombre_limpio, -- T1: Estandarización de texto
    COALESCE(INITCAP(nacionalidad), 'España') as nacionalidad_refinada, -- T2: Nulos y Capitalización
    DATEDIFF(year, fecha_nacimiento, CURRENT_DATE()) as edad_actual, -- T3: Cálculo de edad
    CASE 
        WHEN valor_mercado_eur >= 80000000 THEN 'Galáctico'
        WHEN valor_mercado_eur >= 30000000 THEN 'Top'
        ELSE 'Regular'
    END as categoria_mercado, -- T4: Segmentación de datos
    CAST(valor_mercado_eur AS DECIMAL(15,2)) as valor_mercado_normalizado, -- T5: Casting estricto
    IFF(activo = 1, TRUE, FALSE) as es_plantilla_activa -- T6: Conversión booleana
FROM {{ source('compartido', 'DIM_JUGADOR') }}