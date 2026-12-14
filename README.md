# 🌱 Sizwe Coffee Power BI Report
## 📖 Project Overview
Sizwe Coffee roasts and distributes coffee to wholesale customers and to subscription accounts across South Africa. The monthly executive pack is currently built by hand in Excel. It usually takes two days and nobody fully trusts it.

As a junior data analyst, I have been tasked by Nomsa Dlamini, the Financial Director and Bongani Twala, the National Sales Manager to create and design a Power BI dashboard to replace the old system of building monthly executive reports in Excel. 

The dashboard should be interactive to allow Sizwe Coffee to analyse its financial and operational performance.

The dashboard should also transform raw business data into meaningful insights, enabling management to monitor sales performance, evaluate sales representative effectiveness, assess customer activity, and analyse accounts receivable.

The primary objective is to provide a consolidated view of business performance and support data-driven decision-making.

## 🎯 Business Problem

The company requires better visibility into its financial and operational performance to identify areas of concern, monitor business targets, and improve decision-making.

In particular, management needs to understand:

- Whether sales performance is meeting business targets.
- Which customers and products contribute most to revenue.
- How effectively sales representatives manage customer relationships and generate revenue.
- Whether the company is collecting outstanding receivables efficiently.
- What factors may be contributing to changes in profitability and liquidity.

## 🎯 Project Objectives

The dashboard was developed to:

- Monitor sales performance across financial years.
- Compare actual sales against annual sales targets.
- Identify high-performing products, customers, and sales representatives.
- Analyse customer visits and sales representative activity.
- Monitor outstanding and overdue accounts receivable.
- Evaluate financial performance through relevant financial indicators.
- Present actionable insights to support management decisions.

## 🛠️ Tools and Technologies

| Tool | Purpose |
|---|---|
| Power BI Desktop | Dashboard development and data visualisation |
| Power Query | Data cleaning and transformation |
| DAX | Calculated measures and financial performance indicators |
| Data Modelling | Development of a relational star schema |
| Microsoft Excel | Supporting data inspection and validation |

## 📂 Dataset

The dataset consists of eight original source tables containing information relating to sales transactions, customers, products, sales representatives, customer visits, accounts receivable, and trade promotions.

### Source Tables

| Dataset | Description |
|---|---|
| `sizwe_sales_orders` | Contains sales order information, including order dates and delivery dates. |
| `sizwe_sales_lines` | Contains individual sales order line details, including products, quantities, and sales values. |
| `sizwe_customers` | Contains customer information and associated sales representative details. |
| `sizwe_products` | Contains product information and attributes used for product-level analysis. |
| `sizwe_reps` | Contains sales representative information. |
| `sizwe_reps_visits` | Records customer visits conducted by sales representatives and the outcomes of those visits. |
| `sizwe_ar_ledger` | Contains accounts receivable information used to analyse outstanding balances, settlements, and overdue accounts. |
| `sizwe_trade_promotions` | Contains trade promotion information used to support promotional analysis. |

### Data Preparation

The source data was prepared and transformed using Power Query in Power BI.

Key preparation activities included:

- Reviewing the structure and contents of the source tables.
- Checking data quality and identifying missing or invalid values.
- Verifying data types for identifiers, dates, numerical values, and monetary fields.
- Transforming and combining relevant source tables.
- Preparing fact and dimension tables for the data model.
- Establishing relationships between the tables.

### Dataset Scope

The dataset supports the analysis of several business areas:

- Sales revenue and sales performance.
- Customer and product performance.
- Sales representative activity and performance.
- Accounts receivable and collection efficiency.
- Trade promotions.

The prepared dataset provides the foundation for the Power BI data model and the development of financial and operational performance indicators.

## 📊 Dashboard Pages

The Power BI dashboard consists of five analytical pages, each designed to provide insights into a different aspect of the company's financial and operational performance.

### 1. Executive Overview
Provides management with a consolidated overview of business performance through key performance indicators (KPIs) and supporting visualisations.

![Executive Overview Dashboard](images/ss-executive-overview.png)

The page highlights key financial and operational metrics to help management assess the overall performance of the business.

### 2. Sales Performance Analysis
Examines sales performance across financial years, products, customers, and sales channels.

![Sales Performance Analysis Dashboard](images/ss-sales-performance-analysis.png)

The analysis focuses on:
- Sales revenue trends.
- Actual sales compared with annual targets.
- Financial year-on-year sales growth.
- Product and sales channel performance.

### 3. Customer Analysis
Evaluates customer performance and purchasing contributions to identify valuable customer relationships and potential growth opportunities.

![Customer Analysis Dashboard](images/ss-customer-analysis.png)

The analysis focuses on:
- Customer sales contributions.
- Top-performing customers.
- Customer segmentation.
- Revenue distribution across customer segments.
- Identifying customers who contribute significantly to overall sales.

### 4. Sales Representative Analysis
Evaluates sales representative performance by comparing actual sales against individual targets and analysing customer visit activity.

![Sales Representative Analysis Dashboard](images/ss-sales-rep-analysis.png)

The analysis focuses on:
- Sales performance against individual targets.
- Sales representative contributions.
- Customer visits and engagement.
- Differences in sales representative performance.

### 5. Accounts Receivable Analysis
Provides insight into outstanding receivables, overdue balances, and collection performance to support working capital management.

![Accounts Receivable Analysis Dashboard](images/ss-accounts-receivable-analysis.png)

The analysis focuses on:
- Outstanding receivables.
- Overdue receivables.
- Overdue receivables as a percentage of outstanding balances.
- Weighted average days to settle accounts.
- Customer payment and collection performance.

## 💡 Key Business Insights

The dashboard incorporates financial and operational indicators to help identify performance trends and potential areas requiring management attention.

Examples of indicators analysed include:

- Total sales revenue.
- Annual sales target achievement.
- Year-on-year sales growth.
- Gross profit margin.
- Average sales per representative.
- Customer visits.
- Outstanding receivables.
- Overdue receivables percentage.
- Weighted average days to settle accounts.

The analysis aims to move beyond reporting figures by highlighting potential business risks, performance gaps, and opportunities for improvement.

## 🧮 DAX Measures

DAX was used to develop calculated measures for financial and operational analysis.

Examples include:

- Total Sales
- Sales Previous Financial Year
- Sales Growth %
- Annual Sales Target
- Sales Target Achievement %
- Gross Profit Margin
- Total Customer Visits
- Average Sales per Rep
- Outstanding Receivables
- Overdue Receivables
- Overdue Receivables %

## 📌 Recommendations

The dashboard provides a foundation for management to:

- Investigate sales performance against annual targets.
- Identify opportunities to improve product and customer profitability.
- Evaluate sales representative performance and customer engagement.
- Strengthen credit control and follow up overdue customer accounts.
- Monitor gross profit margins and working capital indicators.
- Use financial and operational insights to guide strategic decisions.

## 📁 Project Files

| File | Description |
|---|---|
| `DAX_measures` | DAX measures |
| `images/` | Dashboard screenshots and visualisations |
| `powerbi` | Power BI dashboard file |
| `README.md` | Project documentation |

## 🚀 How to Use the Dashboard

1. Download the `.pbix` file from this repository.
2. Open the file using Power BI Desktop.
3. Navigate between dashboard pages using the report page tabs.
4. Interact with slicers and filters to explore the data.
5. Select visual elements to investigate specific business performance indicators.

## 📚 Project Purpose

This project demonstrates the practical application of data analytics, financial analysis, data modelling, and business intelligence using Microsoft Power BI.

It highlights how business data can be transformed into meaningful information to support financial performance monitoring and management decision-making.

---

## 🔗 References
- GitHub Docs: [Basic writing and formatting syntax](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax)
- Mantiya, C. (2026) *Nova Retail Group - Sales Analytics* [Computer program] Commit 86be6ff. Available at: github.com (Accessed: 23 November 2026)
- Microsoft Learn: [Understand star schema and the importance for Power BI](https://learn.microsoft.com/en-us/power-bi/guidance/star-schema)
- Sonjca, A. (2026) *Data Analytics Portfolio* [Computer program] Commit c161940. Available at: github.com (Accessed: 23 November 2026)

## 👤 Author
Kutlwano Maswangnaye

*This project forms part of my ongoing development in finance, accounting, data analysis, and technology.*
