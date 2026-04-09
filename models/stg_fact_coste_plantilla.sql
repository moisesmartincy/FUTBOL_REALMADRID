{{ config(materialized='view') }}

SELECT
    coste_id,
    (salario_mensual_eur + bonus_mensual_eur + amortizacion_mensual_eur) as coste_real_mensual, 
    DIV0(bonus_mensual_eur, salario_mensual_eur) as ratio_incentivo, -- Corregido a DIV0
    ROUND(impacto_ffp_eur, 2) as ffp_normalizado, 
    DIV0(coste_total_mensual_eur, minutos_jugados_mes) as coste_por_minuto -- Corregido a DIV0
FROM {{ source('estrella4', 'FACT_COSTE_PLANTILLA_MENSUAL') }}