# 数据字典 Data Dictionary

本文件用于说明酒店预订信息管理项目中的核心字段含义、数据类型和数据质量规则。  
数据字典可以帮助企业统一字段标准，减少跨部门使用数据时产生的理解偏差。

## 1. 核心订单字段

| 字段名 | 中文含义 | 数据类型 | 数据质量规则 |
|---|---|---|---|
| hotel | 酒店类型 | 文本 | 不可为空，只能为 City Hotel 或 Resort Hotel |
| is_canceled | 是否取消 | 整数 | 只能为 0 或 1 |
| lead_time | 提前预订天数 | 整数 | 不应小于 0 |
| arrival_date_year | 入住年份 | 整数 | 不可为空 |
| arrival_date_month | 入住月份 | 文本 | 需要统一月份格式 |
| arrival_date_day_of_month | 入住日期 | 整数 | 应在 1 到 31 之间 |
| reservation_status | 订单状态 | 文本 | 应为 Canceled、Check-Out 或 No-Show |
| reservation_status_date | 订单状态日期 | 日期 | 不可为空 |

## 2. 客户与入住字段

| 字段名 | 中文含义 | 数据类型 | 数据质量规则 |
|---|---|---|---|
| adults | 成人数量 | 整数 | 不应小于 0 |
| children | 儿童数量 | 整数 | 缺失值可填充为 0 |
| babies | 婴儿数量 | 整数 | 不应小于 0 |
| total_guests | 总客人数 | 整数 | adults + children + babies 应大于 0 |
| customer_type | 客户类型 | 文本 | 分类值需要统一 |
| is_repeated_guest | 是否为回头客 | 整数 | 只能为 0 或 1 |

## 3. 渠道与市场字段

| 字段名 | 中文含义 | 数据类型 | 数据质量规则 |
|---|---|---|---|
| market_segment | 市场来源 | 文本 | 分类值需要统一 |
| distribution_channel | 预订渠道 | 文本 | 分类值需要统一 |
| agent | 代理商编号 | 整数 | 缺失不一定代表错误，可能为直接预订 |
| company | 公司编号 | 整数 | 缺失不一定代表错误，可能为非企业客户 |
| country | 客户国家 | 文本 | 缺失值需要单独标记 |

## 4. 房型与价格字段

| 字段名 | 中文含义 | 数据类型 | 数据质量规则 |
|---|---|---|---|
| reserved_room_type | 预订房型 | 文本 | 不可为空 |
| assigned_room_type | 实际分配房型 | 文本 | 不可为空 |
| room_type_changed | 是否更换房型 | 整数 | 由 reserved_room_type 和 assigned_room_type 计算得到 |
| adr | 平均每日房价 | 数值 | 不应小于 0，极高值需要人工复核 |
| deposit_type | 押金类型 | 文本 | 分类值需要统一 |

## 5. 业务分析衍生字段

| 字段名 | 中文含义 | 计算逻辑 | 用途 |
|---|---|---|---|
| booking_id | 订单编号 | 使用 rowid 生成 | 方便识别每条记录 |
| total_nights | 总入住晚数 | stays_in_weekend_nights + stays_in_week_nights | 用于计算收入和入住时长 |
| total_guests | 总客人数 | adults + children + babies | 用于检查无效订单 |
| estimated_revenue | 预估收入 | 未取消订单的 adr × total_nights | 用于经营分析 |
| cancellation_rate | 取消率 | canceled_bookings / total_bookings | 用于渠道和客户风险分析 |