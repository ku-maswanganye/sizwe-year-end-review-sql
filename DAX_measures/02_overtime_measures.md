## 💵 Overtime measure

**Total Sales FY2024**:
```dax
Total Sales FY2024 = 
CALCULATE(
    [Total Sales],
    REMOVEFILTERS(dim_date),
    dim_date[Financial_Year] = "FY2024"
)
```
**Total Sales FY2025**:
```dax
Total Sales FY2025 = 
CALCULATE(
    [Total Sales],
    REMOVEFILTERS(dim_date),
    dim_date[Financial_Year] = "FY2025"
)
```
**Sales Growth**:
```dax
Sales Growth = 
[Total Sales FY2025] - [Total Sales FY2024]
```

**Sales Growth %**:
```dax
Sales Growth % = 
DIVIDE(
    [Sales Growth],
    [Total Sales FY2024],
    0
)
```
**Gross Profit Margin % Current Year**:
```dax
Gross Profit Margin % Current Year =
DIVIDE(
    CALCULATE(
        [Gross Profit],
        REMOVEFILTERS(dim_date),
        dim_date[Financial_Year] = "FY2025"
    ),
    CALCULATE(
        [Total Sales],
        REMOVEFILTERS(dim_date),
        dim_date[Financial_Year] = "FY2025"
    ),
    0
)
```
**Gross Profit Margin % Prior Year**:
```dax
Gross Profit Margin % Prior Year = 
DIVIDE(
    CALCULATE(
        [Gross Profit],
        REMOVEFILTERS(dim_date),
        dim_date[Financial_Year] = "FY2024"
    ),
    CALCULATE(
        [Total Sales],
        REMOVEFILTERS(dim_date),
        dim_date[Financial_Year] = "FY2024"
    ),
    0
)
```
**Gross Profit Margin % Change**:
```dax
Gross Profit Margin Change = 
[Gross Profit Margin % Current Year] -
[Gross Profit Margin % Prior Year]
```
