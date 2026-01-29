"""
Astronomer Cosmos DAG for orchestrating the dbt project.

This DAG uses Cosmos to parse the dbt project DAG and create
individual Airflow tasks per dbt model, preserving the dependency graph.

Authentication: Uses Google Cloud OAuth via the Airflow connection
'google_cloud_default'. Ensure this connection is configured in your
Airflow environment.

Environment selection: Set the DBT_TARGET environment variable to
'dev', 'uat', or 'prod' to control which BigQuery project/dataset
the pipeline targets.
"""

import os
from datetime import datetime
from pathlib import Path

from airflow import DAG
from airflow.operators.empty import EmptyOperator
from cosmos.constants import InvocationMode

# ---------------------------------------------------------------------------
# Path configuration - handle both local and Docker environments
# ---------------------------------------------------------------------------


DBT_PROJECT_PATH = Path("/Users/<path>/Workspace/awesome-dbt-playground/dbt_project")

# ---------------------------------------------------------------------------
# Environment-driven configuration
# ---------------------------------------------------------------------------
TARGET_NAME = os.getenv("DBT_TARGET", "dev")
GCP_PROJECT_ID = os.getenv("GCP_PROJECT_ID", "advait-prad-shweta")
DBT_DATASET = os.getenv("DBT_DATASET", "analytics_dev")
BQ_LOCATION = os.getenv("BQ_LOCATION", "europe-west2")

# ---------------------------------------------------------------------------
# DAG definition
# ---------------------------------------------------------------------------
with DAG(
    dag_id="dbt_cosmos_pipeline",
    start_date=datetime(2024, 1, 1),
    schedule="@daily",
    catchup=False,
    tags=["dbt", "cosmos", "bigquery"],
    default_args={
        "owner": "data-engineering",
        "retries": 2,
    },
    doc_md=__doc__,
) as dag:

    start = EmptyOperator(task_id="start")
    end = EmptyOperator(task_id="end")
    GCP_CREDENTIALS = '/Users/<path>/SOFTWARE/SA.json'


    ENV = {
        "DBT_LOG_FORMAT": "text",
        "DBT_DEBUG": 1,
        "DBT_PARTIAL_PARSE": "0",
        "COSMOS_LOG_LEVEL": "DEBUG",
        "AIRFLOW__COSMOS__ENRICH_LOGGING": "true",
        "GOOGLE_APPLICATION_CREDENTIALS": GCP_CREDENTIALS,
    }
    # Import Cosmos only when project exists to avoid import errors
    from cosmos import (
        DbtTaskGroup,
        ProjectConfig,
        ProfileConfig,
        RenderConfig,
        ExecutionConfig,
    )
    from cosmos.profiles import GoogleCloudOauthProfileMapping
    from cosmos.constants import TestBehavior, LoadMode

    profile_config = ProfileConfig(
        profile_name="awesome_dbt_playground",
        target_name=TARGET_NAME,
        profiles_yml_filepath=str(DBT_PROJECT_PATH / "profiles.yml"),
    )

    execution_config = ExecutionConfig(
        invocation_mode=InvocationMode.SUBPROCESS,
    )

    dbt_tasks = DbtTaskGroup(
        group_id="dbt_transform",
        project_config=ProjectConfig(
            dbt_project_path=str(DBT_PROJECT_PATH)
        ),
        profile_config=profile_config,
        execution_config=execution_config,
        render_config=RenderConfig(
            test_behavior=TestBehavior.AFTER_EACH,
            load_method=LoadMode.AUTOMATIC,
        ),
        operator_args={
            "full_refresh": True,
            "append_env": True,
            "env": ENV
        },
    )

    start >> dbt_tasks >> end
