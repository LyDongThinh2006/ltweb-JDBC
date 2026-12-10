BEGIN;
SELECT pg_advisory_xact_lock(hashtext('murach-init'));
SELECT to_regclass('public.users') IS NULL AS needs_init \gset
\if :needs_init
    \ir murach.sql
\endif
COMMIT;
