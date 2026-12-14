# 🌱 Sizwe Coffee Year-End Review
## 📖 Project Overview
Sizwe Coffee (Pty) Ltd is a fictional coffee roastery and wholesale supplier based in Isando, Johannesbury, with second distribution centre in Epping, Cape Town. It roasts green beans and sells to about 1,400 business customers; grocery chains, restaurant groups, independpent cafes, hotels and offices. However, it does not own retail stores of its own.

This project involves developing an interactive Power BI dashboard for a coffee manufacturing company to analyse its financial and operational performance.

The dashboard transforms raw business data into meaningful insights, enabling management to monitor sales performance, evaluate sales representative effectiveness, assess customer activity, and analyse accounts receivable.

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

## 🗂️ Data Model

The project uses a relational data model designed to support efficient reporting and analysis.

The data model incorporates sales, customer, product, sales representative, customer visit, accounts receivable, and trade promotion information.

Key modelling activities included:

- Data cleaning and transformation using Power Query.
- Establishing appropriate relationships between tables.
- Creating fact and dimension tables.
- Implementing active and inactive relationships where required.
- Developing a dedicated measures table for DAX calculations.
- Creating a financial date table based on a July–June financial year.

The company's financial year runs from **1 July to 30 June**.

## 📈 Dashboard Pages

### 1. Executive Overview
Provides management with a high-level overview of business performance through key performance indicators and supporting visualisations.

### 2. Sales Performance Analysis
Examines sales trends and performance across financial years, products, customers, and sales channels.

### 3. Sales Representative Analysis
Evaluates sales representative performance by comparing sales generated against individual targets and analysing customer visit activity.

### 4. Accounts Receivable Analysis
Provides insight into outstanding receivables, overdue balances, and collection performance to support working capital management.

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

**Tools:** Power BI | Power Query | DAX | Data Modelling

## References


## 👤 Author
Kutlwano Maswangnaye

This project forms part of my ongoing development in finance, accounting, data analysis, and technology.
