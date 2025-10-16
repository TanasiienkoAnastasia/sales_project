import os, pathlib, subprocess

# 1) переписати profiles.yml на schema=default
home = os.path.expanduser("~")
profiles_dir = f"{home}/.dbt"
pathlib.Path(profiles_dir).mkdir(parents=True, exist_ok=True)

DBT_HOST = "dbc-7b2b3ae5-9945.cloud.databricks.com"
DBT_HTTP_PATH = "/sql/1.0/warehouses/dd21a5582f089f4d"
DATABRICKS_TOKEN = "TOKEN"

profiles_yml = f"""
databricks-dev:
  target: dev
  outputs:
    dev:
      type: databricks
      catalog: workspace
      schema: default
      host: "{DBT_HOST}"
      http_path: "{DBT_HTTP_PATH}"
      token: "{DATABRICKS_TOKEN}"
      threads: 4
"""
open(f"{profiles_dir}/profiles.yml","w").write(profiles_yml)
print("profiles.yml -> workspace.default")

# 2) (опціонально) у dbt_project.yml нічого міняти не треба — профіль перекриває схему

# 3) запустити dbt
repo_root = "/Workspace/Users/nastyalivesindream@gmail.com/gyb_sales_project_full"
os.chdir(repo_root)
subprocess.run(f"dbt seed --profiles-dir {profiles_dir} --profile databricks-dev -v", shell=True, check=True)
subprocess.run(f"dbt run  --profiles-dir {profiles_dir} --profile databricks-dev -v", shell=True, check=True)
subprocess.run(f"dbt test --profiles-dir {profiles_dir} --profile databricks-dev -v", shell=True, check=False)

# 4) перевірити таблиці в workspace.default
from pyspark.sql import functions as F
display(spark.sql("SHOW TABLES IN workspace.default"))
