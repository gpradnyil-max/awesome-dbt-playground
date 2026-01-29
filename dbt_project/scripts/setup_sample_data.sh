#!/bin/bash
# Setup sample source data in BigQuery
# Usage: ./setup_sample_data.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SQL_FILE="${SCRIPT_DIR}/create_sample_sources.sql"

echo "Setting up sample source data in BigQuery..."
echo "Project: advait-prad-shweta"
echo "Location: europe-west2"
echo ""

# Check if bq CLI is available
if ! command -v bq &> /dev/null; then
    echo "ERROR: bq CLI not found. Please either:"
    echo "  1. Install Google Cloud SDK: https://cloud.google.com/sdk/docs/install"
    echo "  2. Or copy the SQL from ${SQL_FILE} and run it in BigQuery console"
    exit 1
fi

# Run the SQL script
echo "Running SQL script..."
bq query --use_legacy_sql=false --location=europe-west2 < "${SQL_FILE}"

echo ""
echo "Done! Sample data has been created in BigQuery."
echo ""
echo "You can now run dbt:"
echo "  cd dbt_project"
echo "  dbt run --profiles-dir ."
