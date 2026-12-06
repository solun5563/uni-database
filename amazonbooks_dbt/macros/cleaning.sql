
{% macro clean_isbn(col) -%}
    CASE
        WHEN UPPER(TRIM({{ col }})) ~ '^[0-9]+X?$' AND LENGTH(TRIM({{ col }})) < 10
            THEN LPAD(UPPER(TRIM({{ col }})), 10, '0')
        ELSE UPPER(TRIM({{ col }}))
    END
{%- endmacro %}


{% macro fix_encoding(col) -%}
    CASE
        WHEN {{ col }} ~ '^([\u0001-\u007F]|[ÂÃ][\u0080-¿])*$'
            THEN CONVERT_FROM(CONVERT_TO({{ col }}, 'LATIN1'), 'UTF8')
        ELSE {{ col }}
    END
{%- endmacro %}
{% macro clean_text(col) -%}
    CASE
        WHEN UPPER(TRIM({{ col }})) IN ('', 'NULL', 'NONE', 'NA', 'N/A', 'UNKNOWN', 'NOT APPLICABLE', 'NOT APPLICABLE (NA )')
            THEN NULL
        ELSE TRIM(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE({{ col }},
            '&amp;', '&'), '&lt;', '<'), '&#160;', ' '), '&reg;', CHR(174)), '\"', '"'))
    END
{%- endmacro %}
