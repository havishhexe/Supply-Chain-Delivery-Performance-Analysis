-- First run: python create_sqlite_database.py
-- Then run one query block at a time against the supply_chain.db database.

-- ZQ 1: Business question: Which shipping mode has the highest late-delivery rate?
SELECT
    "Shipping Mode",
    COUNT(*) AS order_count,
    ROUND(AVG(Late_delivery_risk) * 100, 1) AS late_percent
FROM orders
GROUP BY "Shipping Mode"
ORDER BY late_percent DESC;
-- Answer: First Class has the highest late-delivery rate at 95.3%.

-- ZQ 2: Business question: Which regions have the highest late-delivery rate?
SELECT
    "Order Region",
    COUNT(*) AS order_count,
    ROUND(AVG(Late_delivery_risk) * 100, 1) AS late_percent
FROM orders
GROUP BY "Order Region"
ORDER BY late_percent DESC;
-- Answer: Central Africa has the highest late-delivery rate at 57.6%.

-- ZQ 3: Business question: Is the late-delivery rate changing from month to month?
SELECT
    strftime('%Y-%m', "order date (DateOrders)") AS order_month,
    COUNT(*) AS order_count,
    ROUND(AVG(Late_delivery_risk) * 100, 1) AS late_percent
FROM orders
GROUP BY order_month
ORDER BY order_month;
-- Answer: The late-delivery rate stays around 52%-57% each month.

-- ZQ 4: Business question: How do actual and scheduled shipping days compare by mode?
SELECT
    "Shipping Mode",
    ROUND(AVG("Days for shipping (real)"), 1) AS average_actual_days,
    ROUND(AVG("Days for shipment (scheduled)"), 1) AS average_scheduled_days,
    ROUND(AVG(Late_delivery_risk) * 100, 1) AS late_percent
FROM orders
GROUP BY "Shipping Mode"
ORDER BY late_percent DESC;
-- Answer: Actual shipping is close to scheduled time for Standard Class, but slower than
-- scheduled for First Class and Second Class.
