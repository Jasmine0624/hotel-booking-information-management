# 酒店预订信息管理与数据质量分析项目  
# Hotel Booking Information Management and Data Quality Dashboard

## 1. 项目背景

本项目基于公开酒店预订数据，模拟文旅/邮轮企业在日常经营中面临的订单信息管理、数据质量监控和经营分析场景。

在实际业务中，预订数据通常来自多个渠道，例如官网、旅行社、线上平台和企业客户。如果缺少统一的数据管理流程，容易出现字段不一致、订单状态混乱、异常数据未及时发现、人工统计效率低等问题。

因此，本项目使用 Python、SQL 和 SQLite 建立一套基础的信息管理与数据质量分析流程，用于提升数据准确性、减少人工统计错误，并为后续 Power BI 管理看板提供数据基础。

---

## 2. 项目目标

本项目主要目标包括：

1. 建立酒店预订数据的数据导入与数据库管理流程。
2. 使用 SQL 设计数据质量检查规则，识别缺失值、异常值和逻辑不一致问题。
3. 构建业务分析视图，分析订单量、取消率、渠道表现、客户类型和收入表现。
4. 导出 dashboard-ready CSV 文件，为 Power BI 可视化看板做准备。
5. 从信息管理角度提出数据治理、字段标准化和自动化报表建议。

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
│   └── processed/
│       ├── data_quality_summary.csv
│       ├── overall_kpi_summary.csv
│       ├── hotel_type_performance.csv
│       ├── channel_performance.csv
│       ├── market_segment_performance.csv
│       ├── customer_type_performance.csv
│       ├── monthly_booking_trend.csv
│       └── deposit_type_cancellation.csv
│
├── sql/
│   ├── 01_create_analysis_view.sql
│   ├── 02_data_quality_summary.sql
│   └── 03_business_analysis.sql
│
├── python/
│   ├── 01_import_data.py
│   ├── 02_run_sql.py
│   ├── 03_export_data_quality_summary.py
│   └── 04_export_business_analysis.py
│
├── docs/
│   └── data_dictionary.md
│
├── dashboard/
├── images/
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

## 8. 项目价值

本项目的价值在于将原始预订数据转化为可管理、可检查、可分析的信息资产，支持企业的信息管理和数字化运营。

### 8.1 数据管理价值
将原始 CSV 数据导入 SQLite 数据库，形成结构化数据管理流程。
通过数据字典统一字段含义，减少跨部门理解偏差。
通过标准化输出文件，为后续 Power BI 看板提供稳定数据基础。

### 8.2 数据质量价值
识别缺失值、异常值、无效记录和状态一致性问题。
区分真实数据错误和业务合理缺失，例如 agent 和 company 字段缺失。
为企业建立自动化数据质量监控机制提供基础。

### 8.3 业务分析价值
帮助管理层快速了解订单量、取消率和收入表现。
识别高取消率渠道、客户类型和押金类型。
支持企业优化渠道管理、客户管理和经营决策。

---

## 9. 信息管理建议

基于数据质量检查和业务分析结果，本项目提出以下信息管理优化建议。

### 9.1 数据质量监控
建立定期数据质量检查机制。
自动监控缺失值、异常价格、无效客户数量和订单状态一致性。
对入住晚数为 0、客户数量为 0、ADR 为负数等明显异常记录设置系统预警。

### 9.2 字段标准化
建立统一数据字典，明确字段含义、数据类型和质量规则。
对客户国家、订单渠道、客户类型和订单状态等字段建立标准化规则。
减少不同部门在使用同一字段时产生理解偏差。

### 9.3 报表与看板建设
使用 Power BI 搭建管理层经营看板。
展示订单量、取消率、渠道表现、客户类型和数据质量问题。
将 SQL 分析结果定期导出，减少人工整理报表的工作量。

### 9.4 权限与安全
对企业客户、代理商、客户来源等信息进行分级管理。
限制敏感字段的访问权限，减少数据误用风险。
对跨部门使用的数据表建立统一口径和审批流程。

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