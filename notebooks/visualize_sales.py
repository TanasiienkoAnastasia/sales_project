# Databricks notebook source
import pandas as pd

# Шлях до CSV у твоїй репо
file_path = "/Workspace/Users/nastyalivesindream@gmail.com/gyb_sales_project_full/seeds/sales_data.csv"

# Читаємо дані у DataFrame
df = pd.read_csv(file_path)

# Перевіряємо структуру
display(df.head())
print(df.info())



# COMMAND ----------

df.printSchema()
display(df.describe())


# COMMAND ----------

spark_df = spark.createDataFrame(df)
spark_df.createOrReplaceTempView("sales_data")


# COMMAND ----------

display(spark.sql("SELECT country, COUNT(*) as count FROM sales_data GROUP BY country"))


# COMMAND ----------

display(spark.sql("""
SELECT product_name,
       COUNT(*) AS sales_count
FROM sales_data
GROUP BY product_name
ORDER BY sales_count DESC
LIMIT 10
"""))
