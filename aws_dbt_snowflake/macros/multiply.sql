

{% macro multiply(num1, num2,precision) %}

round({{ num1 }} * {{ num2 }},{{precision}})

{% endmacro %}