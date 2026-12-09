# 电商ERPdemo（自营商城 + ERP 一体化系统）

基于开源框架 `RuoYi-Vue-Pro`（MIT 协议）深度瘦身与二次开发构建的 **前后端分离电商 ERP + 自营商城一体化系统**。

已物理移除所有无关模块（BPM / CRM / WMS / MES / OA / HRM / FMS / PMS / IoT / AI / IM / MP / Report），仅保留电商业务核心闭环，并实现了 **MALL 商城 ↔ ERP 系统全量双向实时联动**。

---

## 一、核心功能架构

### 1. 保留的 6 大核心模块
| 模块目录 | 功能定位 | 核心能力 |
| :--- | :--- | :--- |
| `ruoyi-vue-pro/yudao-module-erp` | **ERP 进销存系统** | 首页统计、产品/分类/单位、仓库与实时库存、出入库/调拨/盘点/明细流水、采购（供应商/订单/入库/退货）、销售（客户/订单/出库/退货）、财务（结算账户/付款/收款） |
| `ruoyi-vue-pro/yudao-module-mall` | **MALL 自营商城** | 商品中心（`product`）、营销中心（`promotion`）、交易订单与售后（`trade`）、商城经营统计（`statistics`） |
| `ruoyi-vue-pro/yudao-module-member` | **会员中心** | 会员档案、等级与成长值、积分、标签、分组、收货地址 |
| `ruoyi-vue-pro/yudao-module-pay` | **支付管理** | 支付应用、支付渠道（微信/支付宝等）、支付订单、退款订单、会员钱包 |
| `ruoyi-vue-pro/yudao-module-system` | **系统管理** | 用户、角色、菜单权限、部门、字典、多租户 |
| `ruoyi-vue-pro/yudao-module-infra` | **基础设施** | 文件上传、定时任务、操作日志、代码生成 |

### 2. MALL 商城 ↔ ERP 双向实时联动（已打通）
通过商品条码（`erp_product.bar_code` == `product_sku.bar_code`）与订单号（`no`）映射，借助 Spring 事务内事件机制（`MallErpSyncBridge`）实现无循环依赖、防死循环的实时同步：

- **ERP 库存变动 → 商城库存实时同步**：ERP 采购入库、采购退货、销售出库、销售退货、其他出入库、调拨、盘点审核/反审核后，自动汇总全仓库存实时回写商城 `product_sku.stock` 与 `product_spu.stock`。
- **ERP 销售订单 ↔ 商城交易订单双向同步**：
  - ERP 新增 / 修改 / 审核 / 反审核 / 删除销售订单 → 实时同步创建 / 更新 / 切换状态（待支付 ↔ 待发货） / 删除商城对应订单。
  - 商城订单创建 / 支付 / 改价 / 改备注 / 取消 / 删除 → 实时同步更新 ERP 销售订单。
  - **商城订单发货 → ERP 自动出库扣库存**：在商城后台点击「发货」后，自动在 ERP 生成并审核对应的销售出库单（`XSCK-订单号`）、扣减默认仓库存、写入库存明细流水并刷新 ERP 首页销售额。

---

## 二、技术栈与环境要求

| 分类 | 技术栈 | 版本要求 |
| :--- | :--- | :--- |
| **后端** | Spring Boot 3.5 + MyBatis-Plus + Redisson + Spring Security | JDK 17+（推荐 JDK 17 / 20）、Maven 3.8+ |
| **前端** | Vue 3 + TypeScript + Element Plus + Vite 8 + Pinia | Node.js 20+ / 22+、pnpm 10+ |
| **存储** | MySQL + Redis | MySQL 8.0+、Redis 3.0+ / 6.0+ |

---

## 三、快速部署与启动指南

### 1. 初始化 MySQL 8.0 数据库
1. 创建数据库 `ruoyi-vue-pro`（字符集 `utf8mb4`）。
2. 按顺序导入 `ruoyi-vue-pro/sql/mysql/` 目录下的 SQL 脚本：
   1. `ruoyi-vue-pro.sql`（系统基础表、权限、菜单、字典）
   2. `quartz.sql`（定时任务表）
   3. `erp.sql`（ERP 核心表）
   4. `member.sql`、`pay.sql`、`mall_product.sql`、`mall_promotion.sql`、`mall_trade.sql`（商城/会员/支付表）
   5. `mall_member_pay_patch.sql`（统计缺表与多租户 `tenant_id` 补丁）
   6. `erp_defaults_patch.sql`（ERP 数值列默认值 `DEFAULT 0` 修复）
   7. `demo_seed_data.sql`（可选：电商 ERP + 商城全套测试数据）
3. 如首次导入原始 `ruoyi-vue-pro.sql`，可执行以下 SQL 清理无关菜单并修改默认租户名：
   ```sql
   UPDATE system_tenant SET name = '电商ERPdemo' WHERE id = 1;
   WITH RECURSIVE del_menus AS (
       SELECT id FROM system_menu
       WHERE parent_id = 0 AND id NOT IN (1, 2, 114, 373, 449, 597)
       UNION ALL
       SELECT m.id FROM system_menu m INNER JOIN del_menus d ON m.parent_id = d.id
   )
   UPDATE system_menu SET deleted = 1 WHERE id IN (SELECT id FROM del_menus);
   ```

### 2. 启动 Redis
确保本机 Redis 服务已运行在默认端口 `6379`。

### 3. 启动后端（IntelliJ IDEA 或命令行）
- 修改 `ruoyi-vue-pro/yudao-server/src/main/resources/application-local.yaml` 中的 MySQL 账号密码及 Redis 地址（默认 MySQL `root/root`，Redis `127.0.0.1:6379`）。
- **方式 A（IntelliJ IDEA）**：
  1. `File -> Open` 打开 `ruoyi-vue-pro` 目录。
  2. 配置 Project SDK 为 JDK 17+，在 `Settings -> Compiler -> Annotation Processors` 中勾选 **Enable annotation processing**。
  3. 刷新 Maven 依赖，运行主启动类 `cn.iocoder.yudao.server.YudaoServerApplication`。
- **方式 B（命令行打包运行）**：
  ```bash
  cd ruoyi-vue-pro
  mvn package -Dmaven.test.skip=true -T 1C
  java -jar yudao-server/target/yudao-server.jar
  ```
- 后端默认端口：**`48080`**，在线接口文档：http://localhost:48080/doc.html

### 4. 启动前端（VS Code 或命令行）
1. 用 VS Code 打开 `yudao-ui-admin-vue3` 目录。
2. 安装依赖并启动开发服务器：
   ```bash
   cd yudao-ui-admin-vue3
   pnpm install
   pnpm run dev
   ```
   > 若未全局安装 pnpm，可使用 `npx pnpm@10.28.0 install` 和 `npx pnpm@10.28.0 run dev`。
3. 前端默认端口：**`80`**，访问地址：http://localhost:80/

---

## 四、默认登录信息

- **访问地址**：http://localhost:80/
- **默认租户**：`电商ERPdemo`
- **管理员账号**：`admin`
- **管理员密码**：`admin123`

---

## 五、目录结构说明

```text
E-commerce-ERP/
├── README.md                       # 项目使用说明
├── ruoyi-vue-pro/                  # Spring Boot 3 后端项目
│   ├── sql/mysql/                  # MySQL 8.0 建表脚本、补丁与测试数据
│   ├── yudao-dependencies/         # 依赖版本统一管理
│   ├── yudao-framework/            # 通用底座与跨模块联动事件
│   ├── yudao-module-system/        # 系统管理模块
│   ├── yudao-module-infra/         # 基础设施模块
│   ├── yudao-module-erp/           # ERP 进销存模块
│   ├── yudao-module-mall/          # MALL 商城模块（商品/营销/交易/统计）
│   ├── yudao-module-member/        # 会员中心模块
│   ├── yudao-module-pay/           # 支付管理模块
│   └── yudao-server/               # 启动入口与 MallErpSyncBridge 联动桥接器
└── yudao-ui-admin-vue3/            # Vue 3 + Element Plus 前端管理后台
```

---

## 六、开源协议

本项目基于 [RuoYi-Vue-Pro](https://github.com/YunaiV/ruoyi-vue-pro) 二次开发，遵循 **MIT License** 开源协议。
