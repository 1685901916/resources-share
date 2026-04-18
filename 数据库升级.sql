-- ================================================
-- 数据库升级脚本 - 适用于已有数据的旧版用户
-- ================================================
-- 只会添加缺失的字段和设置，不会覆盖已有数据
-- 请确保在导入前备份数据库！
-- ================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET UNIQUE_CHECKS = 0;

-- ================================================
-- 1. 升级 homepage_settings 表
-- ================================================

-- 添加缺失的设置项（IGNORE避免重复插入错误）
INSERT IGNORE INTO `homepage_settings` (`setting_key`, `setting_value`, `setting_description`) VALUES
('records_per_page', '12', '每页显示记录数'),
('enable_side_nav', '1', '是否开启右侧悬浮导航栏'),
('side_nav_pc', '1', '电脑端显示悬浮导航'),
('side_nav_mobile', '1', '手机端显示悬浮导航'),
('show_platform_tag', '1', '是否显示网盘标签'),
('display_layout', 'single', '显示布局：single单排/double双排'),
('xunlei_promo_enabled', '0', '是否开启迅雷推广'),
('xunlei_promo_keyword', 'AI领航局', '迅雷推广口令'),
('xunlei_download_url', 'https://x.xunlei.com/', '迅雷下载链接');

-- ================================================
-- 2. 升级 link_records 表（添加 platform_type 字段）
-- ================================================

-- 检查并添加 platform_type 字段
SET @column_exists = 0;
SELECT COUNT(*) INTO @column_exists FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'link_records' AND COLUMN_NAME = 'platform_type';
SET @sql = IF(@column_exists = 0, 
    'ALTER TABLE `link_records` ADD COLUMN `platform_type` varchar(20) DEFAULT ''other'' COMMENT ''网盘类型：baidu/uc/quark/xunlei/123/lanzou/other'' AFTER `preview_image`',
    'SELECT ''platform_type column already exists, skipping''');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- ================================================
-- 3. 升级 navbar_items 表（添加图标相关字段）
-- ================================================

-- 检查并添加 icon 字段
SET @column_exists = 0;
SELECT COUNT(*) INTO @column_exists FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'navbar_items' AND COLUMN_NAME = 'icon';
SET @sql = IF(@column_exists = 0, 
    'ALTER TABLE `navbar_items` ADD COLUMN `icon` varchar(50) DEFAULT ''fa-folder'' COMMENT ''图标类名'' AFTER `name`',
    'SELECT ''icon column already exists, skipping''');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 检查并添加 icon_color 字段
SET @column_exists = 0;
SELECT COUNT(*) INTO @column_exists FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'navbar_items' AND COLUMN_NAME = 'icon_color';
SET @sql = IF(@column_exists = 0, 
    'ALTER TABLE `navbar_items` ADD COLUMN `icon_color` varchar(20) DEFAULT ''#667eea'' COMMENT ''图标颜色'' AFTER `icon`',
    'SELECT ''icon_color column already exists, skipping''');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET FOREIGN_KEY_CHECKS = 1;
SET UNIQUE_CHECKS = 1;

-- ================================================
-- 升级完成！
-- ================================================
-- 升级内容：
-- 1. homepage_settings 新增9个设置项
-- 2. link_records 新增 platform_type 字段
-- 3. navbar_items 新增 icon、icon_color 字段
--
-- 所有现有数据均已保留，不会被覆盖！
-- ================================================
