# ICT5012 MSc Dissertation

## Success through Insights: Data-Driven Strategies for Short-Term Rentals in Malta

This repository contains the datasets, Jupyter Notebooks, spatial data, data-quality processes, feature-selection outputs, and spatial regression model results developed as part of my MSc Data Science dissertation.

The research analyses short-term rental pricing across Malta and Gozo using Airbnb listing data together with spatial and contextual information. The analytical workflow includes data collection and preprocessing, data-quality validation, spatial feature engineering, feature selection, Principal Component Analysis (PCA), and spatial regression modelling using Global Regression, Geographically Weighted Regression (GWR), and Multiscale Geographically Weighted Regression (MGWR). Lagged model specifications, GWRL and MGWRL, are also evaluated using a neighbourhood-based price variable.

## Repository Structure

### `GWR_MGWR_models/`

Contains the outputs from the different spatial regression models for each of the six statistical districts:

- Gozo and Comino
- Northern
- Northern Harbour
- South Eastern
- Southern Harbour
- Western

Each district contains the relevant GWR, GWRL, MGWR and MGWRL outputs.

The model files include results for specifications both with and without the neighbourhood-based lagged price variable:

- `GWR_results.csv`
- `GWR_summary.txt`
- `GWRL_results.csv`
- `GWRL_summary.txt`
- MGWR equivalent result and summary files

The CSV files contain listing-level model outputs, while the summary files (.txt) contain the corresponding model statistics and diagnostic information.

### `MGWRL equations/`

Contains the datasets and Jupyter Notebooks used to demonstrate listing-level price estimation from the MGWRL models.

Separate folders are provided for each of the six statistical districts.

Each district includes:

- the district modelling dataset;
- the corresponding model output/coefficient data; and
- a Jupyter Notebook that selects a listing and applies its explanatory-variable values and local MGWRL coefficients to calculate a predicted nightly price.

This demonstrates how the fitted MGWRL model can be applied to individual Airbnb listings, with each Jupyter notebook containing one or two worked examples using randomly selected listings.

### `PCA/`

Contains Jupyter Notebooks and datasets used during the Principal Component Analysis assessment.

The notebooks include:

- `PCA_SubsetMalta.ipynb` – PCA assessment using a subset of the Malta data;
- `PCA_Crete.ipynb` – an additional PCA assessment using a separate dataset.This was mainly used as a test only. 

The analysis includes PCA suitability and diagnostic procedures such as the Kaiser-Meyer-Olkin (KMO) measure and Bartlett's test of sphericity, together with examination of eigenvalues, explained variance, and component structure.

These analyses were used to assess whether PCA provided an appropriate approach for further dimensionality reduction.

### `POI_Data_Collection_and_Preprocessing/`

Contains the Jupyter Notebooks used for Point of Interest (POI) data collection, preprocessing, and data-quality assessment.

Key files include:

- `DataExtractionPOI.ipynb` – collection and processing of POI information using the Google Places API;
- `Data Quality POI.ipynb` – data-quality checks and preprocessing applied to the collected POI data;
- `cleaned_data/` – cleaned outputs produced from the preprocessing workflow.

The collected POIs support the spatial feature-engineering stage of the dissertation.

### `Spatial_Data_and_POIs/`

Contains the spatial and supporting datasets used to enrich the Airbnb listing data.

These include:

- Malta administrative boundary data in CSV, GFS, and GML formats;
- bus-stop locations;
- beach and swimming locations;
- hospital locations;
- restaurant locations;
- tourist-attraction locations; and
- `neighbour_price.csv`, containing derived neighbourhood-based pricing information, linked to the Airbnb listing datasets using id_mgwr. 

These datasets were used to derive spatial explanatory variables such as proximity to amenities, counts of nearby POIs, administrative location, and neighbourhood pricing characteristics.

### `correlations/`

Contains the Jupyter Notebook used to examine correlations between the candidate explanatory variables and the target variable - using a visual method heat maps. 

`Correlation Heatmap.ipynb` performs correlation analysis between the selected explanatory variables and the target variable.
The folder also contains the resulting correlation heatmaps for:

- Gozo and Comino;
- Northern;
- Northern Harbour;
- South Eastern;
- Southern Harbour; and
- Western.

The correlation analysis was used to identify strongly related variables and support the reduction of redundant explanatory features before spatial modelling.

### `regional_datasets/`

Contains the main data-preparation and district-level modelling datasets.

The folder includes:

#### `Raw_Data_Inside_Airbnb/`

Contains the original Airbnb datasets downloaded from Inside Airbnb and used as the starting point for the data-processing workflow.

#### `aggregation_SQL/`

Contains the SQL-based aggregation and feature-engineering processes used to consolidate the Airbnb observations and integrate spatial and non-spatial information.

The aggregation process produces the listing-level information subsequently used for modelling.

#### `dataquality/`

Contains Jupyter notebooks documenting some of the exploratory data-quality checks performed during the preparation of the Airbnb datasets. Additional checks were conducted using SQL queries. 

#### District datasets

The final modelling datasets are provided individually for each statistical district:

- `data_gozo.csv`
- `data_northern.csv`
- `data_northern_harbour.csv`
- `data_southern_east.csv`
- `data_southern_harbour.csv`
- `data_western.csv`

These datasets contain the processed listing-level variables used as inputs to the final regression models.
