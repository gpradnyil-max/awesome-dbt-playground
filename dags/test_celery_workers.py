# dags/test_celery_dag.py

from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.python import PythonOperator
from airflow.operators.bash import BashOperator

default_args = {
    'owner': 'airflow',
    'depends_on_past': False,
    'email_on_failure': False,
    'retries': 1,
    'retry_delay': timedelta(minutes=5),
}

def print_worker_info(**context):
    import socket
    print(f"Task running on worker: {socket.gethostname()}")
    return "Success"

with DAG(
    'test_celery_workers',
    default_args=default_args,
    description='Test DAG for Celery workers',
    schedule_interval=None,
    start_date=datetime(2024, 1, 1),
    catchup=False,
    tags=['test'],
) as dag:

    tasks = []
    for i in range(5):
        task = PythonOperator(
            task_id=f'task_{i}',
            python_callable=print_worker_info,
        )
        tasks.append(task)

    # Run all tasks in parallel to test multiple workers
    tasks