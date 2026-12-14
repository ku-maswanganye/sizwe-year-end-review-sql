## 🏗️ Data Modelling: Identifying Fact and Dimension Tables

An important part of this project involved analysing the source tables to determine which tables should function as fact tables and which should function as dimension tables.

The objective was to develop a star schema that supports efficient data analysis, meaningful relationships, and reliable reporting in Power BI.

### 1. Identifying Fact Tables

Fact tables contain measurable business events and transactions. They generally include numerical values that can be aggregated, such as sales revenue, quantities, invoice amounts, and payments received.

The following considerations were used to identify fact tables:

- **Business events:** Does the table record a business transaction or activity?
- **Granularity:** What does one row represent?
- **Measures:** Does the table contain numerical values that can be analysed?
- **Foreign keys:** Does the table contain identifiers linking transactions to descriptive business information?
- **Analytical purpose:** Can the table support calculations and performance analysis?

### 2. Identifying Dimension Tables

Dimension tables provide descriptive information that gives context to the transactions recorded in fact tables.

The following considerations were used:

- **Descriptive attributes:** Does the table contain information describing customers, products, sales representatives, or dates?
- **Unique identifiers:** Does it contain a unique key for each entity?
- **Filtering and grouping:** Can its attributes be used to filter, categorise, or group business transactions?
- **Relationship structure:** Can it connect to a fact table through a primary key and foreign key?

### 3. Application to the Coffee Manufacturing Dataset

The original dataset contained the following source tables:

| Source Table | Classification | Purpose |
|---|---|---|
| `sizwe_sales_orders` | Transaction source | Contains sales order information |
| `sizwe_sales_lines` | Transaction source | Contains individual sales order line details |
| `sizwe_customers` | Dimension | Stores customer information |
| `sizwe_products` | Dimension | Stores product information |
| `sizwe_reps` | Dimension | Stores sales representative information |
| `sizwe_reps_visits` | Fact | Records sales representative customer visits |
| `sizwe_ar_ledger` | Fact | Records accounts receivable transactions |
| `sizwe_trade_promotions` | Analytical source | Stores trade promotion information |

### 4. Creating the Fact and Dimension Tables

The original `sizwe_sales_orders` and `sizwe_sales_lines` tables were merged to create a consolidated sales fact table (`fact_sales`).

This approach allowed sales analysis at individual sales order line level while incorporating relevant order information, such as order dates and delivery dates.

The resulting model includes the following tables:

**Fact tables**
- `fact_sales`
- `fact_ar_ledger`
- `fact_reps_visits`

**Dimension tables**
- `dim_customers`
- `dim_products`
- `dim_reps`
- `dim_date`

The trade promotions table was retained to support additional promotional analysis.

### 5. Establishing Relationships

Relationships were established between fact and dimension tables using their corresponding keys.

The model primarily uses one-to-many relationships, with dimension tables on the one side and fact tables on the many side.

A dedicated date dimension was also created to support time-based analysis and financial year reporting.

The company's financial year runs from 1 July to 30 June.

### 6. Benefits of the Star Schema

The star schema provides several benefits:

- Simplifies the data model and makes relationships easier to understand.
- Supports filtering and grouping across different business dimensions.
- Improves the organisation of DAX calculations.
- Enables analysis across sales, customers, products, representatives, and financial periods.
- Provides a foundation for scalable business intelligence reporting.

The resulting data model supports the development of an integrated Power BI dashboard for analysing the company's financial and operational performance.

### 📸 Data Model – Star Schema

The following diagram illustrates the Power BI data
model, showing the relationships between the fact
and dimension tables.

!{[Alt test describing the image](images/ss-data-model.png)
