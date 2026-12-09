-- Auto-generated patch for missing Mall/Member/Pay tables and tenant_id columns

CREATE TABLE IF NOT EXISTS `product_favorite` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NULL DEFAULT NULL,
    `spu_id` bigint NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `product_browse_history` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `spu_id` bigint NULL DEFAULT NULL,
    `user_id` bigint NULL DEFAULT NULL,
    `user_deleted` bit(1) NULL DEFAULT b'0',
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `promotion_banner` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `title` varchar(512) NULL DEFAULT NULL,
    `url` text NULL,
    `pic_url` text NULL,
    `sort` int NULL DEFAULT NULL,
    `status` int NULL DEFAULT NULL,
    `position` int NULL DEFAULT NULL,
    `memo` varchar(512) NULL DEFAULT NULL,
    `browse_count` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `promotion_bargain_activity` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(512) NULL DEFAULT NULL,
    `start_time` datetime NULL DEFAULT NULL,
    `end_time` datetime NULL DEFAULT NULL,
    `status` int NULL DEFAULT NULL,
    `spu_id` bigint NULL DEFAULT NULL,
    `sku_id` bigint NULL DEFAULT NULL,
    `bargain_first_price` int NULL DEFAULT NULL,
    `bargain_min_price` int NULL DEFAULT NULL,
    `stock` int NULL DEFAULT NULL,
    `total_stock` int NULL DEFAULT NULL,
    `help_max_count` int NULL DEFAULT NULL,
    `bargain_count` int NULL DEFAULT NULL,
    `total_limit_count` int NULL DEFAULT NULL,
    `random_min_price` int NULL DEFAULT NULL,
    `random_max_price` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `promotion_bargain_help` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `activity_id` bigint NULL DEFAULT NULL,
    `record_id` bigint NULL DEFAULT NULL,
    `user_id` bigint NULL DEFAULT NULL,
    `reduce_price` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `promotion_bargain_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NULL DEFAULT NULL,
    `activity_id` bigint NULL DEFAULT NULL,
    `spu_id` bigint NULL DEFAULT NULL,
    `sku_id` bigint NULL DEFAULT NULL,
    `bargain_first_price` int NULL DEFAULT NULL,
    `bargain_price` int NULL DEFAULT NULL,
    `status` int NULL DEFAULT NULL,
    `end_time` datetime NULL DEFAULT NULL,
    `order_id` bigint NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `promotion_combination_product` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `activity_id` bigint NULL DEFAULT NULL,
    `spu_id` bigint NULL DEFAULT NULL,
    `sku_id` bigint NULL DEFAULT NULL,
    `combination_price` int NULL DEFAULT NULL,
    `activity_status` int NULL DEFAULT NULL,
    `activity_start_time` datetime NULL DEFAULT NULL,
    `activity_end_time` datetime NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `promotion_combination_record` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `promotion_coupon` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `promotion_coupon_template` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `promotion_discount_activity` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `promotion_discount_product` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

CREATE TABLE IF NOT EXISTS `promotion_kefu_conversation` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NULL DEFAULT NULL,
    `last_message_time` datetime NULL DEFAULT NULL,
    `last_message_content` text NULL,
    `last_message_content_type` int NULL DEFAULT NULL,
    `admin_pinned` bit(1) NULL DEFAULT b'0',
    `user_deleted` bit(1) NULL DEFAULT b'0',
    `admin_deleted` bit(1) NULL DEFAULT b'0',
    `admin_unread_message_count` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `promotion_kefu_message` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `conversation_id` bigint NULL DEFAULT NULL,
    `sender_id` bigint NULL DEFAULT NULL,
    `sender_type` int NULL DEFAULT NULL,
    `receiver_id` bigint NULL DEFAULT NULL,
    `receiver_type` int NULL DEFAULT NULL,
    `content_type` int NULL DEFAULT NULL,
    `content` text NULL,
    `read_status` bit(1) NULL DEFAULT b'0',
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `promotion_point_activity` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `spu_id` bigint NULL DEFAULT NULL,
    `status` int NULL DEFAULT NULL,
    `remark` text NULL,
    `sort` int NULL DEFAULT NULL,
    `stock` int NULL DEFAULT NULL,
    `total_stock` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `promotion_point_product` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `activity_id` bigint NULL DEFAULT NULL,
    `spu_id` bigint NULL DEFAULT NULL,
    `sku_id` bigint NULL DEFAULT NULL,
    `count` int NULL DEFAULT NULL,
    `point` int NULL DEFAULT NULL,
    `price` int NULL DEFAULT NULL,
    `stock` int NULL DEFAULT NULL,
    `activity_status` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `promotion_reward_activity` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

CREATE TABLE IF NOT EXISTS `promotion_seckill_product` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `activity_id` bigint NULL DEFAULT NULL,
    `config_ids` text NULL,
    `spu_id` bigint NULL DEFAULT NULL,
    `sku_id` bigint NULL DEFAULT NULL,
    `seckill_price` int NULL DEFAULT NULL,
    `stock` int NULL DEFAULT NULL,
    `activity_status` int NULL DEFAULT NULL,
    `activity_start_time` datetime NULL DEFAULT NULL,
    `activity_end_time` datetime NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `product_statistics` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `time` date NULL DEFAULT NULL,
    `spu_id` bigint NULL DEFAULT NULL,
    `browse_count` int NULL DEFAULT NULL,
    `browse_user_count` int NULL DEFAULT NULL,
    `favorite_count` int NULL DEFAULT NULL,
    `cart_count` int NULL DEFAULT NULL,
    `order_count` int NULL DEFAULT NULL,
    `order_pay_count` int NULL DEFAULT NULL,
    `order_pay_price` int NULL DEFAULT NULL,
    `after_sale_count` int NULL DEFAULT NULL,
    `after_sale_refund_price` int NULL DEFAULT NULL,
    `browse_convert_percent` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `trade_statistics` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `time` datetime NULL DEFAULT NULL,
    `order_create_count` int NULL DEFAULT NULL,
    `order_pay_count` int NULL DEFAULT NULL,
    `order_pay_price` int NULL DEFAULT NULL,
    `after_sale_count` int NULL DEFAULT NULL,
    `after_sale_refund_price` int NULL DEFAULT NULL,
    `brokerage_settlement_price` int NULL DEFAULT NULL,
    `wallet_pay_price` int NULL DEFAULT NULL,
    `recharge_pay_count` int NULL DEFAULT NULL,
    `recharge_pay_price` int NULL DEFAULT NULL,
    `recharge_refund_count` int NULL DEFAULT NULL,
    `recharge_refund_price` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `trade_after_sale` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `trade_after_sale_log` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `trade_cart` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

CREATE TABLE IF NOT EXISTS `trade_config` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `after_sale_refund_reasons` text NULL,
    `after_sale_return_reasons` text NULL,
    `delivery_express_free_enabled` bit(1) NULL DEFAULT b'0',
    `delivery_express_free_price` int NULL DEFAULT NULL,
    `delivery_pick_up_enabled` bit(1) NULL DEFAULT b'0',
    `brokerage_enabled` bit(1) NULL DEFAULT b'0',
    `brokerage_enabled_condition` int NULL DEFAULT NULL,
    `brokerage_bind_mode` int NULL DEFAULT NULL,
    `brokerage_poster_urls` text NULL,
    `brokerage_first_percent` int NULL DEFAULT NULL,
    `brokerage_second_percent` int NULL DEFAULT NULL,
    `brokerage_withdraw_min_price` int NULL DEFAULT NULL,
    `brokerage_withdraw_fee_percent` int NULL DEFAULT NULL,
    `brokerage_frozen_days` int NULL DEFAULT NULL,
    `brokerage_withdraw_types` text NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `trade_delivery_express` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

CREATE TABLE IF NOT EXISTS `trade_delivery_express_template_charge` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `template_id` bigint NULL DEFAULT NULL,
    `area_ids` text NULL,
    `charge_mode` int NULL DEFAULT NULL,
    `start_count` double NULL DEFAULT NULL,
    `start_price` int NULL DEFAULT NULL,
    `extra_count` double NULL DEFAULT NULL,
    `extra_price` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `trade_delivery_express_template` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(512) NULL DEFAULT NULL,
    `charge_mode` int NULL DEFAULT NULL,
    `sort` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `trade_delivery_express_template_free` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `template_id` bigint NULL DEFAULT NULL,
    `area_ids` text NULL,
    `free_price` int NULL DEFAULT NULL,
    `free_count` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `trade_delivery_pick_up_store` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(512) NULL DEFAULT NULL,
    `introduction` varchar(512) NULL DEFAULT NULL,
    `phone` varchar(512) NULL DEFAULT NULL,
    `area_id` int NULL DEFAULT NULL,
    `detail_address` text NULL,
    `logo` varchar(512) NULL DEFAULT NULL,
    `opening_time` time NULL DEFAULT NULL,
    `closing_time` time NULL DEFAULT NULL,
    `latitude` double NULL DEFAULT NULL,
    `longitude` double NULL DEFAULT NULL,
    `verify_user_ids` text NULL,
    `status` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `trade_order` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `trade_order_item` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

CREATE TABLE IF NOT EXISTS `trade_order_log` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NULL DEFAULT NULL,
    `user_type` int NULL DEFAULT NULL,
    `order_id` bigint NULL DEFAULT NULL,
    `before_status` int NULL DEFAULT NULL,
    `after_status` int NULL DEFAULT NULL,
    `operate_type` int NULL DEFAULT NULL,
    `content` text NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `member_address` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

CREATE TABLE IF NOT EXISTS `member_config` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `point_trade_deduct_enable` bit(1) NULL DEFAULT b'0',
    `point_trade_deduct_unit_price` int NULL DEFAULT NULL,
    `point_trade_deduct_max_price` int NULL DEFAULT NULL,
    `point_trade_give_point` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `member_experience_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NULL DEFAULT NULL,
    `biz_type` int NULL DEFAULT NULL,
    `biz_id` varchar(512) NULL DEFAULT NULL,
    `title` varchar(512) NULL DEFAULT NULL,
    `description` text NULL,
    `experience` int NULL DEFAULT NULL,
    `total_experience` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `member_level_record` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NULL DEFAULT NULL,
    `level_id` bigint NULL DEFAULT NULL,
    `level` int NULL DEFAULT NULL,
    `discount_percent` int NULL DEFAULT NULL,
    `experience` int NULL DEFAULT NULL,
    `user_experience` int NULL DEFAULT NULL,
    `remark` text NULL,
    `description` text NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `pay_app` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

CREATE TABLE IF NOT EXISTS `pay_demo_order` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `user_id` bigint NULL DEFAULT NULL,
    `spu_id` bigint NULL DEFAULT NULL,
    `spu_name` varchar(512) NULL DEFAULT NULL,
    `price` int NULL DEFAULT NULL,
    `pay_status` bit(1) NULL DEFAULT b'0',
    `pay_order_id` bigint NULL DEFAULT NULL,
    `pay_time` datetime NULL DEFAULT NULL,
    `pay_channel_code` varchar(512) NULL DEFAULT NULL,
    `pay_refund_id` bigint NULL DEFAULT NULL,
    `refund_price` int NULL DEFAULT NULL,
    `refund_time` datetime NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `pay_demo_withdraw` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `subject` varchar(512) NULL DEFAULT NULL,
    `price` int NULL DEFAULT NULL,
    `user_account` varchar(512) NULL DEFAULT NULL,
    `user_name` varchar(512) NULL DEFAULT NULL,
    `type` int NULL DEFAULT NULL,
    `status` int NULL DEFAULT NULL,
    `pay_transfer_id` bigint NULL DEFAULT NULL,
    `transfer_channel_code` varchar(512) NULL DEFAULT NULL,
    `transfer_time` datetime NULL DEFAULT NULL,
    `transfer_error_msg` varchar(512) NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `pay_notify_log` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `pay_order` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `pay_order_extension` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `pay_refund` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `pay_transfer` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

ALTER TABLE `pay_wallet` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;

CREATE TABLE IF NOT EXISTS `pay_wallet_recharge` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `wallet_id` bigint NULL DEFAULT NULL,
    `total_price` int NULL DEFAULT NULL,
    `pay_price` int NULL DEFAULT NULL,
    `bonus_price` int NULL DEFAULT NULL,
    `package_id` bigint NULL DEFAULT NULL,
    `pay_status` bit(1) NULL DEFAULT b'0',
    `pay_order_id` bigint NULL DEFAULT NULL,
    `pay_channel_code` varchar(512) NULL DEFAULT NULL,
    `pay_time` datetime NULL DEFAULT NULL,
    `pay_refund_id` bigint NULL DEFAULT NULL,
    `refund_total_price` int NULL DEFAULT NULL,
    `refund_pay_price` int NULL DEFAULT NULL,
    `refund_bonus_price` int NULL DEFAULT NULL,
    `refund_time` datetime NULL DEFAULT NULL,
    `refund_status` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `pay_wallet_recharge_package` (
    `id` bigint NOT NULL AUTO_INCREMENT,
    `name` varchar(512) NULL DEFAULT NULL,
    `pay_price` int NULL DEFAULT NULL,
    `bonus_price` int NULL DEFAULT NULL,
    `status` int NULL DEFAULT NULL,
    `creator` varchar(64) NULL DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater` varchar(64) NULL DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted` bit(1) NOT NULL DEFAULT b'0',
    `tenant_id` bigint NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `pay_wallet_transaction` ADD COLUMN `tenant_id` bigint NOT NULL DEFAULT 0;
