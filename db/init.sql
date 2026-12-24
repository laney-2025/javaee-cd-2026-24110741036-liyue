-- 校园二手交易平台 建库脚本与初始化数据
-- 姓名：李悦  学号：24110741036
-- MySQL 8.0.46, utf8mb4, 挂载到 MySQL 容器自动执行
-- 口令以 MD5(明文 + salt) 加盐哈希存储，测试明文为 123456

CREATE DATABASE IF NOT EXISTS campus_market DEFAULT CHARSET utf8mb4;
USE campus_market;

CREATE TABLE IF NOT EXISTS t_user (
  id          BIGINT PRIMARY KEY AUTO_INCREMENT,
  username    VARCHAR(50)  NOT NULL UNIQUE COMMENT '用户名',
  password    VARCHAR(100) NOT NULL COMMENT 'MD5(明文+salt) 加盐哈希口令',
  salt        VARCHAR(50)  NOT NULL DEFAULT 'campus-market-2026-salt' COMMENT '口令盐值',
  create_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS t_goods (
  id          BIGINT PRIMARY KEY AUTO_INCREMENT,
  goods_name  VARCHAR(100) NOT NULL COMMENT '商品名称',
  price       DECIMAL(10,2) NOT NULL COMMENT '价格',
  category    VARCHAR(30)  NOT NULL COMMENT '分类',
  description VARCHAR(255) DEFAULT NULL COMMENT '商品描述',
  seller_id   BIGINT       NOT NULL DEFAULT 1 COMMENT '发布者',
  status      VARCHAR(10)  NOT NULL DEFAULT 'ON_SALE' COMMENT '在售/已售',
  create_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT chk_status CHECK (status IN ('ON_SALE', 'SOLD'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS t_order (
  id          BIGINT PRIMARY KEY AUTO_INCREMENT,
  buyer_id    BIGINT       NOT NULL COMMENT '买家',
  goods_id    BIGINT       NOT NULL COMMENT '商品',
  price       DECIMAL(10,2) NOT NULL COMMENT '成交价',
  create_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- MD5('123456' + 'campus-market-2026-salt') = 86ae040c06f50198bcec1004cf673de5
INSERT INTO t_user(username, password, salt) VALUES
 ('seller', '86ae040c06f50198bcec1004cf673de5', 'campus-market-2026-salt'),
 ('buyer',  '86ae040c06f50198bcec1004cf673de5', 'campus-market-2026-salt');

INSERT INTO t_goods(goods_name, price, category, description, seller_id, status) VALUES
 ('九成新高等数学教材', 25.00, '教材', '考研网课，无笔记', 1, 'ON_SALE'),
 ('闲置充电宝', 60.00, '数码', '10000mAh，可充电', 1, 'ON_SALE'),
 ('宿舍小台灯', 35.50, '生活用品', 'LED护眼，可充电', 1, 'ON_SALE'),
 ('英语四级真题集', 18.00, '教材', '2023-2025真题', 2, 'ON_SALE');
