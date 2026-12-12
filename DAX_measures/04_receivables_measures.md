## 💵 Receivables measures

**Total invoiced**:
```dax
Total Invoiced = 
SUM(fact_ar_ledger[invoice_amount])
```
**Total invoices**:
```dax
Total Invoices = 
DISTINCTCOUNT(fact_ar_ledger[invoice_no])
```
**Total Amount Settled**:
```dax
Total Amount Settled = 
SUM(fact_ar_ledger[amount_settled])
```
**Outstanding Receivables**:
```dax
Outstanding Receivables = 
[Total Invoiced] - [Total Amount Settled]
```
**Outstanding Invoices**:
```dax
Outstanding Invoices = 
CALCULATE(
    DISTINCTCOUNT(fact_ar_ledger[invoice_no]),
    FILTER(
        fact_ar_ledger,
        fact_ar_ledger[invoice_amount] >
        fact_ar_ledger[amount_settled]
    )
)
```
**Average Days to Settle**:
```dax
Average Days to Settle = 
AVERAGEX(
    FILTER(
        fact_ar_ledger,
        NOT(ISBLANK(fact_ar_ledger[settlement_date]))
    ),
    DATEDIFF(
        fact_ar_ledger[invoice_date],
        fact_ar_ledger[settlement_date],
        DAY
    )
)
```
**Weighted Days to Settle**:
```dax
Weighted Days to Settle = 
VAR SettledInvoices =
    FILTER(
        fact_ar_ledger,
        NOT(ISBLANK(fact_ar_ledger[invoice_date])) &&
        NOT(ISBLANK(fact_ar_ledger[settlement_date])) &&
        fact_ar_ledger[invoice_amount] > 0
    )
VAR WeightedSettlementDays =
    SUMX(
        SettledInvoices,
        fact_ar_ledger[invoice_amount] *
        DATEDIFF(
            fact_ar_ledger[invoice_date],
            fact_ar_ledger[settlement_date],
            DAY
        )
    )
VAR TotalSettledInvoiceValue =
    SUMX(
        SettledInvoices,
        fact_ar_ledger[invoice_amount]
    )
RETURN
    DIVIDE(
        WeightedSettlementDays,
        TotalSettledInvoiceValue,
        0
    )
```
