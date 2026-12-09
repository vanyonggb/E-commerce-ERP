-- ============================================================================
-- 电商ERPdemo 测试数据初始化脚本（ERP 系统 + MALL 商城 + 会员 + 支付）
-- 租户 ID: 1 (电商ERPdemo)
-- 可重复执行（先按固定 ID 清理再插入）
-- ============================================================================

SET NAMES utf8mb4;

-- ========================== 1. ERP 模块测试数据 ==========================

DELETE FROM erp_finance_receipt_item WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_finance_receipt WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_finance_payment_item WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_finance_payment WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_sale_out WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_sale_order WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_purchase_in WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_purchase_order WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_stock_record WHERE id BETWEEN 1001 AND 1020;
DELETE FROM erp_stock WHERE id BETWEEN 1001 AND 1020;
DELETE FROM erp_product WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_product_category WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_product_unit WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_warehouse WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_supplier WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_customer WHERE id BETWEEN 1001 AND 1010;
DELETE FROM erp_account WHERE id BETWEEN 1001 AND 1010;

-- 1.1 ERP 产品分类
INSERT INTO erp_product_category (id, parent_id, name, code, sort, status, creator, updater, deleted, tenant_id) VALUES
(1001, 0, '3C数码影音', 'CAT-3C', 1, 0, '1', '1', b'0', 1),
(1002, 0, '电脑办公外设', 'CAT-PC', 2, 0, '1', '1', b'0', 1),
(1003, 0, '智能穿戴设备', 'CAT-WEAR', 3, 0, '1', '1', b'0', 1),
(1004, 0, '品质家居生活', 'CAT-HOME', 4, 0, '1', '1', b'0', 1);

-- 1.2 ERP 产品单位
INSERT INTO erp_product_unit (id, name, status, creator, updater, deleted, tenant_id) VALUES
(1001, '台', 0, '1', '1', b'0', 1),
(1002, '副', 0, '1', '1', b'0', 1),
(1003, '件', 0, '1', '1', b'0', 1),
(1004, '个', 0, '1', '1', b'0', 1);

-- 1.3 ERP 产品信息
INSERT INTO erp_product (id, name, bar_code, category_id, unit_id, status, standard, remark, expiry_day, weight, purchase_price, sale_price, min_price, creator, updater, deleted, tenant_id) VALUES
(1001, '无线主动降噪耳机 Pro', 'SKU-EAR-001', 1001, 1002, 0, '星耀黑 / ANC48dB', '主推爆款蓝牙降噪耳机', 365, 0.25, 168.00, 399.00, 299.00, '1', '1', b'0', 1),
(1002, '客制化机械键盘 87键', 'SKU-KB-002', 1002, 1001, 0, '三模热插拔 / 烈焰红轴', '办公电竞双修机械键盘', 365, 0.85, 145.00, 329.00, 259.00, '1', '1', b'0', 1),
(1003, '超轻量化无线电竞鼠标', 'SKU-MS-003', 1002, 1004, 0, '冰川白 / 49g / PAW3395', '轻量化无线双模鼠标', 365, 0.05, 88.00, 199.00, 159.00, '1', '1', b'0', 1),
(1004, 'AMOLED 智能运动手环 9代', 'SKU-BD-004', 1003, 1004, 0, '午夜黑 / NFC版', '支持血氧心率监测与长续航', 365, 0.04, 112.00, 249.00, 199.00, '1', '1', b'0', 1),
(1005, '65W 氮化镓三口快充头', 'SKU-CG-005', 1001, 1004, 0, '月光白 / 2C1A折叠脚', '兼容笔记本手机多协议快充', 730, 0.12, 42.00, 99.00, 79.00, '1', '1', b'0', 1),
(1006, '316不锈钢智能显温保温杯', 'SKU-CP-006', 1004, 1004, 0, '抹茶绿 / 500ml', '长效保温24小时', 1095, 0.32, 35.00, 89.00, 69.00, '1', '1', b'0', 1);

-- 1.4 ERP 仓库
INSERT INTO erp_warehouse (id, name, address, sort, remark, principal, warehouse_price, truckage_price, status, default_status, creator, updater, deleted, tenant_id) VALUES
(1001, '华东中心仓（上海）', '上海市青浦区华新镇物流园A栋', 1, '主力电商发货总仓', '张仓管', 0.00, 5.00, 0, b'1', '1', '1', b'0', 1),
(1002, '华南分拨仓（深圳）', '深圳市宝安区福永智慧云仓B区', 2, '华南区域及直采备货仓', '李主管', 0.00, 6.00, 0, b'0', '1', '1', b'0', 1);

-- 1.5 ERP 实时库存
INSERT INTO erp_stock (id, product_id, warehouse_id, count, creator, updater, deleted, tenant_id) VALUES
(1001, 1001, 1001, 260.000000, '1', '1', b'0', 1),
(1002, 1002, 1001, 185.000000, '1', '1', b'0', 1),
(1003, 1003, 1001, 320.000000, '1', '1', b'0', 1),
(1004, 1004, 1001, 150.000000, '1', '1', b'0', 1),
(1005, 1005, 1001, 480.000000, '1', '1', b'0', 1),
(1006, 1006, 1001, 210.000000, '1', '1', b'0', 1),
(1007, 1001, 1002, 120.000000, '1', '1', b'0', 1),
(1008, 1002, 1002, 95.000000, '1', '1', b'0', 1),
(1009, 1005, 1002, 300.000000, '1', '1', b'0', 1);

-- 1.6 ERP 库存明细流水 (biz_type: 20=采购入库, 30=销售出库)
INSERT INTO erp_stock_record (id, product_id, warehouse_id, count, total_count, biz_type, biz_id, biz_item_id, biz_no, creator, create_time, updater, deleted, tenant_id) VALUES
(1001, 1001, 1001, 300.000000, 300.000000, 20, 1001, 1001, 'CGRK202612050001', '1', '2026-12-05 10:30:00', '1', b'0', 1),
(1002, 1001, 1001, -40.000000, 260.000000, 30, 1001, 1001, 'XSCK202612080001', '1', '2026-12-08 14:20:00', '1', b'0', 1),
(1003, 1002, 1001, 200.000000, 200.000000, 20, 1002, 1002, 'CGRK202612060002', '1', '2026-12-06 11:00:00', '1', b'0', 1),
(1004, 1002, 1001, -15.000000, 185.000000, 30, 1002, 1002, 'XSCK202612090002', '1', '2026-12-09 09:45:00', '1', b'0', 1);

-- 1.7 ERP 供应商
INSERT INTO erp_supplier (id, name, contact, mobile, email, remark, status, sort, tax_no, tax_percent, bank_name, bank_account, creator, updater, deleted, tenant_id) VALUES
(1001, '深圳智声电子科技有限公司', '陈经理', '13800138001', 'chen@zhisheng.cn', '核心音频与快充源头工厂', 0, 1, '91440300MA5D0001XX', 13.00, '招商银行深圳高新支行', '7559001122334455', '1', '1', b'0', 1),
(1002, '东莞极客外设制造有限公司', '林总监', '13800138002', 'lin@geek-gear.cn', '键盘鼠标OEM战略供应商', 0, 2, '91441900MA5E0002XX', 13.00, '中国工商银行东莞分行', '6222021900112233', '1', '1', b'0', 1),
(1003, '苏州优品家居供应链有限公司', '周女士', '13800138003', 'zhou@youpin-home.cn', '保温杯与生活好物供应商', 0, 3, '91320500MA5F0003XX', 13.00, '中国建设银行苏州工业园支行', '6217001200334455', '1', '1', b'0', 1);

-- 1.8 ERP 客户
INSERT INTO erp_customer (id, name, contact, mobile, email, remark, status, sort, tax_no, tax_percent, creator, updater, deleted, tenant_id) VALUES
(1001, '自营官方商城渠道', '商城运营部', '13900139001', 'mall@demo.cn', '对接本站 MALL 商城 C 端销售订单', 0, 1, '91310000MA5A0001XX', 13.00, '1', '1', b'0', 1),
(1002, '天猫旗舰店直营渠道', '王店长', '13900139002', 'tmall@demo.cn', '天猫官方旗舰店日常补货结算', 0, 2, '91310000MA5A0002XX', 13.00, '1', '1', b'0', 1),
(1003, '抖音电商直播间渠道', '赵主播', '13900139003', 'douyin@demo.cn', '直播带货大促专供渠道', 0, 3, '91310000MA5A0003XX', 13.00, '1', '1', b'0', 1),
(1004, '上海星辰科技企业团购', '刘采购', '13900139004', 'b2b@xingchen.cn', 'B2B 企业礼品集采大客户', 0, 4, '91310000MA5A0004XX', 13.00, '1', '1', b'0', 1);

-- 1.9 ERP 结算账户
INSERT INTO erp_account (id, name, no, remark, status, sort, default_status, creator, updater, deleted, tenant_id) VALUES
(1001, '招商银行对公基本户', '6225880100008888', '日常采购与B2B结算主账户', 0, 1, b'1', '1', '1', b'0', 1),
(1002, '支付宝企业收款户', 'alipay-corp@erp-demo.cn', '商城线上支付宝收款归集户', 0, 2, b'0', '1', '1', b'0', 1),
(1003, '微信商户平台收款户', 'wxpay-mch-16008888', '商城微信支付收款归集户', 0, 3, b'0', '1', '1', b'0', 1);

-- 1.10 ERP 采购订单 & 采购入库 (status: 20=已审核)
INSERT INTO erp_purchase_order (id, no, status, supplier_id, account_id, order_time, total_count, total_price, total_product_price, total_tax_price, discount_percent, discount_price, deposit_price, remark, in_count, return_count, creator, create_time, updater, deleted, tenant_id) VALUES
(1001, 'CGDD202612050001', 20, 1001, 1001, '2026-12-05 09:00:00', 300.00, 50400.00, 50400.00, 0.00, 0.00, 0.00, 10000.00, '双12爆款耳机首批备货', 300.00, 0.00, '1', '2026-12-05 09:00:00', '1', b'0', 1),
(1002, 'CGDD202612080002', 20, 1002, 1001, '2026-12-08 11:20:00', 200.00, 29000.00, 29000.00, 0.00, 0.00, 0.00, 5000.00, '机械键盘87键补货', 200.00, 0.00, '1', '2026-12-08 11:20:00', '1', b'0', 1),
(1003, 'CGDD202612090003', 20, 1001, 1001, '2026-12-09 10:15:00', 500.00, 21000.00, 21000.00, 0.00, 0.00, 0.00, 0.00, '65W氮化镓快充头紧急补采', 500.00, 0.00, '1', '2026-12-09 10:15:00', '1', b'0', 1);

INSERT INTO erp_purchase_in (id, no, status, supplier_id, account_id, in_time, order_id, order_no, total_count, total_price, payment_price, total_product_price, total_tax_price, discount_percent, discount_price, other_price, remark, creator, create_time, updater, deleted, tenant_id) VALUES
(1001, 'CGRK202612050001', 20, 1001, 1001, '2026-12-05 10:30:00', 1001, 'CGDD202612050001', 300.00, 50400.00, 50400.00, 50400.00, 0.00, 0.00, 0.00, 0.00, '耳机300副验收合格入上海仓', '1', '2026-12-05 10:30:00', '1', b'0', 1),
(1002, 'CGRK202612080002', 20, 1002, 1001, '2026-12-08 15:00:00', 1002, 'CGDD202612080002', 200.00, 29000.00, 29000.00, 29000.00, 0.00, 0.00, 0.00, 0.00, '机械键盘200台入上海仓', '1', '2026-12-08 15:00:00', '1', b'0', 1),
(1003, 'CGRK202612090003', 20, 1001, 1001, '2026-12-09 11:30:00', 1003, 'CGDD202612090003', 500.00, 21000.00, 0.00, 21000.00, 0.00, 0.00, 0.00, 0.00, '今日快充头到货入库', '1', '2026-12-09 11:30:00', '1', b'0', 1);

-- 1.11 ERP 销售订单 & 销售出库 (status: 20=已审核)
INSERT INTO erp_sale_order (id, no, status, customer_id, account_id, sale_user_id, order_time, total_count, total_price, total_product_price, total_tax_price, discount_percent, discount_price, deposit_price, remark, out_count, return_count, creator, create_time, updater, deleted, tenant_id) VALUES
(1001, 'XSDD202612060001', 20, 1001, 1002, 1, '2026-12-06 13:00:00', 40.00, 15960.00, 15960.00, 0.00, 0.00, 0.00, 0.00, '自营商城日结出库单', 40.00, 0.00, '1', '2026-12-06 13:00:00', '1', b'0', 1),
(1002, 'XSDD202612080002', 20, 1002, 1002, 1, '2026-12-08 14:00:00', 50.00, 18450.00, 18450.00, 0.00, 0.00, 0.00, 0.00, '天猫旗舰店大促发货', 50.00, 0.00, '1', '2026-12-08 14:00:00', '1', b'0', 1),
(1003, 'XSDD202612090003', 20, 1004, 1001, 1, '2026-12-09 09:30:00', 30.00, 11970.00, 11970.00, 0.00, 0.00, 0.00, 3000.00, '企业团购采购耳机30副', 30.00, 0.00, '1', '2026-12-09 09:30:00', '1', b'0', 1),
(1004, 'XSDD202612090004', 20, 1003, 1003, 1, '2026-12-09 14:10:00', 25.00, 8225.00, 8225.00, 0.00, 0.00, 0.00, 0.00, '抖音直播间机械键盘25台', 25.00, 0.00, '1', '2026-12-09 14:10:00', '1', b'0', 1);

INSERT INTO erp_sale_out (id, no, status, customer_id, account_id, sale_user_id, out_time, order_id, order_no, total_count, total_price, receipt_price, total_product_price, total_tax_price, discount_percent, discount_price, other_price, remark, creator, create_time, updater, deleted, tenant_id) VALUES
(1001, 'XSCK202612060001', 20, 1001, 1002, 1, '2026-12-06 16:00:00', 1001, 'XSDD202612060001', 40.00, 15960.00, 15960.00, 15960.00, 0.00, 0.00, 0.00, 0.00, '商城订单打包出库', '1', '2026-12-06 16:00:00', '1', b'0', 1),
(1002, 'XSCK202612080002', 20, 1002, 1002, 1, '2026-12-08 17:30:00', 1002, 'XSDD202612080002', 50.00, 18450.00, 18450.00, 18450.00, 0.00, 0.00, 0.00, 0.00, '昨日天猫渠道出库', '1', '2026-12-08 17:30:00', '1', b'0', 1),
(1003, 'XSCK202612090003', 20, 1004, 1001, 1, '2026-12-09 10:40:00', 1003, 'XSDD202612090003', 30.00, 11970.00, 11970.00, 11970.00, 0.00, 0.00, 0.00, 0.00, '今日团购出库', '1', '2026-12-09 10:40:00', '1', b'0', 1),
(1004, 'XSCK202612090004', 20, 1003, 1003, 1, '2026-12-09 15:00:00', 1004, 'XSDD202612090004', 25.00, 8225.00, 0.00, 8225.00, 0.00, 0.00, 0.00, 0.00, '今日抖音渠道出库', '1', '2026-12-09 15:00:00', '1', b'0', 1);

-- 1.12 ERP 财务付款 & 收款
INSERT INTO erp_finance_payment (id, no, status, payment_time, finance_user_id, supplier_id, account_id, total_price, discount_price, payment_price, remark, creator, create_time, updater, deleted, tenant_id) VALUES
(1001, 'FKD202612050001', 20, '2026-12-05 16:00:00', 1, 1001, 1001, 50400.00, 0.00, 50400.00, '支付智声电子耳机采购款', '1', '2026-12-05 16:00:00', '1', b'0', 1),
(1002, 'FKD202612080002', 20, '2026-12-08 16:30:00', 1, 1002, 1001, 29000.00, 0.00, 29000.00, '支付极客外设机械键盘货款', '1', '2026-12-08 16:30:00', '1', b'0', 1);

INSERT INTO erp_finance_payment_item (id, payment_id, biz_type, biz_id, biz_no, total_price, paid_price, payment_price, remark, creator, updater, deleted, tenant_id) VALUES
(1001, 1001, 20, 1001, 'CGRK202612050001', 50400.00, 0.00, 50400.00, '全额付清', '1', '1', b'0', 1),
(1002, 1002, 20, 1002, 'CGRK202612080002', 29000.00, 0.00, 29000.00, '全额付清', '1', '1', b'0', 1);

INSERT INTO erp_finance_receipt (id, no, status, receipt_time, finance_user_id, customer_id, account_id, total_price, discount_price, receipt_price, remark, creator, create_time, updater, deleted, tenant_id) VALUES
(1001, 'SKD202612060001', 20, '2026-12-06 18:00:00', 1, 1001, 1002, 15960.00, 0.00, 15960.00, '自营商城销售回款', '1', '2026-12-06 18:00:00', '1', b'0', 1),
(1002, 'SKD202612090002', 20, '2026-12-09 12:00:00', 1, 1004, 1001, 11970.00, 0.00, 11970.00, '上海星辰科技团购全额回款', '1', '2026-12-09 12:00:00', '1', b'0', 1);

INSERT INTO erp_finance_receipt_item (id, receipt_id, biz_type, biz_id, biz_no, total_price, receipted_price, receipt_price, remark, creator, updater, deleted, tenant_id) VALUES
(1001, 1001, 30, 1001, 'XSCK202612060001', 15960.00, 0.00, 15960.00, '全额收款', '1', '1', b'0', 1),
(1002, 1002, 30, 1003, 'XSCK202612090003', 11970.00, 0.00, 11970.00, '全额收款', '1', '1', b'0', 1);


-- ==================== 2. MALL 商城 + 会员 + 支付 测试数据 ====================

DELETE FROM product_statistics WHERE id BETWEEN 1001 AND 1020;
DELETE FROM trade_statistics WHERE id BETWEEN 1001 AND 1020;
DELETE FROM trade_order_item WHERE id BETWEEN 1001 AND 1020;
DELETE FROM trade_order WHERE id BETWEEN 1001 AND 1020;
DELETE FROM trade_delivery_express WHERE id BETWEEN 1001 AND 1010;
DELETE FROM pay_order WHERE id BETWEEN 1001 AND 1020;
DELETE FROM pay_app WHERE id BETWEEN 1001 AND 1010;
DELETE FROM member_address WHERE id BETWEEN 1001 AND 1020;
DELETE FROM member_user WHERE id BETWEEN 1001 AND 1020;
DELETE FROM member_group WHERE id BETWEEN 1001 AND 1010;
DELETE FROM member_level WHERE id BETWEEN 1001 AND 1010;
DELETE FROM product_sku WHERE id BETWEEN 1001 AND 1020;
DELETE FROM product_spu WHERE id BETWEEN 1001 AND 1020;
DELETE FROM product_brand WHERE id BETWEEN 1001 AND 1010;
DELETE FROM product_category WHERE id BETWEEN 1001 AND 1020;

-- 2.1 商城商品分类
INSERT INTO product_category (id, parent_id, name, pic_url, sort, status, creator, updater, deleted, tenant_id) VALUES
(1001, 0, '3C数码影音', '/logo.gif', 1, 0, '1', '1', b'0', 1),
(1002, 0, '电脑外设装备', '/logo.gif', 2, 0, '1', '1', b'0', 1),
(1003, 0, '智能穿戴', '/logo.gif', 3, 0, '1', '1', b'0', 1),
(1004, 0, '品质家居', '/logo.gif', 4, 0, '1', '1', b'0', 1),
(1011, 1001, '降噪耳机', '/logo.gif', 1, 0, '1', '1', b'0', 1),
(1012, 1001, '快充配件', '/logo.gif', 2, 0, '1', '1', b'0', 1),
(1013, 1002, '机械键盘', '/logo.gif', 1, 0, '1', '1', b'0', 1),
(1014, 1002, '电竞鼠标', '/logo.gif', 2, 0, '1', '1', b'0', 1),
(1015, 1003, '智能手环', '/logo.gif', 1, 0, '1', '1', b'0', 1);

-- 2.2 商城品牌
INSERT INTO product_brand (id, name, pic_url, sort, description, status, creator, updater, deleted, tenant_id) VALUES
(1001, '智声声学', '/logo.gif', 1, '专注高性价比主动降噪音频设备', 0, '1', '1', b'0', 1),
(1002, '极客外设', '/logo.gif', 2, '客制化机械键盘与超轻电竞外设', 0, '1', '1', b'0', 1),
(1003, '智联穿戴', '/logo.gif', 3, '智能健康穿戴与品质生活好物', 0, '1', '1', b'0', 1);

-- 2.3 商城商品 SPU（价格单位：分；status: 1=上架）
INSERT INTO product_spu (id, name, keyword, introduction, description, category_id, brand_id, pic_url, slider_pic_urls, sort, status, spec_type, price, market_price, cost_price, stock, delivery_types, delivery_template_id, give_integral, sub_commission_type, sales_count, virtual_sales_count, browse_count, creator, updater, deleted, tenant_id) VALUES
(1001, '无线主动降噪耳机 Pro（星耀黑）', '降噪耳机,蓝牙耳机,ANC', '48dB深度主动降噪，40小时超长续航，Hi-Res金标音质', '<p>48dB深度主动降噪，支持空间音频与双设备无缝切换，对应ERP编码 SKU-EAR-001。</p>', 1011, 1001, '/logo.gif', '["/logo.gif"]', 1, 1, b'0', 39900, 49900, 16800, 380, '1', 0, 39, b'0', 128, 50, 1860, '1', '1', b'0', 1),
(1002, '客制化机械键盘 87键 三模热插拔', '机械键盘,客制化,三模键盘', 'Gasket结构，全键热插拔，烈焰红轴顺滑静音', '<p>支持蓝牙5.1/2.4G/有线三模连接，PBT双色键帽，对应ERP编码 SKU-KB-002。</p>', 1013, 1002, '/logo.gif', '["/logo.gif"]', 2, 1, b'0', 32900, 39900, 14500, 280, '1', 0, 32, b'0', 96, 30, 1420, '1', '1', b'0', 1),
(1003, '超轻量化无线电竞鼠标 49g', '电竞鼠标,无线鼠标,PAW3395', '49g超轻机身，PAW3395旗舰传感器，4K回报率', '<p>人体工学对称设计，极速低延迟无线传输，对应ERP编码 SKU-MS-003。</p>', 1014, 1002, '/logo.gif', '["/logo.gif"]', 3, 1, b'0', 19900, 25900, 8800, 320, '1', 0, 19, b'0', 142, 40, 1650, '1', '1', b'0', 1),
(1004, 'AMOLED 智能运动手环 9代 NFC版', '智能手环,运动手表,NFC', '1.62英寸高刷AMOLED屏，全天候心率血氧监测', '<p>支持150+运动模式与50米防水，14天超长续航，对应ERP编码 SKU-BD-004。</p>', 1015, 1003, '/logo.gif', '["/logo.gif"]', 4, 1, b'0', 24900, 29900, 11200, 150, '1', 0, 24, b'0', 74, 20, 980, '1', '1', b'0', 1),
(1005, '65W 氮化镓三口快充头 2C1A', '氮化镓,快充头,65W充电器', '体积缩小40%，支持PD3.0/QC/PPS多协议快充', '<p>可同时为笔记本、平板与手机快充，对应ERP编码 SKU-CG-005。</p>', 1012, 1001, '/logo.gif', '["/logo.gif"]', 5, 1, b'0', 9900, 12900, 4200, 780, '1', 0, 9, b'0', 215, 80, 2340, '1', '1', b'0', 1);

-- 2.4 商城商品 SKU（bar_code 与 ERP 产品条码一致，便于后续商城-ERP 库存打通）
INSERT INTO product_sku (id, spu_id, properties, price, market_price, cost_price, bar_code, pic_url, stock, weight, volume, first_brokerage_price, second_brokerage_price, sales_count, creator, updater, deleted, tenant_id) VALUES
(1001, 1001, '[{"propertyId":1,"propertyName":"颜色","valueId":1,"valueName":"星耀黑"}]', 39900, 49900, 16800, 'SKU-EAR-001', '/logo.gif', 380, 0.25, 0.001, 0, 0, 128, '1', '1', b'0', 1),
(1002, 1002, '[{"propertyId":1,"propertyName":"轴体","valueId":2,"valueName":"烈焰红轴"}]', 32900, 39900, 14500, 'SKU-KB-002', '/logo.gif', 280, 0.85, 0.003, 0, 0, 96, '1', '1', b'0', 1),
(1003, 1003, '[{"propertyId":1,"propertyName":"颜色","valueId":3,"valueName":"冰川白"}]', 19900, 25900, 8800, 'SKU-MS-003', '/logo.gif', 320, 0.05, 0.001, 0, 0, 142, '1', '1', b'0', 1),
(1004, 1004, '[{"propertyId":1,"propertyName":"版本","valueId":4,"valueName":"午夜黑 NFC版"}]', 24900, 29900, 11200, 'SKU-BD-004', '/logo.gif', 150, 0.04, 0.001, 0, 0, 74, '1', '1', b'0', 1),
(1005, 1005, '[{"propertyId":1,"propertyName":"颜色","valueId":5,"valueName":"月光白"}]', 9900, 12900, 4200, 'SKU-CG-005', '/logo.gif', 780, 0.12, 0.001, 0, 0, 215, '1', '1', b'0', 1);

-- 2.5 会员等级、分组、测试会员与收货地址
INSERT INTO member_level (id, name, experience, level, discount_percent, icon, background_url, status, creator, updater, deleted, tenant_id) VALUES
(1001, '普通会员', 0, 1, 100, '/logo.gif', '/logo.gif', 0, '1', '1', b'0', 1),
(1002, '白银会员', 1000, 2, 95, '/logo.gif', '/logo.gif', 0, '1', '1', b'0', 1),
(1003, '黄金VIP', 5000, 3, 90, '/logo.gif', '/logo.gif', 0, '1', '1', b'0', 1);

INSERT INTO member_group (id, name, remark, status, creator, updater, deleted, tenant_id) VALUES
(1001, '高频复购用户', '近30天下单2次以上的忠实买家', 0, '1', '1', b'0', 1),
(1002, '数码发烧友', '偏好购买外设与影音类商品', 0, '1', '1', b'0', 1);

INSERT INTO member_user (id, nickname, name, sex, area_id, point, avatar, status, mobile, email, password, register_ip, register_terminal, login_ip, login_date, level_id, experience, group_id, creator, create_time, updater, deleted, tenant_id) VALUES
(1001, '极客小明', '张明', 1, 310115, 580, '/logo.gif', 0, '13600001001', 'xiaoming@demo.cn', '$2a$10$demo', '127.0.0.1', 10, '127.0.0.1', '2026-12-09 11:00:00', 1003, 5600, 1002, '1', '2026-12-03 10:00:00', '1', b'0', 1),
(1002, '数码达人Lisa', '李莎', 2, 440305, 320, '/logo.gif', 0, '13600001002', 'lisa@demo.cn', '$2a$10$demo', '127.0.0.1', 11, '127.0.0.1', '2026-12-09 13:20:00', 1002, 2100, 1001, '1', '2026-12-05 14:30:00', '1', b'0', 1),
(1003, '云端漫步', '王强', 1, 110108, 150, '/logo.gif', 0, '13600001003', 'wangq@demo.cn', '$2a$10$demo', '127.0.0.1', 20, '127.0.0.1', '2026-12-08 19:10:00', 1002, 1200, 1001, '1', '2026-12-07 09:15:00', '1', b'0', 1),
(1004, '星河小筑', '陈思', 2, 330106, 90, '/logo.gif', 0, '13600001004', 'chensi@demo.cn', '$2a$10$demo', '127.0.0.1', 10, '127.0.0.1', '2026-12-09 09:40:00', 1001, 400, 1002, '1', '2026-12-08 16:45:00', '1', b'0', 1),
(1005, '代码咖啡', '赵宇', 1, 320102, 20, '/logo.gif', 0, '13600001005', 'zhaoyu@demo.cn', '$2a$10$demo', '127.0.0.1', 31, '127.0.0.1', '2026-12-09 14:55:00', 1001, 100, 1002, '1', '2026-12-09 08:30:00', '1', b'0', 1);

INSERT INTO member_address (id, user_id, name, mobile, area_id, detail_address, default_status, creator, updater, deleted, tenant_id) VALUES
(1001, 1001, '张明', '13600001001', 310115, '上海市浦东新区张江高科技园区科苑路88号', b'1', '1', '1', b'0', 1),
(1002, 1002, '李莎', '13600001002', 440305, '深圳市南山区科技园南区高新南一道18号', b'1', '1', '1', b'0', 1),
(1003, 1003, '王强', '13600001003', 110108, '北京市海淀区中关村软件园二期20号楼', b'1', '1', '1', b'0', 1);

-- 2.6 支付应用 & 支付订单 (status: 10=支付成功)
INSERT INTO pay_app (id, app_key, name, status, remark, order_notify_url, refund_notify_url, creator, updater, deleted, tenant_id) VALUES
(1001, 'mall', '电商ERPdemo自营商城', 0, '自营商城统一收银台应用', 'http://127.0.0.1:48080/admin-api/trade/order/update-paid', 'http://127.0.0.1:48080/admin-api/trade/after-sale/update-refunded', '1', '1', b'0', 1);

INSERT INTO pay_order (id, app_id, channel_code, merchant_order_id, subject, body, notify_url, price, channel_fee_rate, channel_fee_price, status, user_ip, user_id, user_type, expire_time, success_time, no, refund_price, creator, create_time, updater, deleted, tenant_id) VALUES
(1001, 1001, 'wx_pub', '1001', '无线主动降噪耳机 Pro', '商城订单支付', 'http://127.0.0.1:48080/notify', 39900, 0.006, 239, 10, '127.0.0.1', 1001, 1, '2026-12-07 12:00:00', '2026-12-07 10:15:00', 'P202612070001', 0, '1', '2026-12-07 10:14:00', '1', b'0', 1),
(1002, 1001, 'alipay_pc', '1002', '客制化机械键盘 87键', '商城订单支付', 'http://127.0.0.1:48080/notify', 52800, 0.006, 317, 10, '127.0.0.1', 1002, 1, '2026-12-08 16:00:00', '2026-12-08 14:22:00', 'P202612080002', 0, '1', '2026-12-08 14:20:00', '1', b'0', 1),
(1003, 1001, 'wx_lite', '1003', 'AMOLED 智能运动手环 9代', '商城订单支付', 'http://127.0.0.1:48080/notify', 24900, 0.006, 149, 10, '127.0.0.1', 1003, 1, '2026-12-09 11:00:00', '2026-12-09 09:35:00', 'P202612090003', 0, '1', '2026-12-09 09:34:00', '1', b'0', 1),
(1004, 1001, 'alipay_wap', '1004', '65W 氮化镓三口快充头 x2', '商城订单支付', 'http://127.0.0.1:48080/notify', 19800, 0.006, 119, 10, '127.0.0.1', 1004, 1, '2026-12-09 15:00:00', '2026-12-09 13:18:00', 'P202612090004', 0, '1', '2026-12-09 13:17:00', '1', b'0', 1);

-- 2.7 快递公司 & 商城交易订单 & 订单明细
-- trade_order.status: 0=待支付, 10=待发货, 20=已发货, 30=已完成
INSERT INTO trade_delivery_express (id, code, name, logo, sort, status, creator, updater, deleted, tenant_id) VALUES
(1001, 'SF', '顺丰速运', '/logo.gif', 1, 0, '1', '1', b'0', 1),
(1002, 'ZTO', '中通快递', '/logo.gif', 2, 0, '1', '1', b'0', 1),
(1003, 'YTO', '圆通速递', '/logo.gif', 3, 0, '1', '1', b'0', 1);

INSERT INTO trade_order (id, no, type, terminal, user_id, user_ip, user_remark, status, product_count, comment_status, pay_status, pay_time, finish_time, total_price, order_price, discount_price, delivery_price, adjust_price, pay_price, delivery_type, pay_order_id, pay_channel_code, logistics_id, logistics_no, delivery_time, receive_time, receiver_name, receiver_mobile, receiver_area_id, receiver_detail_address, refund_status, refund_price, coupon_id, coupon_price, use_point, point_price, give_point, refund_point, vip_price, creator, create_time, updater, deleted, tenant_id) VALUES
(1001, 'TO202612070001', 0, 10, 1001, '127.0.0.1', '请发顺丰尽快送达', 30, 1, b'1', b'1', '2026-12-07 10:15:00', '2026-12-08 18:00:00', 39900, 39900, 0, 0, 0, 39900, 1, 1001, 'wx_pub', 1001, 'SF1029384756001', '2026-12-07 15:00:00', '2026-12-08 18:00:00', '张明', '13600001001', 310115, '上海市浦东新区张江高科技园区科苑路88号', 0, 0, 0, 0, 0, 0, 39, 0, 0, '1', '2026-12-07 10:14:00', '1', b'0', 1),
(1002, 'TO202612080002', 0, 11, 1002, '127.0.0.1', '键盘和鼠标一起发', 20, 2, b'0', b'1', '2026-12-08 14:22:00', NULL, 52800, 52800, 0, 0, 0, 52800, 1, 1002, 'alipay_pc', 1001, 'SF1029384756002', '2026-12-08 17:00:00', NULL, '李莎', '13600001002', 440305, '深圳市南山区科技园南区高新南一道18号', 0, 0, 0, 0, 0, 0, 52, 0, 0, '1', '2026-12-08 14:20:00', '1', b'0', 1),
(1003, 'TO202612090003', 0, 20, 1003, '127.0.0.1', '包装好一点送人用', 10, 1, b'0', b'1', '2026-12-09 09:35:00', NULL, 24900, 24900, 0, 0, 0, 24900, 1, 1003, 'wx_lite', NULL, NULL, NULL, NULL, '王强', '13600001003', 110108, '北京市海淀区中关村软件园二期20号楼', 0, 0, 0, 0, 0, 0, 24, 0, 0, '1', '2026-12-09 09:34:00', '1', b'0', 1),
(1004, 'TO202612090004', 0, 10, 1004, '127.0.0.1', '', 10, 2, b'0', b'1', '2026-12-09 13:18:00', NULL, 19800, 19800, 0, 0, 0, 19800, 1, 1004, 'alipay_wap', NULL, NULL, NULL, NULL, '陈思', '13600001004', 330106, '浙江省杭州市西湖区文三路199号', 0, 0, 0, 0, 0, 0, 19, 0, 0, '1', '2026-12-09 13:17:00', '1', b'0', 1),
(1005, 'TO202612090005', 0, 31, 1005, '127.0.0.1', '等下班付款', 0, 1, b'0', b'0', NULL, NULL, 39900, 39900, 0, 0, 0, 39900, 1, NULL, NULL, NULL, NULL, NULL, NULL, '赵宇', '13600001005', 320102, '江苏省南京市玄武区中山路18号', 0, 0, 0, 0, 0, 0, 0, 0, 0, '1', '2026-12-09 15:10:00', '1', b'0', 1);

INSERT INTO trade_order_item (id, user_id, order_id, spu_id, spu_name, sku_id, properties, pic_url, count, comment_status, price, discount_price, delivery_price, adjust_price, pay_price, coupon_price, point_price, use_point, give_point, vip_price, after_sale_status, creator, updater, deleted, tenant_id) VALUES
(1001, 1001, 1001, 1001, '无线主动降噪耳机 Pro（星耀黑）', 1001, '[{"propertyId":1,"propertyName":"颜色","valueId":1,"valueName":"星耀黑"}]', '/logo.gif', 1, b'1', 39900, 0, 0, 0, 39900, 0, 0, 0, 39, 0, 0, '1', '1', b'0', 1),
(1002, 1002, 1002, 1002, '客制化机械键盘 87键 三模热插拔', 1002, '[{"propertyId":1,"propertyName":"轴体","valueId":2,"valueName":"烈焰红轴"}]', '/logo.gif', 1, b'0', 32900, 0, 0, 0, 32900, 0, 0, 0, 32, 0, 0, '1', '1', b'0', 1),
(1003, 1002, 1002, 1003, '超轻量化无线电竞鼠标 49g', 1003, '[{"propertyId":1,"propertyName":"颜色","valueId":3,"valueName":"冰川白"}]', '/logo.gif', 1, b'0', 19900, 0, 0, 0, 19900, 0, 0, 0, 20, 0, 0, '1', '1', b'0', 1),
(1004, 1003, 1003, 1004, 'AMOLED 智能运动手环 9代 NFC版', 1004, '[{"propertyId":1,"propertyName":"版本","valueId":4,"valueName":"午夜黑 NFC版"}]', '/logo.gif', 1, b'0', 24900, 0, 0, 0, 24900, 0, 0, 0, 24, 0, 0, '1', '1', b'0', 1),
(1005, 1004, 1004, 1005, '65W 氮化镓三口快充头 2C1A', 1005, '[{"propertyId":1,"propertyName":"颜色","valueId":5,"valueName":"月光白"}]', '/logo.gif', 2, b'0', 9900, 0, 0, 0, 19800, 0, 0, 0, 19, 0, 0, '1', '1', b'0', 1),
(1006, 1005, 1005, 1001, '无线主动降噪耳机 Pro（星耀黑）', 1001, '[{"propertyId":1,"propertyName":"颜色","valueId":1,"valueName":"星耀黑"}]', '/logo.gif', 1, b'0', 39900, 0, 0, 0, 39900, 0, 0, 0, 0, 0, 0, '1', '1', b'0', 1);

-- 2.8 商城近7天交易统计 & 商品统计（用于商城首页趋势图和排行）
INSERT INTO trade_statistics (id, time, order_create_count, order_pay_count, order_pay_price, after_sale_count, after_sale_refund_price, brokerage_settlement_price, wallet_pay_price, recharge_pay_count, recharge_pay_price, recharge_refund_count, recharge_refund_price, creator, updater, deleted, tenant_id) VALUES
(1001, '2026-12-03 00:00:00', 18, 15, 428500, 1, 19900, 0, 0, 2, 50000, 0, 0, '1', '1', b'0', 1),
(1002, '2026-12-04 00:00:00', 22, 19, 563200, 0, 0, 0, 0, 3, 80000, 0, 0, '1', '1', b'0', 1),
(1003, '2026-12-05 00:00:00', 28, 25, 742000, 1, 9900, 0, 0, 4, 120000, 0, 0, '1', '1', b'0', 1),
(1004, '2026-12-06 00:00:00', 35, 31, 896400, 2, 32900, 0, 0, 5, 150000, 0, 0, '1', '1', b'0', 1),
(1005, '2026-12-07 00:00:00', 30, 27, 785000, 1, 24900, 0, 0, 3, 90000, 0, 0, '1', '1', b'0', 1),
(1006, '2026-12-08 00:00:00', 42, 38, 1126000, 1, 19900, 0, 0, 6, 200000, 0, 0, '1', '1', b'0', 1),
(1007, '2026-12-09 00:00:00', 26, 24, 698000, 0, 0, 0, 0, 4, 110000, 0, 0, '1', '1', b'0', 1);

INSERT INTO product_statistics (id, time, spu_id, browse_count, browse_user_count, favorite_count, cart_count, order_count, order_pay_count, order_pay_price, after_sale_count, after_sale_refund_price, browse_convert_percent, creator, updater, deleted, tenant_id) VALUES
(1001, '2026-12-08', 1001, 420, 310, 48, 65, 22, 20, 798000, 0, 0, 6, '1', '1', b'0', 1),
(1002, '2026-12-08', 1002, 350, 260, 36, 48, 16, 15, 493500, 1, 32900, 5, '1', '1', b'0', 1),
(1003, '2026-12-08', 1003, 390, 290, 42, 55, 25, 22, 437800, 0, 0, 7, '1', '1', b'0', 1),
(1004, '2026-12-08', 1004, 210, 160, 20, 28, 12, 10, 249000, 0, 0, 6, '1', '1', b'0', 1),
(1005, '2026-12-08', 1005, 510, 380, 60, 88, 40, 36, 356400, 0, 0, 9, '1', '1', b'0', 1);
