{% snapshot snap_users %}

{{
    config(
        schema='snapshots',
        unique_key='user_id',
        strategy='check',
        check_cols=['age', 'occupation_id', 'education_id']
    )
}}

-- SCD Type 2: história zmien veku, povolania a vzdelania používateľa
SELECT * FROM {{ ref('stg_users') }}

{% endsnapshot %}
