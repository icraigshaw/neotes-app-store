# Sourced by umbrelOS. Derived from the device seed, so it is stable and never committed.
export APP_SHIPSTUDIO_LATTICE_DB_PASSWORD="$(derive_entropy "${app_entropy_identifier}-db-password")"
