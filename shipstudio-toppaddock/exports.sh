# Sourced by umbrelOS before the containers start.
#
# derive_entropy is seeded from the device seed, so these are stable across
# restarts, updates and backups-restored-to-the-same-Umbrel, and never have to
# be committed or typed in. Different labels give unrelated values; never
# reuse a label for two secrets.
export APP_SHIPSTUDIO_TOPPADDOCK_DB_PASSWORD="$(derive_entropy "${app_entropy_identifier}-db-password")"
export APP_SHIPSTUDIO_TOPPADDOCK_SESSION_SECRET="$(derive_entropy "${app_entropy_identifier}-session-secret")"
