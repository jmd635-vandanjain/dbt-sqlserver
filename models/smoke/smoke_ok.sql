select
    1 as id,
    'ok' as status,
    '{{ var("run_id", "none") }}' as run_id