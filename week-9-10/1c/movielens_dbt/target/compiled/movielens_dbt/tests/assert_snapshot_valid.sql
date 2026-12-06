-- Singular test: vráti riadky snapshotu, kde koniec platnosti predchádza začiatku platnosti.
-- Test prejde, keď dotaz nevráti žiadny riadok.
SELECT
    user_id,
    dbt_valid_from,
    dbt_valid_to
FROM "movielens"."public_snapshots"."snap_users"
WHERE dbt_valid_to IS NOT NULL
  AND dbt_valid_to < dbt_valid_from