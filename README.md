# 酒店预订信息管理与数据质量分析项目  
# Hotel Booking Information Management and Data Quality Dashboard

## 1. 项目背景 Project Background

Hotel booking data contains rich business information, such as booking volume, cancellation behavior, customer type, distribution channel, pricing and reservation status. For service-oriented businesses, these data can support daily operation monitoring, customer management, revenue analysis and data quality control.

This project uses a public hotel booking dataset to simulate a real business data management scenario. The project builds a complete workflow from raw data import, database management, SQL-based data quality checks, business analysis, processed data export and Power BI dashboard visualization.

酒店预订数据包含丰富的业务信息，例如订单量、取消行为、客户类型、预订渠道、价格和订单状态。对于服务型企业而言，这类数据可以用于日常运营监控、客户管理、收入分析和数据质量管理。

本项目基于公开酒店预订数据，模拟真实业务中的数据管理与分析流程，完成从原始数据导入、数据库管理、SQL 数据质量检查、业务分析、结果导出到 Power BI 看板展示的完整过程。
---

## 2. 项目目标 Project Objectives

The main objectives of this project are:

1. Build a structured data processing workflow using Python and SQLite.
2. Use SQL to conduct data quality checks and business analysis.
3. Identify key booking patterns, cancellation risks and revenue impact.
4. Create dashboard-ready datasets for Power BI visualization.
5. Provide business insights and information management recommendations based on the analysis results.

本项目的主要目标包括：

1. 使用 Python 和 SQLite 构建结构化数据处理流程。
2. 使用 SQL 完成数据质量检查和业务分析。
3. 识别关键预订模式、取消风险和收入影响。
4. 生成适合 Power BI 可视化展示的数据表。
5. 基于分析结果提出业务洞察和信息管理建议。
---

## 3. 使用工具

| 工具 | 用途 |
|---|---|
| Python | 数据导入、SQL 自动执行、结果导出 |
| pandas | CSV 数据读取与结果表导出 |
| SQLite | 本地数据库管理与 SQL 分析 |
| SQL | 数据质量检查、业务指标分析 |
| Markdown | 项目文档、数据字典与报告撰写 |
| Power BI | 后续管理看板展示 |

---

## 4. 项目结构

```text
hotel-information-management-project/
│
├── data/
│   ├── raw/
│   │   └── hotel_bookings.csv
│   │
│   └── processed/
│       ├── hotel_booking.db
│       ├── overall_kpi_summary.csv
│       ├── data_quality_summary.csv
│       ├── hotel_type_performance.csv
│       ├── channel_performance.csv
│       ├── market_segment_performance.csv
│       ├── customer_type_performance.csv
│       ├── monthly_booking_trend.csv
│       ├── deposit_type_cancellation.csv
│       ├── lead_time_cancellation_risk.csv
│       └── powerbi_dashboard_data.xlsx
│
├── sql/
│   ├── 01_create_analysis_view.sql
│   ├── 02_data_quality_summary.sql
│   ├── 03_business_analysis.sql
│   └── 04_lead_time_risk_analysis.sql
│
├── python/
│   ├── 01_import_data.py
│   ├── 02_run_sql.py
│   ├── 03_export_data_quality_summary.py
│   ├── 04_export_business_analysis.py
│   ├── 05_create_powerbi_excel.py
│   └── 06_export_lead_time_analysis.py
│
├── docs/
│   └── data_dictionary.md
│
├── images/
│   ├── page1_management_overview.png
│   ├── page2_data_quality_monitoring.png
│   ├── page3_channel_customer_analysis.png
│   └── page4_booking_trend_analysis.png
│
├── dashboard/
├── .gitignore
└── README.md
```
---

## 5. 数据处理流程

本项目按照“原始数据导入 → 数据库管理 → SQL 分析 → 结果导出 → 看板准备”的流程完成数据处理。

### 5.1 处理步骤

1. 使用 Python 读取原始酒店预订数据 `hotel_bookings.csv`。
2. 将 CSV 数据导入 SQLite 数据库，生成原始数据表 `hotel_bookings_raw`。
3. 使用 SQL 创建分析视图 `vw_hotel_bookings_enriched`。
4. 使用 SQL 检查数据质量问题，并导出 `data_quality_summary.csv`。
5. 使用 SQL 生成业务分析结果，并导出多个 dashboard-ready CSV 文件。
6. 后续将处理后的数据用于 Power BI 管理看板。

### 5.2 数据处理逻辑

```text
Raw CSV Data
      ↓
Python Import Script
      ↓
SQLite Database
      ↓
SQL Data Quality Checks
      ↓
SQL Business Analysis Views
      ↓
Processed CSV Outputs
      ↓
Power BI Dashboard
```
---

## 6. 数据质量检查

本项目从信息管理角度检查数据的完整性、准确性和一致性，重点识别可能影响业务分析结果的数据问题。

### 6.1 检查内容
缺失值检查：检查 company、agent、country、children 等字段是否存在缺失。
异常值检查：检查 adr 是否存在负数或极端高值。
逻辑异常检查：检查入住晚数是否为 0，客户人数是否为 0。
一致性检查：检查 is_canceled 与 reservation_status 是否一致。
分类字段检查：检查酒店类型、渠道、客户类型等字段是否需要标准化。

### 6.2 检查结果
数据质量问题	发现数量	说明
Missing company	112,593	多数订单不是企业客户，缺失不一定代表错误
Missing agent	16,340	可能为直接预订，缺失不一定代表错误
Invalid total nights	715	入住晚数为 0，需要重点检查
Missing country	488	客户国家字段缺失
Invalid guest count	180	成人、儿童和婴儿数量合计为 0，属于明显异常
Missing children	4	儿童字段缺失
Negative ADR	1	平均每日房价为负，属于明显异常
High ADR greater than 1000	1	极高房价，需要人工复核
Reservation status inconsistency	0	取消字段与订单状态字段一致

### 6.3 数据质量意义

通过以上检查，本项目能够帮助企业识别订单系统中的数据质量问题，并为后续数据治理、系统预警和自动化报表提供依据。

---

## 7. 业务分析内容

在完成数据质量检查后，本项目进一步从订单表现、渠道表现、客户类型和市场来源等角度进行业务分析。

### 7.1 分析模块
总体经营指标分析：分析总订单量、取消订单量、取消率、平均每日房价和预估收入。
酒店类型分析：比较 City Hotel 和 Resort Hotel 的订单表现。
渠道表现分析：分析不同预订渠道的订单量、取消率和平均房价。
市场来源分析：分析不同市场来源的收入贡献和取消率。
客户类型分析：分析不同客户类型的订单表现。
月度趋势分析：按年月统计订单趋势和取消率变化。
押金类型分析：分析不同押金类型与取消率之间的关系。

### 7.2 输出文件
输出文件	分析内容
overall_kpi_summary.csv	总订单量、取消订单量、取消率、平均每日房价、预估收入
hotel_type_performance.csv	不同酒店类型的订单量、取消率和收入表现
channel_performance.csv	不同预订渠道的订单量、取消率和平均房价
market_segment_performance.csv	不同市场来源的收入贡献和取消率
customer_type_performance.csv	不同客户类型的订单表现
monthly_booking_trend.csv	按年月统计订单趋势和取消率变化
deposit_type_cancellation.csv	不同押金类型下的取消率表现

---

## 8. 项目价值 Project Value

This project demonstrates how raw business data can be transformed into structured analytical outputs through Python, SQL and Power BI. Instead of only presenting descriptive charts, the project also focuses on data quality, cancellation risk, revenue impact and management recommendations.

The value of this project lies in three aspects:

1. Data management: building a clear workflow from raw data to processed analytical outputs.
2. Business analysis: identifying cancellation patterns, revenue risk and channel-level performance.
3. Decision support: using dashboards and summary tables to support monitoring and business decision-making.

本项目展示了如何使用 Python、SQL 和 Power BI 将原始业务数据转化为结构化分析结果。项目不仅停留在描述性图表展示层面，还进一步关注数据质量、取消风险、收入影响和管理建议。

项目价值主要体现在三个方面：

1. 数据管理：建立从原始数据到分析结果的清晰处理流程。
2. 业务分析：识别取消行为、收入风险和渠道表现。
3. 决策支持：通过看板和汇总表支持业务监控与管理决策。

---

## 9. 信息管理建议 Information Management Recommendations

Based on the data quality checks and business analysis, the following information management recommendations are proposed:

1. Establish regular data quality checks for key booking fields, such as customer count, stay duration, ADR and reservation status.
2. Create a standard data dictionary to improve consistency in field definitions and business interpretation.
3. Separate reasonable missing values from critical data quality issues. For example, missing company or agent information may be reasonable in some booking scenarios, while negative ADR or invalid guest count should be treated as high-priority issues.
4. Build regular cancellation risk monitoring by hotel type, distribution channel, customer type, market segment and lead time.
5. Use dashboard tools such as Power BI to support continuous monitoring of business performance and data quality.
6. Review abnormal patterns, such as extremely high cancellation rates under specific deposit types or undefined channels, to confirm whether they reflect real business behavior or data recording issues.

基于数据质量检查和业务分析结果，可以提出以下信息管理建议：

1. 对关键订单字段建立定期数据质量检查机制，例如客户数量、入住晚数、ADR 和订单状态。
2. 建立统一的数据字典，提高字段定义和业务解释的一致性。
3. 区分业务合理缺失和关键数据质量问题。例如，company 或 agent 缺失在部分预订场景下可能是合理的，但负数 ADR 或无效客户数量应被视为高优先级问题。
4. 按酒店类型、预订渠道、客户类型、市场来源和提前预订时间建立取消风险监控机制。
5. 使用 Power BI 等看板工具持续监控业务表现和数据质量。
6. 对异常模式进行复核，例如特定押金类型或 Undefined 渠道下的异常高取消率，以判断其是真实业务现象还是数据记录问题。

---

## 10. Dashboard Preview

### Page 1: Management Overview | 经营概览

![Management Overview](images/page1_management_overview.png)

This page summarizes the overall booking performance, including total bookings, canceled bookings, cancellation rate, average daily rate and estimated revenue. It also compares booking volume, cancellation rate and estimated revenue between City Hotel and Resort Hotel.

本页展示酒店预订业务的核心经营指标，包括总订单量、取消订单量、取消率、平均每日房价和预估收入。同时比较 City Hotel 与 Resort Hotel 在订单量、取消率和预估收入方面的表现，帮助管理层快速了解整体经营情况。

---

### Page 2: Data Quality Monitoring | 数据质量监控

![Data Quality Monitoring](images/page2_data_quality_monitoring.png)

This page monitors key data quality issues, including missing values, invalid guest counts, invalid total nights, abnormal ADR values and reservation status consistency. It separates general missing value issues from critical data quality problems.

本页用于监控关键数据质量问题，包括缺失值、无效客户数量、无效入住晚数、异常 ADR 值和订单状态一致性。页面将一般缺失值问题与关键数据质量问题分开展示，便于识别需要重点处理的数据异常。

---

### Page 3: Channel & Customer Analysis | 渠道与客户分析

![Channel and Customer Analysis](images/page3_channel_customer_analysis.png)

This page compares booking volume and cancellation rate across distribution channels, customer types and deposit types. The results help identify high-volume channels and high-cancellation-risk customer segments.

本页对不同预订渠道、客户类型和押金类型下的订单量与取消率进行比较，用于识别高订单贡献渠道和高取消风险群体，为渠道管理和客户策略优化提供参考。

---

### Page 4: Booking Trend Analysis | 订单趋势分析

![Booking Trend Analysis](images/page4_booking_trend_analysis.png)

This page shows monthly booking volume and cancellation rate trends. It helps monitor changes in booking demand and cancellation behavior over time.

本页展示月度订单量和月度取消率趋势，用于观察预订需求和取消行为随时间的变化，为经营监控和趋势分析提供参考。

---

## 11. Key Findings and Business Recommendations

本部分基于 SQL 分析结果和 Power BI 看板，总结项目中的主要业务发现，并提出相应的信息管理和运营优化建议。

### 11.1 City Hotel has higher booking volume but also higher cancellation risk

City Hotel received 79,330 bookings, accounting for about 66.45% of all bookings. Resort Hotel received 40,060 bookings, accounting for about 33.55%. However, City Hotel also had a higher cancellation rate, at 41.73%, compared with 27.76% for Resort Hotel.

This suggests that City Hotel contributes more booking volume and revenue, but it also brings higher cancellation risk. Therefore, management should not only focus on booking volume, but also monitor cancellation risk by hotel type.

**Recommendation:**  
Build a hotel-type-level cancellation monitoring process, especially for City Hotel, and combine cancellation rate with channel and customer type analysis to identify high-risk booking patterns.
City Hotel 的订单量更高，是主要订单来源，但取消率也明显高于 Resort Hotel。因此，管理层不能只看订单量，还需要同时监控不同酒店类型的取消风险。建议对 City Hotel 建立更细分的取消率监控机制，并结合渠道和客户类型进一步识别高风险订单。

---

### 11.2 TA/TO is the largest channel but also the main source of cancellations

TA/TO contributed 97,870 bookings, accounting for about 81.98% of total bookings. However, it also contributed 40,152 canceled bookings, accounting for about 90.79% of all cancellations.

This means TA/TO is the most important booking channel, but it is also the channel where cancellation risk is highly concentrated.

**Recommendation:**  
The company should not simply reduce TA/TO usage, because it is the main source of bookings. Instead, it should monitor high-risk TA/TO orders, such as bookings with long lead time, high cancellation history or low customer commitment.
TA/TO 是最重要的订单渠道，贡献了绝大多数订单，但同时也贡献了大部分取消订单。因此，公司不应简单减少该渠道，而是应该对 TA/TO 中的高风险订单进行重点监控，例如提前预订时间过长、历史取消较多或客户确认度较低的订单。

---

### 11.3 Direct channel shows lower cancellation risk

Direct channel contributed 14,645 bookings, accounting for about 12.27% of total bookings. Its cancellation rate was 17.46%, much lower than TA/TO’s 41.03%.

This suggests that Direct channel customers may have stronger booking intention and lower cancellation risk.

**Recommendation:**  
Increase investment in direct booking channels, such as official website booking, membership programs and direct customer communication, to reduce over-dependence on high-cancellation third-party channels.
Direct 渠道虽然订单规模不如 TA/TO，但取消率明显更低，说明直接预订客户的稳定性更好。公司可以适当加强官网预订、会员体系和直接客户营销，降低对高取消率第三方渠道的依赖。

---

### 11.4 Group bookings have high cancellation risk

In the market segment analysis, Groups had a cancellation rate of 61.06%, which was higher than Online TA, Offline TA/TO and Direct bookings.

This indicates that group bookings may involve higher uncertainty, such as temporary changes, group size adjustments or organizer-side cancellation.

**Recommendation:**  
For group bookings, the company can apply earlier confirmation, staged deposits or stricter cancellation policies to reduce operational uncertainty.
Groups 市场来源的取消率较高，说明团体订单可能存在更强的不确定性。建议公司对团体订单设置更早的确认机制、分阶段押金或更清晰的取消规则，以减少临近入住前取消对房间资源配置的影响。

---

### 11.5 Non Refund deposit type shows abnormal cancellation behavior

Non Refund bookings showed a very high cancellation rate of 99.36%. This result is unusual because non-refundable bookings are normally expected to have lower cancellation risk.

Therefore, this finding should be interpreted carefully. It may indicate a specific business rule, channel-related behavior, or data definition issue.

**Recommendation:**  
Further review the business logic of `deposit_type` and `reservation_status` to confirm whether the high cancellation rate reflects real customer behavior or a data recording issue.
Non Refund 订单的取消率非常高，这与通常理解下“不可退款订单取消率较低”的逻辑不完全一致。因此，这个结果不能直接解释为“不可退款导致取消”，而应该进一步复核押金类型与订单状态之间的业务逻辑，判断这是实际业务现象还是字段定义或数据记录问题。

---

### 11.6 Longer lead time is associated with higher cancellation rate

The lead time analysis shows a clear increasing pattern in cancellation rate:

| Lead Time Band | Total Bookings | Canceled Bookings | Cancellation Rate |
|---|---:|---:|---:|
| 0-7 days | 19,746 | 1,902 | 9.63% |
| 8-30 days | 18,960 | 5,283 | 27.86% |
| 31-90 days | 29,553 | 11,141 | 37.70% |
| 91-180 days | 26,439 | 11,821 | 44.71% |
| 181-365 days | 21,544 | 11,947 | 55.45% |
| 365+ days | 3,148 | 2,130 | 67.66% |

Bookings made within 0-7 days had the lowest cancellation rate, while bookings made more than 365 days in advance had the highest cancellation rate.

**Recommendation:**  
For long-lead-time bookings, the company should introduce additional confirmation steps, automated reminders or dynamic deposit policies to reduce cancellation risk.
提前预订时间越长，取消率越高。0-7 天内预订的订单取消率最低，而提前 365 天以上预订的订单取消率最高。建议公司对长提前期订单建立重点跟踪机制，例如入住前二次确认、自动提醒或动态押金政策，以降低长期预订带来的取消风险。

---

### 11.7 Overall recommendation

Overall, the analysis suggests that booking management should not only focus on total booking volume, but also monitor cancellation risk by hotel type, distribution channel, market segment, customer type, deposit type and lead time.

From an information management perspective, the company should build a regular data quality and cancellation risk monitoring process, supported by SQL-based checks and BI dashboards.
整体来看，企业在进行订单管理时不能只关注订单量，还需要结合酒店类型、预订渠道、市场来源、客户类型、押金类型和提前预订时间来综合判断取消风险。从信息管理角度看，公司应建立定期的数据质量检查与取消风险监控机制，并通过 SQL 自动检查和 BI 看板支持管理层决策。

---

## 12. Advanced Analysis: Cancellation Risk and Revenue Impact

To make the analysis more decision-oriented, this project further examines booking cancellation risk, potential revenue loss and channel-level risk classification. These analyses help move the project beyond basic dashboard reporting and provide more actionable business insights.

为了增强分析的决策价值，本项目进一步分析订单取消风险、潜在收入损失和渠道风险等级。这些分析使项目不只是停留在基础看板展示，而是能够提供更具有行动价值的业务洞察。

---

### 12.1 Lead Time Cancellation Risk Analysis

The lead time analysis shows a clear relationship between booking lead time and cancellation rate. Bookings made closer to the arrival date have much lower cancellation rates, while long-lead-time bookings show much higher cancellation risk.

提前预订时间与取消率之间存在明显关系。距离入住日期越近的订单取消率越低，而提前较长时间预订的订单取消风险明显更高。

| Lead Time Band | Total Bookings | Canceled Bookings | Cancellation Rate |
|---|---:|---:|---:|
| 0-7 days | 19,746 | 1,902 | 9.63% |
| 8-30 days | 18,960 | 5,283 | 27.86% |
| 31-90 days | 29,553 | 11,141 | 37.70% |
| 91-180 days | 26,439 | 11,821 | 44.71% |
| 181-365 days | 21,544 | 11,947 | 55.45% |
| 365+ days | 3,148 | 2,130 | 67.66% |

The result suggests that longer lead time is associated with higher cancellation risk. For example, bookings made within 0-7 days have a cancellation rate of only 9.63%, while bookings made more than 365 days in advance have a cancellation rate of 67.66%.

结果显示，提前预订时间越长，取消率越高。例如，0-7 天内预订的订单取消率只有 9.63%，而提前 365 天以上预订的订单取消率达到 67.66%。

**Business recommendation:**  
For long-lead-time bookings, the company should introduce additional confirmation steps, automated reminders or dynamic deposit policies to reduce cancellation risk.

**业务建议：**  
对于提前较长时间预订的订单，企业可以设置额外确认流程、自动提醒机制或动态押金政策，以降低取消风险。

---

### 12.2 Revenue Impact Analysis

The revenue impact analysis estimates the potential revenue loss caused by canceled bookings. Instead of only looking at cancellation rate, this analysis also considers the business value affected by cancellations.

收入影响分析用于估算取消订单造成的潜在收入损失。相比只看取消率，这一分析进一步考虑了取消行为对业务收入的影响。

The highest potential revenue loss is concentrated in several key segments:

潜在收入损失主要集中在以下几个关键业务维度：

| Segment Type | Segment Name | Potential Lost Revenue |
|---|---|---:|
| Distribution Channel | TA/TO | 15,286,572.50 |
| Customer Type | Transient | 14,866,466.96 |
| Hotel Type | City Hotel | 10,885,059.78 |
| Market Segment | Online TA | 10,227,646.11 |
| Hotel Type | Resort Hotel | 5,842,177.34 |

This shows that TA/TO, Transient customers, City Hotel and Online TA are not only important booking sources, but also major sources of potential revenue loss from cancellations.

这说明 TA/TO 渠道、Transient 客户、City Hotel 和 Online TA 不仅是重要的订单来源，也是取消订单潜在收入损失最集中的部分。

**Business recommendation:**  
Management should prioritize cancellation risk monitoring for high-volume and high-revenue-risk segments, especially TA/TO, Online TA and Transient customers.

**业务建议：**  
管理层应优先关注高订单量、高收入风险的业务环节，尤其是 TA/TO、Online TA 和 Transient 客户群体。

---

### 12.3 Channel Risk Matrix

The channel risk matrix classifies distribution channels by booking volume and cancellation risk. This helps management identify which channels should be monitored more closely.

渠道风险矩阵根据订单量和取消风险对不同预订渠道进行分类，帮助管理层判断哪些渠道需要重点监控。

| Distribution Channel | Total Bookings | Risk Category | Recommended Action |
|---|---:|---|---|
| TA/TO | 97,870 | Priority Risk Channel | Monitor closely and reduce cancellation risk |
| Direct | 14,645 | Low Priority Channel | Monitor with lower priority |
| Corporate | 6,677 | Low Priority Channel | Monitor with lower priority |
| GDS | 193 | Low Priority Channel | Monitor with lower priority |
| Undefined | 5 | Small but Risky Channel | Review data quality and business logic |

TA/TO is classified as a priority risk channel because it has very high booking volume and high cancellation risk. Undefined is classified as a small but risky channel, mainly because its booking volume is very low but its cancellation behavior may require data quality or business logic review.

TA/TO 被归为重点风险渠道，因为它的订单量很高，同时取消风险也较高。Undefined 被归为小规模但存在风险的渠道，主要是因为其订单量很低，但取消行为和字段定义可能需要进一步复核。

It is important to note that “Low Priority Channel” does not mean the channel has no value. For example, Direct channel has a lower cancellation rate and may still have strategic value for future customer relationship management and direct booking development.

需要注意的是，“Low Priority Channel” 并不代表该渠道没有价值。例如，Direct 渠道取消率较低，未来仍然可以作为客户关系管理和直接预订渠道发展的重点方向之一。

**Business recommendation:**  
TA/TO should be the main target for cancellation risk monitoring. Direct channel can be maintained and further developed as a relatively stable booking channel. Undefined channel should be reviewed from a data quality perspective.

**业务建议：**  
TA/TO 应作为取消风险监控的重点渠道。Direct 渠道可以作为相对稳定的直接预订渠道继续维护和发展。Undefined 渠道则应从数据质量和业务定义角度进一步检查。

---

### 12.4 Overall Business Insight

Overall, the analysis shows that booking management should not only focus on total booking volume. Cancellation rate, lead time, potential revenue loss, customer type and distribution channel should also be considered together.

The results suggest that high-volume channels may also bring high cancellation risk, while smaller channels may still have strategic value if they show lower cancellation rates. Long-lead-time bookings also require closer monitoring because they are associated with higher cancellation risk.

From an information management perspective, this project highlights the importance of combining data quality checks, SQL analysis and BI dashboards to support continuous business monitoring.

整体来看，订单管理不能只关注总订单量，还需要综合考虑取消率、提前预订时间、潜在收入损失、客户类型和预订渠道。

分析结果说明，高订单量渠道可能同时带来较高取消风险，而部分规模较小的渠道如果取消率较低，也可能具有长期发展价值。提前预订时间较长的订单也需要重点监控，因为这类订单通常具有更高的取消风险。
