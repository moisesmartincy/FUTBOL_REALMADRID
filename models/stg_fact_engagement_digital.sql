{{ config(materialized='view') }}

SELECT
    engagement_id,
    seguidores_total,
    (likes + comentarios + shares) as interacciones_totales, 
    DIV0((likes + comentarios + shares), seguidores_total) * 100 as engagement_rate_calculado, -- Corregido a DIV0
    CASE 
        WHEN sentimiento_positivo_pct > 80 THEN 'Excelente'
        WHEN sentimiento_positivo_pct > 50 THEN 'Positivo'
        ELSE 'Neutral/Negativo'
    END as calificacion_sentimiento, 
    CAST(tiempo_id AS INT) as fecha_llave 
FROM {{ source('estrella3', 'FACT_ENGAGEMENT_DIGITAL') }}