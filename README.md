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

### 任务 3　完整性约束冲突

**SQL**　见 [`sql/03_constraint_errors.sql`](sql/03_constraint_errors.sql)。

| 截图                                         | 操作                                  | MySQL 错误号 | 原因                                                        |
| -------------------------------------------- | ------------------------------------- | ------------:| ----------------------------------------------------------- |
| ![](screenshot/03_constraint_errors_01.webp) | 向 `Region` 再插入地区编号 1          | 1062         | 该主键已存在，违反主键唯一性。                              |
| ![](screenshot/03_constraint_errors_02.webp) | 插入地区编号为 9999 的 `Nation` 记录  | 1452         | `Region` 中没有对应父行，违反 `FK_Nation_Region`。          |
| ![](screenshot/03_constraint_errors_03.webp) | 删除地区 901                          | 1451         | 国家 901 仍引用该地区，外键拒绝删除父行。                   |
| ![](screenshot/03_constraint_errors_04.webp) | 插入零售价为 0 的零件                 | 3819         | `CK_Part_Price` 要求零售价大于 0。                          |
| ![](screenshot/03_constraint_errors_05.webp) | 插入库存为 -1 的供货组合 `(102, 202)` | 3819         | 新组合的两个外键均有效，负库存违反 `CK_PartSupp_AvailQty`。 |

### 任务 4　级联删除设计

**SQL**　`CONSTRAINT FK_Nation_Region FOREIGN KEY (regionkey) REFERENCES Region (regionkey) ON DELETE CASCADE`

为 `Nation.regionkey` 的外键设置 `ON DELETE CASCADE` 后，删除 `Region` 中的某条地区记录时，MySQL 会自动删除 `Nation` 中引用该地区的所有国家记录。如果待删除的国家仍被 `Supplier` 或 `Customer` 通过限制删除的外键引用，整条删除语句会失败。

### 任务 5　聚合统计与分组查询

**SQL**　见 [`sql/05_queries.sql`](sql/05_queries.sql)。

| nation_name | supplier_count | part_type_count | total_available_qty | avg_supply_cost |
| ----------- | --------------:| ---------------:| -------------------:| ---------------:|
| CHINA       | 2              | 2               | 658                 | 95.000000       |

### 任务 6　嵌套/相关子查询

**SQL**　见 [`sql/06_queries.sql`](sql/06_queries.sql)。

| customer_name | nation_name | acctbal |
| ------------- | ----------- | ------- |
| 林青          | CHINA       | 1200.00 |

| custkey | customer_name |
| ------- | ------------- |
| 305     | Alex Chen     |

### 任务 7　库存预警触发器设计

**SQL**　见 [`sql/07_trigger.sql`](sql/07_trigger.sql)。

![](screenshot/07_trigger_01.webp)

![](screenshot/07_trigger_02.webp)

##  三、每周探索实验

### 第 2 周第 3 题　完整购买流程

**SQL**　见 [`sql/w02_purchase.sql`](sql/w02_purchase.sql)。

![](screenshot/w02_purchase.webp)

###  第 3 周第 4 题　各国供应商数量

**SQL**　见 [`sql/w03_suppliers.sql`](sql/w03_suppliers.sql)。

![](screenshot/w03_suppliers.webp)

### 第 4 周第 3 题　多次下单的顾客

**SQL**　见 [`sql/w04_order_counts.sql`](sql/w04_order_counts.sql)。

![](screenshot/w04_order_counts.webp)

### 第 5 周第 1 题　亚洲顾客视图

**SQL**　见 [`sql/w05_asia_view.sql`](sql/w05_asia_view.sql)。

![](screenshot/w05_asia_view.webp)

### 第 7 周第 3 题　只读审计角色

**SQL**　见 [`sql/w07_auditor_admin.sql`](sql/w07_auditor_admin.sql)。

![](screenshot/w07_auditor_admin.webp)

![](screenshot/w07_auditor_verify_01.webp)

![](screenshot/w07_auditor_verify_02.webp)

### 第 8 周第 2 题　实体完整性违约处理

**SQL**　见 [`sql/w08_entity_integrity.sql`](sql/w08_entity_integrity.sql)。

![](screenshot/w08_entity_integrity_01.webp)

![](screenshot/w08_entity_integrity_02.webp)

![](screenshot/w08_entity_integrity_03.webp)
