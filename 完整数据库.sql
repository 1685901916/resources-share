-- ================================================
-- 完整数据库 - 第一次搭建直接导入
-- ================================================
-- MySQL dump 10.13  Distrib 5.7.26, for Win64 (x86_64)
-- 包含所有最新功能字段
-- ================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET UNIQUE_CHECKS = 0;

-- ----------------------------
-- Table structure for homepage_settings
-- ----------------------------
DROP TABLE IF EXISTS `homepage_settings`;
CREATE TABLE `homepage_settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(50) NOT NULL COMMENT '设置键名',
  `setting_value` text COMMENT '设置值',
  `setting_description` varchar(255) DEFAULT NULL COMMENT '设置描述',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_setting_key` (`setting_key`)
) ENGINE=MyISAM AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COMMENT='主页设置表';

-- ----------------------------
-- Records of homepage_settings
-- ----------------------------
INSERT INTO `homepage_settings` (`setting_key`, `setting_value`, `setting_description`) VALUES
('homepage_enabled','0','是否开启主页预览模式'),
('navbar_enabled','0','是否开启导航栏'),
('enable_side_nav','1','是否开启右侧悬浮导航栏'),
('side_nav_pc','1','电脑端显示悬浮导航'),
('side_nav_mobile','1','手机端显示悬浮导航'),
('site_title','资源分享站','网站标题'),
('site_subtitle','精品资源，免费分享','网站副标题'),
('announcement_enabled','1','是否显示公告'),
('announcement_content','欢迎访问本站！这里有最新最全的网盘资源分享。','公告内容'),
('contact_qq','155215141','联系方式'),
('contact_email','','联系邮箱'),
('records_per_page','12','每页显示记录数'),
('show_create_time','1','是否显示创建时间'),
('show_platform_tag','1','是否显示网盘标签'),
('display_layout','single','显示布局：single单排/double双排'),
('theme_color','#667eea','主题色'),
('background_style','gradient','背景样式'),
('xunlei_promo_enabled','0','是否开启迅雷推广'),
('xunlei_promo_keyword','AI领航局','迅雷推广口令'),
('xunlei_download_url','https://x.xunlei.com/','迅雷下载链接');

-- ----------------------------
-- Table structure for homepage_stats
-- ----------------------------
DROP TABLE IF EXISTS `homepage_stats`;
CREATE TABLE `homepage_stats` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `visit_date` date NOT NULL,
  `visit_count` int(11) DEFAULT '1',
  `unique_visitors` int(11) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_date` (`visit_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='主页访问统计表';

-- ----------------------------
-- Table structure for link_records
-- ----------------------------
DROP TABLE IF EXISTS `link_records`;
CREATE TABLE `link_records` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `custom_name` varchar(255) DEFAULT NULL COMMENT '自定义链接名称',
  `original_url` text NOT NULL COMMENT '原始网盘链接',
  `share_url` text NOT NULL COMMENT '生成的分享链接',
  `custom_short_url` varchar(191) DEFAULT NULL COMMENT '自定义短链接',
  `preview_image` text COMMENT '预览配图URL',
  `platform_type` varchar(20) DEFAULT 'other' COMMENT '网盘类型：baidu/uc/quark/xunlei/123/lanzou/other',
  `encrypted_code` varchar(100) NOT NULL COMMENT '加密码',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `show_on_homepage` tinyint(1) DEFAULT '1' COMMENT '是否在主页显示',
  `is_pinned` tinyint(1) DEFAULT '0' COMMENT '是否置顶 0-否 1-是',
  `sort_weight` int(11) DEFAULT '0' COMMENT '排序权重，数字越大越靠前',
  `click_count` int(11) DEFAULT '0' COMMENT '总点击次数',
  `today_clicks` int(11) DEFAULT '0' COMMENT '今日点击次数',
  `last_click_date` date DEFAULT NULL COMMENT '最后点击日期',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_custom_short_url` (`custom_short_url`),
  KEY `encrypted_code` (`encrypted_code`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='链接记录表';

-- ----------------------------
-- Table structure for link_status
-- ----------------------------
DROP TABLE IF EXISTS `link_status`;
CREATE TABLE `link_status` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `encrypted_code` varchar(100) NOT NULL COMMENT '对应的加密码',
  `submit_bing` tinyint(1) DEFAULT '0' COMMENT 'Bing提交状态 0-未提交 1-已提交',
  `submit_google` tinyint(1) DEFAULT '0' COMMENT 'Google提交状态 0-未提交 1-已提交',
  `submit_baidu` tinyint(1) DEFAULT '0' COMMENT 'Baidu提交状态 0-未提交 1-已提交',
  `is_valid` tinyint(1) DEFAULT '1' COMMENT '链接是否有效 0-无效 1-有效',
  `check_time` datetime DEFAULT NULL COMMENT '最后检测时间',
  `submit_time` datetime DEFAULT NULL COMMENT '提交搜索引擎时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_code` (`encrypted_code`),
  KEY `encrypted_code` (`encrypted_code`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='链接状态表';

-- ----------------------------
-- Table structure for navbar_items
-- ----------------------------
DROP TABLE IF EXISTS `navbar_items`;
CREATE TABLE `navbar_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL COMMENT '导航名称',
  `icon` varchar(50) DEFAULT 'fa-folder' COMMENT '图标类名',
  `icon_color` varchar(20) DEFAULT '#667eea' COMMENT '图标颜色',
  `sort_weight` int(11) DEFAULT '0' COMMENT '排序权重，数字越大越靠前',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='导航栏项目表';

-- ----------------------------
-- Table structure for navbar_resources
-- ----------------------------
DROP TABLE IF EXISTS `navbar_resources`;
CREATE TABLE `navbar_resources` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `navbar_id` int(11) NOT NULL COMMENT '导航项目ID',
  `resource_id` int(11) NOT NULL COMMENT '资源ID (link_records.id)',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_navbar_resource` (`navbar_id`,`resource_id`),
  KEY `idx_navbar_id` (`navbar_id`),
  KEY `idx_resource_id` (`resource_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='导航栏资源关联表';

-- ----------------------------
-- Table structure for settings
-- ----------------------------
DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL COMMENT '设置名称',
  `value` text NOT NULL COMMENT '设置值',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COMMENT='系统设置表';

INSERT INTO `settings` (`name`, `value`) VALUES ('bing_api_key',''),('baidu_token','');

SET FOREIGN_KEY_CHECKS = 1;
SET UNIQUE_CHECKS = 1;

-- ================================================
-- 导入完成！
-- ================================================
-- 1. 修改 config.php 中的数据库连接信息
-- 2. 访问后台：域名/shencheng.html
-- 3. 默认账号：admin  密码：admin888
-- ================================================
