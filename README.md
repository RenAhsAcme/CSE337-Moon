# TPC-H 数据库综合实验报告

## 一、实验环境

| 项目              | 实测记录                 |
| ----------------- | ------------------------ |
| MySQL Server 版本 | 8.0.46                   |
| 客户端及版本      | Navicat Premium 18.0.8   |
| 数据库模式        | `TPCH`，字符集 `utf8mb4` |

## 二、综合实验

### 任务 1　建库建表

**SQL**　见 [`sql/01_schema.sql`](sql/01_schema.sql)。

例如 `Nation.regionkey` 引用 `Region.regionkey`，定义该外键时 `Region` 必须已存在。`Lineitem` 除了引用 `Orders` 的订单编号，还通过 `(partkey, suppkey)` 引用 `PartSupp` 的复合主键，以保证零件与供应商这一组合有效。

![](screenshot/01_schema.webp)




