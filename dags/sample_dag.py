"""
Sample dbt DAG using BashOperator.

This DAG runs the full dbt workflow:
1. dbt debug - verify connection
2. dbt deps - install packages (if needed)
3. dbt seed - load seed data
4. dbt run - run all models
5. dbt test - run data tests
"""

from airflow import DAG
from airflow.operators.bash import BashOperator
from datetime import datetime
import os

# Configuration
DBT_VENV = os.environ.get(
    'DBT_VENV_PATH',
    '/Users/<path>/.venv/bin/dbt'
)
DBT_PROJECT_DIR = '/Users/<path>/Workspace/awesome-dbt-playground/dbt_project'
GCP_CREDENTIALS = '/Users/<path>/SOFTWARE/SA.json'

# Common environment for all tasks
DBT_ENV = {
    'GOOGLE_APPLICATION_CREDENTIALS': GCP_CREDENTIALS,
}

# Base command with project and profile dirs
DBT_BASE_CMD = f'{DBT_VENV} {{cmd}} --project-dir {DBT_PROJECT_DIR} --profiles-dir {DBT_PROJECT_DIR}'

with DAG(
    'dbt_example',
    start_date=datetime(2024, 1, 1),
    schedule=None,
    catchup=False,
    tags=['dbt', 'example'],
    doc_md=__doc__,
) as dag:

    # Step 1: Debug - verify dbt can connect to BigQuery
    dbt_debug = BashOperator(
        task_id='dbt_debug',
        bash_command=DBT_BASE_CMD.format(cmd='debug'),
        env=DBT_ENV,
        append_env=True,
    )

    # Step 2: Deps - install dbt packages (dbt_utils, etc.)
    dbt_deps = BashOperator(
        task_id='dbt_deps',
        bash_command=DBT_BASE_CMD.format(cmd='deps'),
        env=DBT_ENV,
        append_env=True,
    )

    # Step 3: Seed - load seed data (country_codes, currency_exchange_rates, opportunity_stage_mapping)
    dbt_seed = BashOperator(
        task_id='dbt_seed',
        bash_command=DBT_BASE_CMD.format(cmd='seed'),
        env=DBT_ENV,
        append_env=True,
    )

    # Step 4: Run - execute all models (staging -> intermediate -> marts)
    dbt_run = BashOperator(
        task_id='dbt_run',
        bash_command=DBT_BASE_CMD.format(cmd='run'),
        env=DBT_ENV,
        append_env=True,
    )

    # Step 5: Test - run data quality tests
    dbt_test = BashOperator(
        task_id='dbt_test',
        bash_command=DBT_BASE_CMD.format(cmd='test'),
        env=DBT_ENV,
        append_env=True,
    )

    # Task dependencies: debug -> deps -> seed -> run -> test
    dbt_debug >> dbt_deps >> dbt_seed >> dbt_run >> dbt_test
