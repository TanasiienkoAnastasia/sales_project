# DBT + Databricks — Тестове завдання (Дата-аналітик)

Цей репозиторій реалізує тестове завдання для позиції Дата-аналітика у вигляді dbt-проєкту, який запускається у Databricks.

## ⚙️ Швидкий старт (через Databricks)
1. Створіть у Databricks новий **Repo** і підключіть ваш GitHub.
2. Завантажте або розпакуйте цей проєкт у репозиторій.
3. Створіть notebook для виконання dbt команд (див. `notebooks/run_dbt_in_databricks.py`).
4. Додайте ваш Databricks Token у Secret Scope:
   ```bash
   databricks secrets create-scope --scope dbt
   databricks secrets put --scope dbt --key databricks_token
   ```
5. У notebook комірках запустіть:
   ```python
   import os
   os.environ['DATABRICKS_TOKEN'] = dbutils.secrets.get(scope="dbt", key="databricks_token")
   ```
6. Далі виконайте dbt команди:
   ```bash
   %sh
   cd /Workspace/Repos/<your_email>/gyb_sales_project_full
   dbt debug
   dbt seed
   dbt run
   dbt test
   ```

## 🧱 Структура
- seeds/sales_data.csv — початкові дані (конвертовані з Excel)
- models/staging — очищення та підготовка
- models/marts — бізнес-логіка та аналітика
- macros — утиліти для часових поясів
- analyses — SQL-звіти
- notebooks — готовий notebook із комірками для запуску dbt у Databricks
- scripts — допоміжні скрипти для конвертації Excel у CSV
