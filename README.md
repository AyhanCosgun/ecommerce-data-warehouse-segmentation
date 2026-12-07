# E-commerce Data Warehouse and RFM Segmentation

An end-to-end learning project covering PostgreSQL warehouse setup, SQL-based cleaning and consolidation, exploratory analysis, and customer segmentation with recency, frequency, and monetary (RFM) features.

## Repository layout

- `01_warehouse_setup/`: Docker Compose configuration and SQL/shell scripts for database tables.
- `02_etl_cleaning/`: customer table creation, duplicate removal, and data fusion queries.
- `03_eda_and_rfm_segmentation/`: sales charts, basket analysis, RFM metrics, elbow analysis, and K-means segmentation.
- `images/`: selected output charts from the original analyses.

## Setup

Install Python dependencies with `python -m pip install -r requirements.txt`. The EDA scripts connect to PostgreSQL; configure the connection settings in each script for your local database. Start the database from `01_warehouse_setup/` with `docker compose up -d`. Run a script from its module directory, for example `python pie.py`.

## Selected results

Monthly sales:

![Monthly sales](images/monthly_sales.png)

Daily average spend:

![Daily average spend](images/daily_average_spend.png)

Average basket price:

![Average basket price](images/average_basket_price.png)

Frequency and monetary features:

![Frequency and monetary analysis](images/frequency_monetary.png)

Elbow method for selecting cluster count:

![Elbow curve](images/elbow.png)

Clusters with centroids:

![RFM clusters with centroids](images/clusters_with_centroids.png)

RFM segment distribution:

![RFM segment bubble plot](images/bubble_plot_of_rfm_segments.png)

Sales category distribution:

![Sales category pie chart](images/pie_chart.png)
