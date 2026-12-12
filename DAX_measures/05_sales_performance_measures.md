## 📈 Sales Performance Measures 
**Total Monthly Sales Target**:
```dax
Total Monthly Sales Target = 
SUM(dim_reps[target_monthly])
```
**Annual Target**:
```dax
Annual Sales Target = 
[Total Monthly Sales Target] * 12
```
**Total Sales Representatives**:
```dax
Total Sales Representatives = 
DISTINCTCOUNT(dim_reps[rep_id])
```
**Sales Reps with Sales**:
```dax
Sales Reps with Sales = 
DISTINCTCOUNT(fact_sales[rep_id])
``` 
**Average Orders per Sales Rep**:
```dax
Average Orders per Sales Rep = 
DIVIDE(
    [Total Orders],
    [Sales Reps with Sales],
    0
)
```
**Average Sales per Rep**:
```dax
Average Sales per Rep = 
DIVIDE(
    [Total Sales],
    [Sales Reps with Sales],
    0
)
```
**Sales Target Achievement %**:
```dax
Sales Target Achievement % = 
DIVIDE(
    [Total Sales FY2025],
    [Annual Sales Target],
    0
)
```

