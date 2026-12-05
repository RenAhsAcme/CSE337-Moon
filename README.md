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

### 任务 2　关联测试数据

**SQL**　见 [`sql/02_seed.sql`](sql/02_seed.sql)。

插入子行时，外键引用的父行须已存在，所以先插入地区和国家，再插入供应商与顾客。供货关系在零件和供应商之后写入，订单明细在订单和供货关系都存在后写入。

| 表       | Region | Nation | Supplier | Part | PartSupp | Customer | Orders | Lineitem |
| -------- | ------:| ------:| --------:| ----:| --------:| --------:| ------:| --------:|
| 样例行数 | 3      | 5      | 5        | 4    | 5        | 5        | 5      | 5        |

顾客林青（301）对应订单 401 和 402。光模块（101）由华为（201）和海星电子（202）供应，其中组合 `(101, 202)` 的库存为 8。供应商和顾客覆盖中国、日本、德国和美国，分别位于亚洲、欧洲和美洲。![](screenshot/02_seed.webp)


