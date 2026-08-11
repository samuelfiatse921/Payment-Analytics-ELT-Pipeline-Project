from datetime import datetime
from airflow import DAG
from docker.types import Mount
from airflow.providers.standard.operators.python import PythonOperator
from airflow.providers.docker.operators.docker import DockerOperator
import subprocess

default_args = {
    'owner': 'transaction-analytics',
    'depends_on_past': False,
    'email_on_failure': False,
    'email_on_retry': False
}

def run_elt_script():
    script_path = '/opt/airflow/elt/app.py'
    result = subprocess.run(['python', script_path], capture_output=True, text=True)
    if result.returncode != 0:
        raise Exception(f'Script failed with error : {result.stderr}')
    else:
        print(result.stdout)

with DAG(
    dag_id='elt_and_dbt',
    start_date=datetime(2026, 7, 30),
    schedule='*/5 * * * *',
    catchup=False,
    description='Transactions ELT workflow with DBT',
    default_args=default_args
) as dag:
    
    # t1 = PythonOperator(
    #     task_id='run_elt_script',
    #     python_callable=run_elt_script,
    #     dag=dag
    # )

    t1 = DockerOperator(
        task_id="run_meltano_transaction_elt",
        image="project-2-meltano:latest",  # replace with your actual built image name/tag
        api_version="auto",
        auto_remove="success",
        command="run tap-postgres target-postgres",
        force_pull=False,
        docker_url="unix://var/run/docker.sock",
        network_mode="project-2_elt_network",  # must match the network name in docker-compose.yml
        mounts=[
            Mount(
                source="/Applications/data_engineering/tutorials/project-2/meltano/meltano.yml",
                target="/project/meltano.yml",
                type="bind",
            ),
            Mount(
                source="meltano_data",  # named volume, must already exist
                target="/project/.meltano",
                type="volume",
            ),
        ],
        environment={
            "SOURCE_POSTGRES_PASSWORD": "{{ conn.source_postgres.password }}",
            "DESTINATION_POSTGRES_PASSWORD": "{{ conn.destination_postgres.password }}",
        },
        mount_tmp_dir=False,
        dag=dag
    )

    t2 = DockerOperator(
        task_id="run_dbt",
        image="project-2-dbt:latest",
        command=["dbt", "run", "--profiles-dir", "/root/.dbt", "--project-dir", "/dbt"],
        auto_remove="success",
        docker_url="unix://var/run/docker.sock",
        force_pull=False,
        network_mode="project-2_elt_network",
        mounts=[
            Mount(
                source="/Applications/data_engineering/tutorials/project-2/elt_script/transactions_analytics",
                target="/dbt",
                type="bind",
            ),
            Mount(
                source="/Users/macbook/.dbt",
                target="/root/.dbt",
                type="bind",
            ),
        ],
        dag=dag
    )

    t1 >> t2




