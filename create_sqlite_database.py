import pandas as pd
import sqlite3

# Read the cleaned item-level data
items = pd.read_csv("cleaned_supply_chain.csv")

# Keep one row per order
orders = items.drop_duplicates(subset="Order Id")

# Keep the columns used by the SQL queries
orders = orders[
    [
        "Order Id",
        "Shipping Mode",
        "Late_delivery_risk",
        "Order Region",
        "order date (DateOrders)",
        "Days for shipping (real)",
        "Days for shipment (scheduled)",
    ]
]

# Save the orders table in a SQLite database
connection = sqlite3.connect("supply_chain.db")
orders.to_sql("orders", connection, if_exists="replace", index=False)
connection.close()

print("Created supply_chain.db")
print("Number of orders:", len(orders))
