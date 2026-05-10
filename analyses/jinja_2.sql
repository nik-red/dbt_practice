{%- set names = ['Nik', 'Roy', 'May', 'Dong'] -%}

{% for name in names -%}

    {% if name != 'May' %}
        Hello {{ name }} - {{ loop.index }}
    {% else %}
        HI {{ name }}, Sorry! - {{ loop.index }}
    {% endif %}

{% endfor %}