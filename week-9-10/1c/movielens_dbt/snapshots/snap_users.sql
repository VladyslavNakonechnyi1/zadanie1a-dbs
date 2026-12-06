{% snapshot snap_users %}

{{
    config(
        schema='snapshots',
        unique_key='user_id',
        strategy='check',
        check_cols=['age', 'gender', 'occupation_id', 'zip_code']
    )
}}

SELECT * FROM {{ ref('stg_users') }}

{% endsnapshot %}
