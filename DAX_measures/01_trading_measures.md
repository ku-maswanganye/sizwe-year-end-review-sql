## 💵 Trading measures

**Total Sales**:
```dax
Total Sales = 
SUM(fact_sales[line_revenue])
```
**Total Units Sold**:
```dax
Total Units Sold = 
SUM(fact_sales[units])
```
***COGS**:
```dax
COGS = 
SUM(fact_sales[cogs])
```
**Gross profit**:
```dax
Gross Profit = 
[Total Sales] - [COGS]
```
**Gross Profit Margin %**:
```dax
Gross Profit Margin % = 
DIVIDE(
    [Gross Profit],
    [Total Sales],
    0
)
```
**Total Orders**:
```dax
Total Orders = 
DISTINCTCOUNT(fact_sales[order_id])
```
**Average Order Value**:
```dax
Average Order Value = 
DIVIDE(
    [Total Sales],
    [Total Orders],
    0
)
```
**Active Customer**:
```dax
Active Customers = 
DISTINCTCOUNT(fact_sales[customer_id])
```
