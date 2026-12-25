# Data Source Documentation

## 1. Dataset Overview
The project uses the Mancino Market dataset, a synthetic retail dataset representing supermarket operations. It contains data related to customers, products, stores, transactions, inventory, and promotions.

The dataset provides an opportunity to explore retail business processes and develop an end-to-end data analytics and engineering workflow.
## 2. Source and Version
- **Dataset:** Mancino Market
- **Version:** v1.6
- **Version directory:** `v1_2025-11-01`
- **Original repository:** https://github.com/jrmst102/mancino
- **Dataset folder:** `data/v1_2025-11-01`
## 3. Dataset Characteristics

The dataset is provided in CSV format and consists of multiple related tables representing different aspects of supermarket operations.

These tables can be connected through common identifiers and relationships, allowing us to perform relational data analysis using SQL Server.
## 4. License and Attribution

The Mancino Market dataset is distributed under the Creative Commons Attribution 4.0 International (CC BY 4.0) license.

- **Original creator:** JRMST102

- **Source:** https://github.com/jrmst102/mancino

- **License:** https://creativecommons.org/licenses/by/4.0/

The dataset is used in accordance with its license, with attribution to the original creator.
## 5. Source File Selection
The project uses selected CSV files from the Mancino Market v1.6 dataset.

The creator-provided cleaned version of the promotion classification dataset, `promo_class_dataset_clean.csv`, was selected for the active project pipeline.

The original `promo_class_dataset.csv` is excluded from the active pipeline to avoid using two variants of the same dataset.
## 6. Excluded Files and Rationale
The following files were excluded from the active project source:

| File | Reason |
|---|---|
| weekend_visit_dataset.csv | Identified by the dataset creator as not belonging to the latest version. |
| mancino_daily_sales.csv | Identified by the dataset creator as not belonging to the latest version. |
| promo_class_dataset.csv | The creator-provided cleaned variant was selected instead. |

The complete downloaded dataset archive is preserved separately and has not been modified.