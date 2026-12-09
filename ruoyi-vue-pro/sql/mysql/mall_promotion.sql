CREATE TABLE IF NOT EXISTS `market_activity`
(
    `id`                    bigint(20)  NOT NULL AUTO_INCREMENT,
    `title`                 varchar(50) NOT NULL,
    `activity_type`         tinyint(4)  NOT NULL,
    `status`                tinyint(4)  NOT NULL,
    `start_time`            datetime    NOT NULL,
    `end_time`              datetime    NOT NULL,
    `invalid_time`          datetime,
    `delete_time`           datetime,
    `time_limited_discount` varchar(2000),
    `full_privilege`        varchar(2000),
    `creator`               varchar(64)          DEFAULT '',
    `create_time`           datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`               varchar(64)          DEFAULT '',
    `update_time`           datetime    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`               bit         NOT NULL DEFAULT FALSE,
    `tenant_id`             bigint(20)  NOT NULL,
    PRIMARY KEY (`id`)
) COMMENT '促销活动';

CREATE TABLE IF NOT EXISTS `promotion_coupon_template`
(
    `id`                   bigint   NOT NULL AUTO_INCREMENT,
    `name`                 varchar(255)  NOT NULL,
    `description`          varchar(255),
    `status`               int      NOT NULL,
    `total_count`          int      NOT NULL,
    `take_limit_count`     int      NOT NULL,
    `take_type`            int      NOT NULL,
    `use_price`            int      NOT NULL,
    `product_scope`        int      NOT NULL,
    `product_scope_values` varchar(255),
    `validity_type`        int      NOT NULL,
    `valid_start_time`     datetime,
    `valid_end_time`       datetime,
    `fixed_start_term`     int,
    `fixed_end_term`       int,
    `discount_type`        int      NOT NULL,
    `discount_percent`     int,
    `discount_price`       int,
    `discount_limit_price` int,
    `take_count`           int      NOT NULL DEFAULT 0,
    `use_count`            int      NOT NULL DEFAULT 0,
    `creator`              varchar(255)           DEFAULT '',
    `create_time`          datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`              varchar(255)           DEFAULT '',
    `update_time`          datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`              bit      NOT NULL DEFAULT FALSE,
    PRIMARY KEY (`id`)
) COMMENT '优惠劵模板';

CREATE TABLE IF NOT EXISTS `promotion_coupon`
(
    `id`                   bigint   NOT NULL AUTO_INCREMENT,
    `template_id`          bigint   NOT NULL,
    `name`                 varchar(255)  NOT NULL,
    `status`               int      NOT NULL,
    `user_id`              bigint   NOT NULL,
    `take_type`            int      NOT NULL,
    `use_price`            int      NOT NULL,
    `valid_start_time`     datetime NOT NULL,
    `valid_end_time`       datetime NOT NULL,
    `product_scope`        int      NOT NULL,
    `product_scope_values` varchar(255),
    `discount_type`        int      NOT NULL,
    `discount_percent`     int,
    `discount_price`       int,
    `discount_limit_price` int,
    `use_order_id`         bigint,
    `use_time`             datetime,
    `creator`              varchar(255)           DEFAULT '',
    `create_time`          datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`              varchar(255)           DEFAULT '',
    `update_time`          datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`              bit      NOT NULL DEFAULT FALSE,
    PRIMARY KEY (`id`)
) COMMENT '优惠劵';

CREATE TABLE IF NOT EXISTS `promotion_reward_activity`
(
    `id`              bigint   NOT NULL AUTO_INCREMENT,
    `name`            varchar(255)  NOT NULL,
    `status`          int      NOT NULL,
    `start_time`      datetime NOT NULL,
    `end_time`        datetime NOT NULL,
    `remark`          varchar(255),
    `condition_type`  int      NOT NULL,
    `product_scope`   int      NOT NULL,
    `product_spu_ids` varchar(255),
    `rules`           varchar(255),
    `creator`         varchar(255)           DEFAULT '',
    `create_time`     datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`         varchar(255)           DEFAULT '',
    `update_time`     datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`         bit      NOT NULL DEFAULT FALSE,
    PRIMARY KEY (`id`)
) COMMENT '满减送活动';

CREATE TABLE IF NOT EXISTS `promotion_discount_activity`
(
    `id`          bigint   NOT NULL AUTO_INCREMENT,
    `name`        varchar(255)  NOT NULL,
    `status`      int      NOT NULL,
    `start_time`  datetime NOT NULL,
    `end_time`    datetime NOT NULL,
    `remark`      varchar(255),
    `creator`     varchar(255)           DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`     varchar(255)           DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`     bit      NOT NULL DEFAULT FALSE,
    PRIMARY KEY (`id`)
) COMMENT '限时折扣活动';

CREATE TABLE IF NOT EXISTS `promotion_discount_product`
(
    `id`                  bigint   NOT NULL AUTO_INCREMENT,
    `activity_id`         bigint   NOT NULL,
    `spu_id`              bigint   NOT NULL,
    `sku_id`              bigint   NOT NULL,
    `discount_type`       int      NOT NULL,
    `discount_percent`    int,
    `discount_price`      int,
    `activity_name`       varchar(255)  NOT NULL,
    `activity_status`     int      NOT NULL,
    `activity_start_time` datetime NOT NULL,
    `activity_end_time`   datetime NOT NULL,
    `creator`             varchar(255)           DEFAULT '',
    `create_time`         datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`             varchar(255)           DEFAULT '',
    `update_time`         datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`             bit      NOT NULL DEFAULT FALSE,
    PRIMARY KEY (`id`)
) COMMENT '限时折扣商品';

CREATE TABLE IF NOT EXISTS `promotion_seckill_activity`
(
    `id`                 bigint   NOT NULL AUTO_INCREMENT,
    `spu_id`             bigint   NOT NULL,
    `name`               varchar(255)  NOT NULL,
    `status`             int      NOT NULL,
    `remark`             varchar(255),
    `start_time`         varchar(255)  NOT NULL,
    `end_time`           varchar(255)  NOT NULL,
    `sort`               int      NOT NULL,
    `config_ids`         varchar(255)  NOT NULL,
    `order_count`        int      NOT NULL,
    `user_count`         int      NOT NULL,
    `total_price`        int      NOT NULL,
    `total_limit_count`  int,
    `single_limit_count` int,
    `stock`              int,
    `total_stock`        int,
    `creator`            varchar(255)           DEFAULT '',
    `create_time`        datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`            varchar(255)           DEFAULT '',
    `update_time`        datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`            bit      NOT NULL DEFAULT FALSE,
    `tenant_id`          bigint   NOT NULL,
    PRIMARY KEY (`id`)
) COMMENT '秒杀活动';

CREATE TABLE IF NOT EXISTS `promotion_seckill_config`
(
    `id`          bigint   NOT NULL AUTO_INCREMENT,
    `name`        varchar(255)  NOT NULL,
    `start_time`  varchar(255)  NOT NULL,
    `end_time`    varchar(255)  NOT NULL,
    `pic_url`     varchar(255)  NOT NULL,
    `status`      int      NOT NULL,
    `creator`     varchar(255)           DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`     varchar(255)           DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`     bit      NOT NULL DEFAULT FALSE,
    `tenant_id`   bigint   NOT NULL,
    PRIMARY KEY (`id`)
) COMMENT '秒杀时段配置';

CREATE TABLE IF NOT EXISTS `promotion_combination_activity`
(
    `id`                 bigint   NOT NULL AUTO_INCREMENT,
    `name`               varchar(255)  NOT NULL,
    `spu_id`             bigint,
    `total_limit_count`  int      NOT NULL,
    `single_limit_count` int      NOT NULL,
    `start_time`         varchar(255)  NOT NULL,
    `end_time`           varchar(255)  NOT NULL,
    `user_size`          int      NOT NULL,
    `total_num`          int      NOT NULL,
    `success_num`        int      NOT NULL,
    `order_user_count`   int      NOT NULL,
    `virtual_group`      int      NOT NULL,
    `status`             int      NOT NULL,
    `limit_duration`     int      NOT NULL,
    `creator`            varchar(255)           DEFAULT '',
    `create_time`        datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`            varchar(255)           DEFAULT '',
    `update_time`        datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`            bit      NOT NULL DEFAULT FALSE,
    `tenant_id`          bigint   NOT NULL,
    PRIMARY KEY (`id`)
) COMMENT '拼团活动';

CREATE TABLE IF NOT EXISTS `promotion_combination_record`
(
    `id`                bigint   NOT NULL AUTO_INCREMENT,
    `activity_id`       bigint   NOT NULL,
    `combination_price` int      NOT NULL,
    `spu_id`            bigint   NOT NULL,
    `spu_name`          varchar(255)  NOT NULL,
    `pic_url`           varchar(255),
    `sku_id`            bigint   NOT NULL,
    `count`             int      NOT NULL,
    `user_id`           bigint   NOT NULL,
    `nickname`          varchar(255),
    `avatar`            varchar(255),
    `head_id`           bigint   NOT NULL,
    `status`            int      NOT NULL,
    `order_id`          bigint   NOT NULL,
    `user_size`         int      NOT NULL,
    `user_count`        int      NOT NULL,
    `virtual_group`     bit      NOT NULL,
    `expire_time`       datetime,
    `start_time`        datetime,
    `end_time`          datetime,
    `creator`           varchar(255)           DEFAULT '',
    `create_time`       datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`           varchar(255)           DEFAULT '',
    `update_time`       datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`           bit      NOT NULL DEFAULT FALSE,
    PRIMARY KEY (`id`)
) COMMENT '拼团记录';

CREATE TABLE IF NOT EXISTS `promotion_article_category`
(
    `id`          bigint   NOT NULL AUTO_INCREMENT,
    `name`        varchar(255)  NOT NULL,
    `pic_url`     varchar(255),
    `status`      int      NOT NULL,
    `sort`        int      NOT NULL,
    `creator`     varchar(255)           DEFAULT '',
    `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`     varchar(255)           DEFAULT '',
    `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`     bit      NOT NULL DEFAULT FALSE,
    `tenant_id`   bigint   NOT NULL,
    PRIMARY KEY (`id`)
) COMMENT '文章分类表';

CREATE TABLE IF NOT EXISTS `promotion_article`
(
    `id`               bigint   NOT NULL AUTO_INCREMENT,
    `category_id`      bigint   NOT NULL,
    `title`            varchar(255)  NOT NULL,
    `author`           varchar(255),
    `pic_url`          varchar(255)  NOT NULL,
    `introduction`     varchar(255),
    `browse_count`     varchar(255),
    `sort`             int      NOT NULL,
    `status`           int      NOT NULL,
    `spu_id`           bigint   NOT NULL,
    `recommend_hot`    bit      NOT NULL,
    `recommend_banner` bit      NOT NULL,
    `content`          varchar(255)  NOT NULL,
    `creator`          varchar(255)           DEFAULT '',
    `create_time`      datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`          varchar(255)           DEFAULT '',
    `update_time`      datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`          bit      NOT NULL DEFAULT FALSE,
    `tenant_id`        bigint   NOT NULL,
    PRIMARY KEY (`id`)
) COMMENT '文章管理表';

CREATE TABLE IF NOT EXISTS `promotion_diy_template`
(
    `id`                 bigint   NOT NULL AUTO_INCREMENT,
    `name`               varchar(255)  NOT NULL,
    `used`               bit      NOT NULL DEFAULT FALSE,
    `used_time`          datetime,
    `remark`             varchar(255),
    `preview_pic_urls`   varchar(255),
    `property`           varchar(255)  NOT NULL,
    `creator`            varchar(255)           DEFAULT '',
    `create_time`        datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`            varchar(255)           DEFAULT '',
    `update_time`        datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`            bit      NOT NULL DEFAULT FALSE,
    `tenant_id`          bigint   NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) COMMENT '装修模板';
CREATE TABLE IF NOT EXISTS `promotion_diy_page`
(
    `id`                 bigint   NOT NULL AUTO_INCREMENT,
    `template_id`        bigint,
    `name`               varchar(255)  NOT NULL,
    `remark`             varchar(255),
    `preview_pic_urls`   varchar(255),
    `property`           varchar(255),
    `creator`            varchar(255)           DEFAULT '',
    `create_time`        datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updater`            varchar(255)           DEFAULT '',
    `update_time`        datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `deleted`            bit      NOT NULL DEFAULT FALSE,
    `tenant_id`          bigint   NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`)
) COMMENT '装修页面';
