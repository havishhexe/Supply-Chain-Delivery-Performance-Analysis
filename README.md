# Supply Chain Data Analysis

This project analyzes supply chain order data to understand late deliveries.
<img width="1073" height="598" alt="image" src="https://github.com/user-attachments/assets/5aeed4a3-f55a-4a8c-a3a4-61b97c58cf31" />


## Tools

- Python
- Pandas
- SQLite
- SQL
- Jupyter Notebook

## Project Files

- `zq data cleaning.ipynb` - Data cleaning and exploration
- `create_sqlite_database.py` - Creates the SQLite orders table
- `cleaned_supply_chain.csv` - Cleaned source data
- `supply_chain.db` - SQLite database
- `shipping_mode_late_rate.sql` - Business questions and SQL answers
- `DataCoSupplyChainDataset.csv` - Original supply chain dataset
- `DescriptionDataCoSupplyChain.csv` - Dataset field descriptions
- `tokenized_access_logs.csv` - Tokenized access log data
- `zq.pbix` - Power BI project report

## Key Analysis

- Compared late-delivery rates across shipping modes
- Identified regions with the highest late-delivery rates
- Reviewed monthly late-delivery trends
- Compared actual and scheduled shipping days

## Key Result

First Class has the highest late-delivery rate at 95.3%. Actual shipping time is close to scheduled time for Standard Class but slower than scheduled for First Class and Second Class.

## How to Run

1. Install Python and Pandas.
2. Run `python create_sqlite_database.py`.
3. Open `shipping_mode_late_rate.sql` and run each query against `supply_chain.db`.
