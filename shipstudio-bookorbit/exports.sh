# Sourced by umbrelOS before the containers start.
#
# derive_entropy is seeded from the device, so these stay the same across
# restarts and updates and never need to be committed. Never change a label:
# that changes the secret, which locks BookOrbit out of its database or makes
# saved credentials unreadable.
export APP_SHIPSTUDIO_BOOKORBIT_DB_PASSWORD="$(derive_entropy "${app_entropy_identifier}-db-password")"
export APP_SHIPSTUDIO_BOOKORBIT_JWT_SECRET="$(derive_entropy "${app_entropy_identifier}-jwt-secret")"
export APP_SHIPSTUDIO_BOOKORBIT_EMAIL_KEY="$(derive_entropy "${app_entropy_identifier}-email-key")"
export APP_SHIPSTUDIO_BOOKORBIT_MIGRATION_KEY="$(derive_entropy "${app_entropy_identifier}-migration-key")"
export APP_SHIPSTUDIO_BOOKORBIT_REQUEST_KEY="$(derive_entropy "${app_entropy_identifier}-request-key")"
export APP_SHIPSTUDIO_BOOKORBIT_AI_KEY="$(derive_entropy "${app_entropy_identifier}-ai-key")"
