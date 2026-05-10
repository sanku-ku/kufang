/*
 Navicat Premium Dump SQL

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : localhost:3306
 Source Schema         : ry_vue

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 20/12/2025 14:20:06
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (1, 'out_order', '出库单主表', 'out_order_item', 'out_order_id', 'OutOrder', 'sub', 'element-plus', 'com.ruoyi.warehouse', 'warehouse', 'outOrder', '出库单管理', 'ruoyi', '0', '/', '{\"parentMenuId\":2002}', 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11', NULL);
INSERT INTO `gen_table` VALUES (2, 'out_order_item', '出库单明细表', NULL, NULL, 'OutOrderItem', 'crud', '', 'com.ruoyi.system', 'system', 'item', '出库单明细', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 23:53:17', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (3, 'inventory', '库存表', NULL, NULL, 'Inventory', 'crud', 'element-plus', 'com.ruoyi.warehouse', 'warehouse', 'inventory', '库存管理', 'ruoyi', '0', '/', '{\"parentMenuId\":2002}', 'admin', '2025-12-08 17:02:22', '', '2025-12-08 17:03:45', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (1, 1, 'out_order_id', '出库单编号（主键）', 'varchar(20)', 'String', 'outOrderId', '1', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (2, 1, 'warehouse_id', '仓库编号', 'varchar(20)', 'String', 'warehouseId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (3, 1, 'operator_id', '操作人（关联sys_user）', 'bigint', 'Long', 'operatorId', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'input', '', 3, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (4, 1, 'out_type', '出库类型（关联数据字典）', 'varchar(10)', 'String', 'outType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 4, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (5, 1, 'total_amount', '出库总金额', 'decimal(12,2)', 'BigDecimal', 'totalAmount', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (6, 1, 'status', '单据状态（0-未审核 1-已审核 2-已作废）', 'varchar(10)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 6, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (7, 1, 'remark', '备注', 'varchar(200)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'input', '', 7, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (8, 1, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (9, 1, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (10, 1, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (11, 1, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (12, 1, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2025-12-07 23:53:17', '', '2025-12-08 01:54:11');
INSERT INTO `gen_table_column` VALUES (13, 2, 'id', '主键ID', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (14, 2, 'out_order_id', '出库单编号', 'varchar(20)', 'String', 'outOrderId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (15, 2, 'product_id', '商品编号', 'varchar(20)', 'String', 'productId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (16, 2, 'quantity', '出库数量', 'int', 'Long', 'quantity', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (17, 2, 'unit_price', '单价', 'decimal(10,2)', 'BigDecimal', 'unitPrice', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (18, 2, 'amount', '小计金额', 'decimal(12,2)', 'BigDecimal', 'amount', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (19, 2, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (20, 2, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (21, 2, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (22, 2, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (23, 2, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2025-12-07 23:53:17', '', NULL);
INSERT INTO `gen_table_column` VALUES (24, 3, 'id', '主键ID', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-08 17:02:22', '', '2025-12-08 17:03:45');
INSERT INTO `gen_table_column` VALUES (25, 3, 'product_id', '商品编号', 'varchar(20)', 'String', 'productId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-08 17:02:22', '', '2025-12-08 17:03:45');
INSERT INTO `gen_table_column` VALUES (26, 3, 'warehouse_id', '仓库编号', 'varchar(20)', 'String', 'warehouseId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-08 17:02:22', '', '2025-12-08 17:03:45');
INSERT INTO `gen_table_column` VALUES (27, 3, 'stock_num', '当前库存（≥0）', 'int', 'Long', 'stockNum', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-08 17:02:22', '', '2025-12-08 17:03:45');
INSERT INTO `gen_table_column` VALUES (28, 3, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 5, 'admin', '2025-12-08 17:02:22', '', '2025-12-08 17:03:45');
INSERT INTO `gen_table_column` VALUES (29, 3, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 6, 'admin', '2025-12-08 17:02:22', '', '2025-12-08 17:03:45');
INSERT INTO `gen_table_column` VALUES (30, 3, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2025-12-08 17:02:22', '', '2025-12-08 17:03:45');
INSERT INTO `gen_table_column` VALUES (31, 3, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2025-12-08 17:02:22', '', '2025-12-08 17:03:45');
INSERT INTO `gen_table_column` VALUES (32, 3, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2025-12-08 17:02:22', '', '2025-12-08 17:03:45');

-- ----------------------------
-- Table structure for in_order
-- ----------------------------
DROP TABLE IF EXISTS `in_order`;
CREATE TABLE `in_order`  (
  `in_order_id` bigint NOT NULL AUTO_INCREMENT,
  `supplier_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '供应商编号',
  `warehouse_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '仓库编号',
  `operator_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作人ID',
  `total_amount` decimal(12, 2) NULL DEFAULT 0.00 COMMENT '入库总金额',
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '未审核' COMMENT '单据状态',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `order_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '业务编号（RK+年月日+3位流水号）',
  PRIMARY KEY (`in_order_id`) USING BTREE,
  UNIQUE INDEX `uk_order_code`(`order_code` ASC) USING BTREE,
  INDEX `idx_supplier`(`supplier_id` ASC) USING BTREE,
  INDEX `idx_warehouse`(`warehouse_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '入库单主表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of in_order
-- ----------------------------
INSERT INTO `in_order` VALUES (14, 'SUP001', 'WH001', '1', 34385.00, '已入库', NULL, '', '2025-12-07 23:52:04', 'admin', '2025-12-18 18:35:41', '0', 'RK20251207002');
INSERT INTO `in_order` VALUES (15, 'SUP002', 'WH002', '1', 17998.00, '已入库', NULL, '', '2025-12-08 01:47:40', 'admin', '2025-12-18 06:30:26', '0', 'RK20251208001');
INSERT INTO `in_order` VALUES (17, 'SUP001', 'WH001', '1', 26997.00, '已入库', NULL, '', '2025-12-09 15:36:16', 'admin', '2025-12-18 06:04:47', '0', 'RK20251209001');
INSERT INTO `in_order` VALUES (18, 'SUP001', 'WH001', '1', 6999.00, '已入库', NULL, '', '2025-12-09 18:12:12', 'admin', '2025-12-18 07:46:24', '0', 'RK20251209002');
INSERT INTO `in_order` VALUES (19, 'SUP001', 'WH002', '11', 6999.00, '已入库', NULL, '', '2025-12-18 07:47:13', 'admin', '2025-12-18 07:47:28', '0', 'RK20251218001');
INSERT INTO `in_order` VALUES (21, 'SUP001', 'WH003', '1', 20997.00, '已入库', NULL, '', '2025-12-18 08:39:41', 'admin', '2025-12-18 08:39:48', '0', 'RK20251218002');
INSERT INTO `in_order` VALUES (22, 'SUP001', 'WH003', '111', 6999.00, '已入库', NULL, '', '2025-12-18 18:20:03', 'admin', '2025-12-18 18:35:39', '0', 'RK20251218003');
INSERT INTO `in_order` VALUES (23, 'SUP001', 'WH001', '1', 199.00, '已入库', NULL, '', '2025-12-18 18:45:06', 'admin', '2025-12-18 18:45:14', '0', 'RK20251218004');
INSERT INTO `in_order` VALUES (24, 'SUP001', 'WH001', '1', 6999.00, '已入库', NULL, '', '2025-12-19 02:06:45', 'admin', '2025-12-19 02:06:55', '0', 'RK20251219001');

-- ----------------------------
-- Table structure for in_order_item
-- ----------------------------
DROP TABLE IF EXISTS `in_order_item`;
CREATE TABLE `in_order_item`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `in_order_id` bigint NOT NULL COMMENT '入库单编号',
  `product_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品编号',
  `quantity` int NOT NULL COMMENT '入库数量',
  `unit_price` decimal(10, 2) NOT NULL COMMENT '单价',
  `amount` decimal(10, 2) NOT NULL COMMENT '小计金额',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建人',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新人',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_in_order`(`in_order_id` ASC) USING BTREE,
  INDEX `idx_product`(`product_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '入库单明细表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of in_order_item
-- ----------------------------
INSERT INTO `in_order_item` VALUES (10, 15, 'P002', 2, 8999.00, 17998.00, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `in_order_item` VALUES (19, 17, 'P002', 3, 8999.00, 26997.00, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `in_order_item` VALUES (20, 14, 'P001', 1, 6999.00, 6999.00, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `in_order_item` VALUES (21, 14, 'P002', 3, 8999.00, 26997.00, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `in_order_item` VALUES (22, 14, 'P003', 1, 389.00, 389.00, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `in_order_item` VALUES (23, 18, 'P001', 1, 6999.00, 6999.00, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `in_order_item` VALUES (25, 19, 'P001', 1, 6999.00, 6999.00, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `in_order_item` VALUES (28, 21, 'P001', 3, 6999.00, 20997.00, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `in_order_item` VALUES (30, 22, 'P001', 1, 6999.00, 6999.00, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `in_order_item` VALUES (32, 23, 'P006', 1, 199.00, 199.00, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `in_order_item` VALUES (34, 24, 'P001', 1, 6999.00, 6999.00, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for inventory
-- ----------------------------
DROP TABLE IF EXISTS `inventory`;
CREATE TABLE `inventory`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品编号',
  `warehouse_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '仓库编号',
  `stock_num` int NULL DEFAULT 0 COMMENT '当前库存（≥0）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `product_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '商品编码',
  `product_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '商品名称',
  `warehouse_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '仓库编码',
  `warehouse_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '仓库名称',
  `safety_stock` int NULL DEFAULT 0 COMMENT '安全库存',
  `locked_stock` int NULL DEFAULT 0 COMMENT '锁定库存',
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '单位',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_product_warehouse`(`product_id` ASC, `warehouse_id` ASC) USING BTREE,
  INDEX `idx_product_id`(`product_id` ASC) USING BTREE,
  INDEX `idx_warehouse_id`(`warehouse_id` ASC) USING BTREE,
  CONSTRAINT `fk_inventory_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_inventory_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '库存表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of inventory
-- ----------------------------
INSERT INTO `inventory` VALUES (1, 'P002', 'WH001', 1, 'admin', '2025-12-18 06:04:48', 'admin', '2025-12-20 11:46:01', '0', NULL, NULL, NULL, NULL, 0, 0, '个');
INSERT INTO `inventory` VALUES (2, 'P002', 'WH002', 2, 'admin', '2025-12-18 06:30:26', '', NULL, '0', NULL, NULL, NULL, NULL, 0, 0, '个');
INSERT INTO `inventory` VALUES (5, 'P001', 'WH001', 1, 'admin', '2025-12-18 07:46:24', 'admin', '2025-12-20 11:40:27', '0', NULL, NULL, NULL, NULL, 0, 0, '个');
INSERT INTO `inventory` VALUES (6, 'P001', 'WH002', 1, 'admin', '2025-12-18 07:47:28', '', NULL, '0', NULL, NULL, NULL, NULL, 0, 0, '个');
INSERT INTO `inventory` VALUES (7, 'P001', 'WH003', 1, 'admin', '2025-12-18 08:39:49', 'admin', '2025-12-18 18:35:39', '0', NULL, NULL, NULL, NULL, 0, 0, '个');
INSERT INTO `inventory` VALUES (8, 'P003', 'WH001', 1, 'admin', '2025-12-18 18:35:41', 'admin', '2025-12-20 13:26:14', '0', NULL, NULL, NULL, NULL, 0, 0, '个');
INSERT INTO `inventory` VALUES (9, 'P006', 'WH001', 1, 'admin', '2025-12-18 18:45:14', '', NULL, '0', NULL, NULL, NULL, NULL, 0, 0, '个');

-- ----------------------------
-- Table structure for out_order
-- ----------------------------
DROP TABLE IF EXISTS `out_order`;
CREATE TABLE `out_order`  (
  `out_order_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '出库单编号（主键）',
  `warehouse_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '仓库编号',
  `operator_id` bigint NULL DEFAULT NULL COMMENT '操作人（关联sys_user）',
  `out_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '出库类型（关联数据字典）',
  `total_amount` decimal(12, 2) NULL DEFAULT 0.00 COMMENT '出库总金额',
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '单据状态（0-未审核 1-已审核 2-已作废）',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  PRIMARY KEY (`out_order_id`) USING BTREE,
  INDEX `idx_warehouse_id`(`warehouse_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_out_type`(`out_type` ASC) USING BTREE,
  INDEX `idx_out_order_time`(`create_time` ASC) USING BTREE,
  CONSTRAINT `fk_out_order_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '出库单主表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of out_order
-- ----------------------------
INSERT INTO `out_order` VALUES ('CK20251219001', 'WH001', 1, '01', 8999.00, '2', NULL, '', '2025-12-19 03:31:10', 'admin', '2025-12-19 16:33:40', '0');
INSERT INTO `out_order` VALUES ('CK20251220001', 'WH001', 11, '', 6999.00, '2', NULL, '', '2025-12-20 11:22:45', 'admin', '2025-12-20 11:23:10', '0');
INSERT INTO `out_order` VALUES ('CK20251220002', 'WH001', 1, '', 8999.00, '2', NULL, '', '2025-12-20 11:45:56', 'admin', '2025-12-20 11:46:01', '0');

-- ----------------------------
-- Table structure for out_order_item
-- ----------------------------
DROP TABLE IF EXISTS `out_order_item`;
CREATE TABLE `out_order_item`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `out_order_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '出库单编号',
  `product_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品编号',
  `quantity` int NULL DEFAULT 0 COMMENT '出库数量',
  `unit_price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '单价',
  `amount` decimal(12, 2) NULL DEFAULT 0.00 COMMENT '小计金额',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_out_order_id`(`out_order_id` ASC) USING BTREE,
  INDEX `idx_product_id`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_out_order_item_out_order` FOREIGN KEY (`out_order_id`) REFERENCES `out_order` (`out_order_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '出库单明细表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of out_order_item
-- ----------------------------
INSERT INTO `out_order_item` VALUES (11, 'CK20251219001', 'P002', 1, 8999.00, 8999.00, NULL, '2025-12-19 03:31:10', NULL, NULL, '0');
INSERT INTO `out_order_item` VALUES (12, 'CK20251220001', 'P001', 1, 6999.00, 6999.00, NULL, '2025-12-20 11:22:45', NULL, NULL, '0');
INSERT INTO `out_order_item` VALUES (13, 'CK20251220002', 'P002', 1, 8999.00, 8999.00, NULL, '2025-12-20 11:45:56', NULL, NULL, '0');

-- ----------------------------
-- Table structure for product
-- ----------------------------
DROP TABLE IF EXISTS `product`;
CREATE TABLE `product`  (
  `product_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品编号（主键）',
  `product_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品名称',
  `spec` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '规格型号',
  `unit` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '单位',
  `price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '单价',
  `category` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '商品分类（关联数据字典）',
  `warning_num` int NULL DEFAULT 0 COMMENT '库存预警值',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  PRIMARY KEY (`product_id`) USING BTREE,
  INDEX `idx_product_name`(`product_name` ASC) USING BTREE,
  INDEX `idx_product_category`(`category` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product
-- ----------------------------
INSERT INTO `product` VALUES ('P001', '华为MateBook 14笔记本', 'i7/16G/512G/2K触屏', '台', 6999.00, '1', 5, '2023款，高性能轻薄本', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P002', '联想ThinkPad X1 Carbon', 'i5/16G/512G/14寸', '台', 8999.00, '1', 3, '商务旗舰笔记本', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P003', '海康威视网络摄像头', 'DS-2CD3T46WD-I3 400万像素', '个', 389.00, '1', 20, 'PoE供电，红外夜视', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P004', '小米智能音箱', '小爱音箱Pro 黑色', '个', 299.00, '1', 30, '智能家居控制中心', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P005', '欧普LED台灯', 'MT-HY03T-209 护眼学习灯', '个', 159.00, '1', 50, 'AA级照度，无频闪', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P006', '国光蓝牙音箱', 'S6 便携式户外音箱', '个', 199.00, '1', 40, 'IPX7防水，20小时续航', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P007', '华为路由器', 'AX3 Pro WiFi6 千兆', '台', 349.00, '1', 25, '双频3000M，四核处理器', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P008', '小米扫地机器人', '米家扫拖一体机器人', '台', 1999.00, '1', 10, 'LDS激光导航，电控水箱', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P009', '惠普激光打印机硒鼓', 'CF218A 适用M104/M113系列', '个', 189.00, '2', 100, '原装硒鼓，打印量1500页', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P010', '兄弟打印机墨粉盒', 'TN-2412 适用HL-2260系列', '个', 129.00, '2', 80, '原装墨粉，打印量1200页', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P011', '得宝复印纸', 'A4 70g 500张/包', '包', 25.00, '2', 200, '中性纸，适用高速复印', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P012', '晨光中性笔', 'GP-1008 黑色 0.5mm 12支装', '盒', 15.00, '2', 300, '考试必备，顺滑书写', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P013', '3M透明胶带', 'Scotch 600系列 48mm×50m', '卷', 8.50, '2', 500, '高粘性，透明无痕', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P014', '齐心文件夹', 'A4 50页 蓝色 10个装', '套', 28.00, '2', 150, '加厚PP材质，耐用', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P015', '施耐德网线', 'Cat6 千兆网线 5米', '条', 18.00, '2', 400, '六类网线，传输稳定', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P016', '山泽HDMI线', '2.0版 4K高清线 2米', '条', 35.00, '2', 250, '支持4K@60Hz，镀金接口', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P017', '得力计算器', 'D82CM 12位大屏显示', '个', 39.00, '3', 120, '太阳能双电源，财务专用', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P018', '齐心订书机', '2020 中型订书机', '个', 12.00, '3', 200, '金属材质，可订20页', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P019', '晨光订书钉', '10# 标准型 1000枚/盒', '盒', 3.50, '3', 500, '优质钢制，顺滑不卡钉', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P020', '国誉笔记本', 'Campus B5 30页 5本装', '套', 25.00, '3', 180, '日本进口纸张，书写顺滑', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P021', '派克钢笔', 'IM系列 黑色 铱金笔尖', '支', 288.00, '3', 50, '经典设计，书写流畅', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P022', '英雄墨水', '204 黑色 非碳素 60ml', '瓶', 8.00, '3', 300, '不堵笔，速干型', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P023', '三木打孔机', '单孔打孔机 蓝色', '个', 15.00, '3', 150, '可打A4纸，省力设计', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P024', '科密碎纸机', 'S589 自动进纸 保密级', '台', 899.00, '3', 15, '一次可碎8张，2×15mm碎粒', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P025', 'ABS工程塑料颗粒', 'PA-757 白色 25kg/袋', '袋', 850.00, '4', 30, '注塑级，高抗冲击', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P026', '304不锈钢板', '2.0mm厚度 1m×2m', '张', 680.00, '4', 20, '食品级，表面2B', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P027', '实木颗粒板', 'E0级 18mm 1220×2440mm', '张', 120.00, '4', 100, '环保板材，适用于家具', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P028', '环保水性漆', '白色哑光 20kg/桶', '桶', 450.00, '4', 40, '零甲醛，快干型', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P029', '铝型材', '4040 银色 6米/根', '根', 85.00, '4', 200, '工业铝型材，用于框架', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P030', '亚克力板', '透明 5mm 1.2m×2.4m', '张', 280.00, '4', 25, '有机玻璃，高透明度', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `product` VALUES ('P031', '1', '1', '1', 1.00, '1', 1, NULL, '', '2025-12-15 17:39:57', '', NULL, '0');

-- ----------------------------
-- Table structure for stock_adjust
-- ----------------------------
DROP TABLE IF EXISTS `stock_adjust`;
CREATE TABLE `stock_adjust`  (
  `adjust_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调整单号（主键）',
  `warehouse_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '仓库编号',
  `operator_id` bigint NULL DEFAULT NULL COMMENT '操作人（关联sys_user）',
  `adjust_date` datetime NULL DEFAULT NULL COMMENT '调整日期',
  `reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '调整原因',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  PRIMARY KEY (`adjust_id`) USING BTREE,
  INDEX `idx_warehouse_id`(`warehouse_id` ASC) USING BTREE,
  INDEX `idx_stock_adjust_time`(`create_time` ASC) USING BTREE,
  CONSTRAINT `fk_stock_adjust_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '库存调整主表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stock_adjust
-- ----------------------------

-- ----------------------------
-- Table structure for stock_adjust_item
-- ----------------------------
DROP TABLE IF EXISTS `stock_adjust_item`;
CREATE TABLE `stock_adjust_item`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `adjust_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调整单号',
  `product_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品编号',
  `adjust_num` int NULL DEFAULT 0 COMMENT '调整数量（正数盘盈，负数盘亏）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_adjust_id`(`adjust_id` ASC) USING BTREE,
  INDEX `idx_product_id`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_stock_adjust_item_adjust` FOREIGN KEY (`adjust_id`) REFERENCES `stock_adjust` (`adjust_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_stock_adjust_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '库存调整明细表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stock_adjust_item
-- ----------------------------

-- ----------------------------
-- Table structure for supplier
-- ----------------------------
DROP TABLE IF EXISTS `supplier`;
CREATE TABLE `supplier`  (
  `supplier_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '供应商编号（主键）',
  `supplier_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '供应商名称',
  `contact_person` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系人',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '电话',
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '地址',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  PRIMARY KEY (`supplier_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '供应商信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of supplier
-- ----------------------------
INSERT INTO `supplier` VALUES ('SUP001', '华为技术有限公司', '张华', '0755-88888888', '深圳市龙岗区坂田华为基地', '长期合作供应商，主要供应网络设备', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `supplier` VALUES ('SUP002', '联想集团', '王联想', '010-66666666', '北京市海淀区上地信息产业基地', '电脑设备供应商', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `supplier` VALUES ('SUP003', '海康威视', '李安防', '0571-88889999', '杭州市滨江区物联网街', '监控设备供应商', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `supplier` VALUES ('SUP004', '得力集团', '赵文具', '0574-77778888', '宁波市宁海县得力工业园', '办公用品供应商', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `supplier` VALUES ('SUP005', '晨光文具', '陈晨光', '021-55556666', '上海市奉贤区晨光工业园', '文具用品供应商', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `supplier` VALUES ('SUP006', '国光电器', '刘音响', '020-33334444', '广州市花都区国光工业园', '音响设备供应商', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `supplier` VALUES ('SUP007', '欧普照明', '周照明', '021-22223333', '上海市闵行区吴中路', '照明设备供应商', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `supplier` VALUES ('SUP008', '小米科技', '雷小米', '010-99998888', '北京市海淀区小米科技园', '智能设备供应商', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `supplier` VALUES ('SUP009', '1', '1', '1', '1', NULL, '', '2025-12-19 03:09:12', '', NULL, '0');

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2025-12-07 10:29:40', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-12-07 10:29:40', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2025-12-07 10:29:40', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2025-12-07 10:29:40', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2025-12-07 10:29:40', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2025-12-07 10:29:40', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2025-12-07 10:29:40', '', NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2025-12-07 10:29:40', '', NULL, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 10:29:39', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 10:29:39', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-07 10:29:39', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 10:29:39', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-07 10:29:39', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-07 10:29:39', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-07 10:29:39', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-07 10:29:39', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-07 10:29:39', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '2', 'admin', '2025-12-07 10:29:39', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '停用状态');

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2025-12-07 10:29:40', '', NULL, '登录状态列表');

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2025-12-07 10:29:40', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2025-12-07 10:29:40', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2025-12-07 10:29:40', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 143 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-07 10:36:09');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-07 13:01:04');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-07 14:36:16');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-07 21:30:12');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-07 23:00:31');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 01:45:07');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 03:01:57');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 11:47:41');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-12-08 14:32:49');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 14:32:52');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 15:09:26');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 16:45:17');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 18:07:03');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 13:46:15');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 14:35:44');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 15:21:13');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 16:33:09');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 17:21:57');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 18:11:20');
INSERT INTO `sys_logininfor` VALUES (119, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-12 18:35:30');
INSERT INTO `sys_logininfor` VALUES (120, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-14 02:56:05');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-15 16:25:41');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-15 18:12:44');
INSERT INTO `sys_logininfor` VALUES (123, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-12-16 13:29:36');
INSERT INTO `sys_logininfor` VALUES (124, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-16 13:30:22');
INSERT INTO `sys_logininfor` VALUES (125, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-16 18:10:57');
INSERT INTO `sys_logininfor` VALUES (126, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码已失效', '2025-12-17 18:37:52');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-17 18:37:57');
INSERT INTO `sys_logininfor` VALUES (128, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-18 03:33:38');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-18 05:38:24');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-12-18 06:09:30');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '1', '验证码错误', '2025-12-18 06:59:07');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-12-18 06:59:11');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-12-18 08:15:39');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-18 08:15:41');
INSERT INTO `sys_logininfor` VALUES (135, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-18 18:18:19');
INSERT INTO `sys_logininfor` VALUES (136, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-19 02:05:57');
INSERT INTO `sys_logininfor` VALUES (137, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-19 14:46:25');
INSERT INTO `sys_logininfor` VALUES (138, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-19 16:23:48');
INSERT INTO `sys_logininfor` VALUES (139, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-19 18:17:15');
INSERT INTO `sys_logininfor` VALUES (140, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-20 11:16:00');
INSERT INTO `sys_logininfor` VALUES (141, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-20 13:25:48');
INSERT INTO `sys_logininfor` VALUES (142, 'admin', '127.0.0.1', '内网IP', 'Chrome 13', 'Windows 10', '0', '登录成功', '2025-12-20 13:53:08');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2055 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2025-12-07 10:29:39', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2025-12-07 10:29:39', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2025-12-07 10:29:39', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (4, '若依官网', 0, 4, 'http://ruoyi.vip', NULL, '', '', 0, 0, 'M', '0', '0', '', 'guide', 'admin', '2025-12-07 10:29:39', '', NULL, '若依官网地址');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2025-12-07 10:29:39', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2025-12-07 10:29:39', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2025-12-07 10:29:39', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2025-12-07 10:29:39', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2025-12-07 10:29:39', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2025-12-07 10:29:39', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2025-12-07 10:29:39', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2025-12-07 10:29:39', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2025-12-07 10:29:39', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2025-12-07 10:29:39', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2025-12-07 10:29:39', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2025-12-07 10:29:39', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2025-12-07 10:29:39', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2025-12-07 10:29:39', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2025-12-07 10:29:39', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2025-12-07 10:29:39', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2025-12-07 10:29:39', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2025-12-07 10:29:39', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2025-12-07 10:29:39', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2025-12-07 10:29:39', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '库房管理', 0, 5, '/warehouse', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'shopping', 'admin', '2025-12-07 10:53:07', 'admin', '2025-12-07 10:53:17', '');
INSERT INTO `sys_menu` VALUES (2001, '基础信息管理', 2000, 1, 'base', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'dict', 'admin', '2025-12-07 11:03:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2002, '业务管理', 2000, 2, 'business', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'shopping', 'admin', '2025-12-07 11:04:01', 'admin', '2025-12-07 11:04:18', '');
INSERT INTO `sys_menu` VALUES (2003, '统计分析', 2000, 3, 'statistics', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, '#', 'admin', '2025-12-07 11:04:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2004, '商品信息管理', 2001, 1, 'product', 'warehouse/base/product/index', NULL, '', 1, 0, 'C', '0', '0', 'warehouse:product:list', '#', 'admin', '2025-12-07 11:06:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2005, '供应商信息管理', 2001, 2, 'supplier', 'warehouse/base/supplier/index', NULL, '', 1, 0, 'C', '0', '0', 'warehouse:supplier:list', 'people', 'admin', '2025-12-07 11:08:34', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2006, '仓库信息管理', 2001, 3, 'warehouse', 'warehouse/base/warehouse/index', NULL, '', 1, 0, 'C', '0', '0', 'warehouse:warehouse:list', '#', 'admin', '2025-12-07 11:09:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2007, '入库单管理', 2002, 1, 'inOrder', 'warehouse/business/inOrder/index', NULL, '', 1, 0, 'C', '0', '0', 'warehouse:inOrder:list', '#', 'admin', '2025-12-07 11:10:07', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2008, '出库单管理', 2002, 2, 'outOrder', 'warehouse/business/outOrder/index', NULL, '', 1, 0, 'C', '0', '0', 'warehouse:outOrder:list', '#', 'admin', '2025-12-07 11:10:55', 'admin', '2025-12-08 00:22:38', '');
INSERT INTO `sys_menu` VALUES (2009, '库存管理', 2002, 3, 'inventory', 'warehouse/business/inventory/index', NULL, '', 1, 0, 'C', '0', '0', 'warehouse:inventory:list', '#', 'admin', '2025-12-07 11:11:36', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2047, '出入库统计', 2003, 1, 'inoutStats', 'warehouse/statistics/inoutStats/index', NULL, '', 1, 0, 'C', '0', '0', 'warehouse:inoutStats:list', 'dashboard', 'admin', '2025-12-08 16:48:27', 'admin', '2025-12-09 17:34:17', '');
INSERT INTO `sys_menu` VALUES (2054, '库存统计', 2003, 2, 'stockStats', 'warehouse/statistics/stockStats/index', NULL, '', 1, 0, 'C', '0', '0', NULL, 'dashboard', 'admin', '2025-12-09 17:39:04', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2025-12-07 10:29:40', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2025-12-07 10:29:40', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 346 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"shopping\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"库房管理\",\"menuType\":\"M\",\"orderNum\":100,\"params\":{},\"parentId\":0,\"path\":\"/warehouse\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 10:53:07', 43);
INSERT INTO `sys_oper_log` VALUES (101, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-12-07 10:53:07\",\"icon\":\"shopping\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2000,\"menuName\":\"库房管理\",\"menuType\":\"M\",\"orderNum\":5,\"params\":{},\"parentId\":0,\"path\":\"/warehouse\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 10:53:17', 15);
INSERT INTO `sys_oper_log` VALUES (102, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"dict\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"基础信息管理\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"base\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:03:26', 16);
INSERT INTO `sys_oper_log` VALUES (103, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"业务管理\",\"menuType\":\"M\",\"orderNum\":2,\"params\":{},\"parentId\":2000,\"path\":\"business\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:04:01', 12);
INSERT INTO `sys_oper_log` VALUES (104, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-12-07 11:04:01\",\"icon\":\"shopping\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2002,\"menuName\":\"业务管理\",\"menuType\":\"M\",\"orderNum\":2,\"params\":{},\"parentId\":2000,\"path\":\"business\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:04:18', 18);
INSERT INTO `sys_oper_log` VALUES (105, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"统计分析\",\"menuType\":\"M\",\"orderNum\":3,\"params\":{},\"parentId\":2000,\"path\":\"statistics\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:04:51', 14);
INSERT INTO `sys_oper_log` VALUES (106, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/base/product/index\",\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"商品信息管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2001,\"path\":\"product\",\"perms\":\"warehouse:product:list\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:06:44', 18);
INSERT INTO `sys_oper_log` VALUES (107, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/base/supplier/index\",\"createBy\":\"admin\",\"icon\":\"people\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"供应商信息管理\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":2001,\"path\":\"supplier\",\"perms\":\"warehouse:supplier:list\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:08:34', 11);
INSERT INTO `sys_oper_log` VALUES (108, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/base/warehouse/index\",\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"仓库信息管理\",\"menuType\":\"C\",\"orderNum\":3,\"params\":{},\"parentId\":2001,\"path\":\"warehouse\",\"perms\":\"warehouse:warehouse:list\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:09:17', 30);
INSERT INTO `sys_oper_log` VALUES (109, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/business/inOrder/index\",\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"入库单管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2002,\"path\":\"inOrder\",\"perms\":\"warehouse:inOrder:list\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:10:07', 13);
INSERT INTO `sys_oper_log` VALUES (110, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/business/outOrder/index\",\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"出库单管理\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":2002,\"path\":\"outOrder\",\"perms\":\"warehouse:outOrder:list\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:10:55', 21);
INSERT INTO `sys_oper_log` VALUES (111, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/business/inventory/index\",\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"库存管理\",\"menuType\":\"C\",\"orderNum\":3,\"params\":{},\"parentId\":2002,\"path\":\"inventory\",\"perms\":\"warehouse:inventory:list\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:11:36', 16);
INSERT INTO `sys_oper_log` VALUES (112, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"inOrderItemList\":[{\"amount\":1.00,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"operatorId\":\"1\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"1\",\"totalAmount\":1.00,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error querying database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'order_code\' in \'field list\'\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\InOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.InOrderMapper.selectMaxOrderCodeByDate-Inline\r\n### The error occurred while setting parameters\r\n### SQL: SELECT MAX(order_code)         FROM in_order         WHERE order_code LIKE ?\r\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'order_code\' in \'field list\'\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'order_code\' in \'field list\'', '2025-12-07 11:12:05', 167);
INSERT INTO `sys_oper_log` VALUES (113, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-07 11:15:07\",\"inOrderId\":13,\"inOrderItemList\":[{\"amount\":1.00,\"inOrderId\":13,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"operatorId\":\"1\",\"orderCode\":\"RK20251207001\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"1\",\"totalAmount\":1.00,\"warehouseId\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 11:15:07', 32);
INSERT INTO `sys_oper_log` VALUES (114, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-07 11:15:07\",\"delFlag\":\"0\",\"inOrderId\":13,\"inOrderItemList\":[{\"amount\":1,\"id\":4,\"inOrderId\":13,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"operatorId\":\"1\",\"orderCode\":\"RK20251207001\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"1\",\"totalAmount\":1.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-07 13:19:05\",\"warehouseId\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 13:19:05', 30);
INSERT INTO `sys_oper_log` VALUES (115, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-07 23:52:04\",\"inOrderId\":14,\"inOrderItemList\":[{\"amount\":6999.00,\"inOrderId\":14,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251207002\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 23:52:04', 192);
INSERT INTO `sys_oper_log` VALUES (116, '入库管理', 3, 'com.ruoyi.warehouse.controller.InOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/inOrder/13', '127.0.0.1', '内网IP', '[13]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 23:52:10', 24);
INSERT INTO `sys_oper_log` VALUES (117, '入库管理', 3, 'com.ruoyi.warehouse.controller.InOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/inOrder/9', '127.0.0.1', '内网IP', '[9]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 23:52:11', 22);
INSERT INTO `sys_oper_log` VALUES (118, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"out_order,out_order_item\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 23:53:17', 154);
INSERT INTO `sys_oper_log` VALUES (119, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"order\",\"className\":\"OutOrder\",\"columns\":[{\"capJavaField\":\"OutOrderId\",\"columnComment\":\"出库单编号（主键）\",\"columnId\":1,\"columnName\":\"out_order_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"outOrderId\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"WarehouseId\",\"columnComment\":\"仓库编号\",\"columnId\":2,\"columnName\":\"warehouse_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"warehouseId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OperatorId\",\"columnComment\":\"操作人（关联sys_user）\",\"columnId\":3,\"columnName\":\"operator_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"operatorId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OutType\",\"columnComment\":\"出库类型（关联数据字典）\",\"columnId\":4,\"columnName\":\"out_type\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"is', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-07 23:56:01', 72);
INSERT INTO `sys_oper_log` VALUES (120, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"out_order\"}', NULL, 0, NULL, '2025-12-07 23:56:04', 251);
INSERT INTO `sys_oper_log` VALUES (121, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2011', '127.0.0.1', '内网IP', '2011', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:27', 23);
INSERT INTO `sys_oper_log` VALUES (122, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2012', '127.0.0.1', '内网IP', '2012', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:27', 14);
INSERT INTO `sys_oper_log` VALUES (123, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2013', '127.0.0.1', '内网IP', '2013', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:28', 22);
INSERT INTO `sys_oper_log` VALUES (124, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2014', '127.0.0.1', '内网IP', '2014', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:31', 11);
INSERT INTO `sys_oper_log` VALUES (125, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2015', '127.0.0.1', '内网IP', '2015', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:31', 15);
INSERT INTO `sys_oper_log` VALUES (126, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2010', '127.0.0.1', '内网IP', '2010', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:33', 13);
INSERT INTO `sys_oper_log` VALUES (127, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2017', '127.0.0.1', '内网IP', '2017', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:37', 14);
INSERT INTO `sys_oper_log` VALUES (128, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2018', '127.0.0.1', '内网IP', '2018', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:38', 13);
INSERT INTO `sys_oper_log` VALUES (129, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2019', '127.0.0.1', '内网IP', '2019', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:39', 13);
INSERT INTO `sys_oper_log` VALUES (130, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2020', '127.0.0.1', '内网IP', '2020', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:40', 13);
INSERT INTO `sys_oper_log` VALUES (131, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2021', '127.0.0.1', '内网IP', '2021', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:41', 12);
INSERT INTO `sys_oper_log` VALUES (132, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2016', '127.0.0.1', '内网IP', '2016', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:09:42', 17);
INSERT INTO `sys_oper_log` VALUES (133, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"order\",\"className\":\"OutOrder\",\"columns\":[{\"capJavaField\":\"OutOrderId\",\"columnComment\":\"出库单编号（主键）\",\"columnId\":1,\"columnName\":\"out_order_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"outOrderId\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-07 23:56:01\",\"usableColumn\":false},{\"capJavaField\":\"WarehouseId\",\"columnComment\":\"仓库编号\",\"columnId\":2,\"columnName\":\"warehouse_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"warehouseId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-07 23:56:01\",\"usableColumn\":false},{\"capJavaField\":\"OperatorId\",\"columnComment\":\"操作人（关联sys_user）\",\"columnId\":3,\"columnName\":\"operator_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"operatorId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-07 23:56:01\",\"usableColumn\":false},{\"capJavaField\":\"OutType\",\"columnComment\":\"出库类型（关联数据字典）\",\"columnId\":4,\"columnName\":\"out_type\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":t', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:10:19', 61);
INSERT INTO `sys_oper_log` VALUES (134, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"out_order\"}', NULL, 0, NULL, '2025-12-08 00:10:23', 103);
INSERT INTO `sys_oper_log` VALUES (135, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2023', '127.0.0.1', '内网IP', '2023', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:12:36', 13);
INSERT INTO `sys_oper_log` VALUES (136, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2024', '127.0.0.1', '内网IP', '2024', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:12:37', 15);
INSERT INTO `sys_oper_log` VALUES (137, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2025', '127.0.0.1', '内网IP', '2025', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:12:38', 17);
INSERT INTO `sys_oper_log` VALUES (138, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2026', '127.0.0.1', '内网IP', '2026', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:12:39', 12);
INSERT INTO `sys_oper_log` VALUES (139, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2027', '127.0.0.1', '内网IP', '2027', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:12:40', 16);
INSERT INTO `sys_oper_log` VALUES (140, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2022', '127.0.0.1', '内网IP', '2022', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:12:41', 13);
INSERT INTO `sys_oper_log` VALUES (141, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"outOrder\",\"className\":\"OutOrder\",\"columns\":[{\"capJavaField\":\"OutOrderId\",\"columnComment\":\"出库单编号（主键）\",\"columnId\":1,\"columnName\":\"out_order_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"outOrderId\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 00:10:19\",\"usableColumn\":false},{\"capJavaField\":\"WarehouseId\",\"columnComment\":\"仓库编号\",\"columnId\":2,\"columnName\":\"warehouse_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"warehouseId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 00:10:19\",\"usableColumn\":false},{\"capJavaField\":\"OperatorId\",\"columnComment\":\"操作人（关联sys_user）\",\"columnId\":3,\"columnName\":\"operator_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"operatorId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 00:10:19\",\"usableColumn\":false},{\"capJavaField\":\"OutType\",\"columnComment\":\"出库类型（关联数据字典）\",\"columnId\":4,\"columnName\":\"out_type\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:12:57', 35);
INSERT INTO `sys_oper_log` VALUES (142, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"outOrder\",\"className\":\"OutOrder\",\"columns\":[{\"capJavaField\":\"OutOrderId\",\"columnComment\":\"出库单编号（主键）\",\"columnId\":1,\"columnName\":\"out_order_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"outOrderId\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 00:12:57\",\"usableColumn\":false},{\"capJavaField\":\"WarehouseId\",\"columnComment\":\"仓库编号\",\"columnId\":2,\"columnName\":\"warehouse_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"warehouseId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 00:12:57\",\"usableColumn\":false},{\"capJavaField\":\"OperatorId\",\"columnComment\":\"操作人（关联sys_user）\",\"columnId\":3,\"columnName\":\"operator_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"operatorId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 00:12:57\",\"usableColumn\":false},{\"capJavaField\":\"OutType\",\"columnComment\":\"出库类型（关联数据字典）\",\"columnId\":4,\"columnName\":\"out_type\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:13:18', 46);
INSERT INTO `sys_oper_log` VALUES (143, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"out_order\"}', NULL, 0, NULL, '2025-12-08 00:13:20', 75);
INSERT INTO `sys_oper_log` VALUES (144, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2033', '127.0.0.1', '内网IP', '2033', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:20:08', 16);
INSERT INTO `sys_oper_log` VALUES (145, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2032', '127.0.0.1', '内网IP', '2032', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:20:10', 12);
INSERT INTO `sys_oper_log` VALUES (146, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2031', '127.0.0.1', '内网IP', '2031', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:20:10', 13);
INSERT INTO `sys_oper_log` VALUES (147, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2030', '127.0.0.1', '内网IP', '2030', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:20:11', 8);
INSERT INTO `sys_oper_log` VALUES (148, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2029', '127.0.0.1', '内网IP', '2029', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:20:12', 12);
INSERT INTO `sys_oper_log` VALUES (149, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2028', '127.0.0.1', '内网IP', '2028', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:21:24', 10);
INSERT INTO `sys_oper_log` VALUES (150, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/business/outOrder/index\",\"createTime\":\"2025-12-07 11:10:55\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2008,\"menuName\":\"出库单管理\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":2002,\"path\":\"outOrder\",\"perms\":\"warehouse:outOrder:list\",\"routeName\":\"\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:21:41', 40);
INSERT INTO `sys_oper_log` VALUES (151, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/business/outOrder/index\",\"createTime\":\"2025-12-07 11:10:55\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2008,\"menuName\":\"出库单管理\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":2002,\"path\":\"outOrder\",\"perms\":\"warehouse:outOrder:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:22:38', 14);
INSERT INTO `sys_oper_log` VALUES (152, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/outOrder/index\",\"createTime\":\"2025-12-08 00:19:21\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2034,\"menuName\":\"出库单管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2002,\"path\":\"outOrder\",\"perms\":\"warehouse:outOrder:list\",\"routeName\":\"\",\"status\":\"1\",\"visible\":\"0\"}', '{\"msg\":\"修改菜单\'出库单管理\'失败，菜单名称已存在\",\"code\":500}', 0, NULL, '2025-12-08 00:22:41', 3);
INSERT INTO `sys_oper_log` VALUES (153, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/outOrder/index\",\"createTime\":\"2025-12-08 00:19:21\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2034,\"menuName\":\"出库单管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2002,\"path\":\"outOrder\",\"perms\":\"warehouse:outOrder:list\",\"routeName\":\"\",\"status\":\"1\",\"visible\":\"0\"}', '{\"msg\":\"修改菜单\'出库单管理\'失败，菜单名称已存在\",\"code\":500}', 0, NULL, '2025-12-08 00:22:46', 0);
INSERT INTO `sys_oper_log` VALUES (154, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"\",\"createTime\":\"2025-12-08 00:19:21\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2035,\"menuName\":\"出库单管理查询\",\"menuType\":\"F\",\"orderNum\":1,\"params\":{},\"parentId\":2034,\"path\":\"#\",\"perms\":\"warehouse:outOrder:query\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:23:19', 18);
INSERT INTO `sys_oper_log` VALUES (155, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2035', '127.0.0.1', '内网IP', '2035', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:23:24', 17);
INSERT INTO `sys_oper_log` VALUES (156, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2036', '127.0.0.1', '内网IP', '2036', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:23:24', 12);
INSERT INTO `sys_oper_log` VALUES (157, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2037', '127.0.0.1', '内网IP', '2037', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:23:25', 15);
INSERT INTO `sys_oper_log` VALUES (158, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2038', '127.0.0.1', '内网IP', '2038', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:23:26', 13);
INSERT INTO `sys_oper_log` VALUES (159, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2039', '127.0.0.1', '内网IP', '2039', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:23:28', 15);
INSERT INTO `sys_oper_log` VALUES (160, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2034', '127.0.0.1', '内网IP', '2034', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 00:23:30', 15);
INSERT INTO `sys_oper_log` VALUES (161, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 00:31:40\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 00:31:40', 219);
INSERT INTO `sys_oper_log` VALUES (162, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 00:31:47\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 00:31:47', 4);
INSERT INTO `sys_oper_log` VALUES (163, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:45:23\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:45:23', 13);
INSERT INTO `sys_oper_log` VALUES (164, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:45:27\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:45:27', 9);
INSERT INTO `sys_oper_log` VALUES (165, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:45:31\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:45:31', 9);
INSERT INTO `sys_oper_log` VALUES (166, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:45:35\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:45:35', 9);
INSERT INTO `sys_oper_log` VALUES (167, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:45:39\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:45:39', 8);
INSERT INTO `sys_oper_log` VALUES (168, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:45:42\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:45:42', 6);
INSERT INTO `sys_oper_log` VALUES (169, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:46:31\",\"operatorId\":1,\"outOrderItemList\":[{\"params\":{},\"productId\":\"\"}],\"params\":{},\"remark\":\"\",\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                          remark,                          create_time )           values ( ?,             ?,                          ?,                          ?,                          ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:46:31', 6);
INSERT INTO `sys_oper_log` VALUES (170, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:47:40\",\"inOrderId\":15,\"inOrderItemList\":[{\"amount\":17998.00,\"inOrderId\":15,\"params\":{},\"productId\":\"P002\",\"quantity\":2,\"unitPrice\":8999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251208001\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP002\",\"totalAmount\":17998.00,\"warehouseId\":\"WH002\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:47:40', 62);
INSERT INTO `sys_oper_log` VALUES (171, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:49:36\",\"operatorId\":1,\"outOrderItemList\":[{\"params\":{},\"productId\":\"1\",\"quantity\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:49:36', 9);
INSERT INTO `sys_oper_log` VALUES (172, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:49:38\",\"operatorId\":1,\"outOrderItemList\":[{\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:49:38', 7);
INSERT INTO `sys_oper_log` VALUES (173, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:49:42\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:49:42', 7);
INSERT INTO `sys_oper_log` VALUES (174, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"outOrder\",\"className\":\"OutOrder\",\"columns\":[{\"capJavaField\":\"OutOrderId\",\"columnComment\":\"出库单编号（主键）\",\"columnId\":1,\"columnName\":\"out_order_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"outOrderId\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 00:13:18\",\"usableColumn\":false},{\"capJavaField\":\"WarehouseId\",\"columnComment\":\"仓库编号\",\"columnId\":2,\"columnName\":\"warehouse_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"warehouseId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 00:13:18\",\"usableColumn\":false},{\"capJavaField\":\"OperatorId\",\"columnComment\":\"操作人（关联sys_user）\",\"columnId\":3,\"columnName\":\"operator_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"operatorId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 00:13:18\",\"usableColumn\":false},{\"capJavaField\":\"OutType\",\"columnComment\":\"出库类型（关联数据字典）\",\"columnId\":4,\"columnName\":\"out_type\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictTy', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:50:48', 101);
INSERT INTO `sys_oper_log` VALUES (175, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"outOrder\",\"className\":\"OutOrder\",\"columns\":[{\"capJavaField\":\"OutOrderId\",\"columnComment\":\"出库单编号（主键）\",\"columnId\":1,\"columnName\":\"out_order_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"outOrderId\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 01:50:48\",\"usableColumn\":false},{\"capJavaField\":\"WarehouseId\",\"columnComment\":\"仓库编号\",\"columnId\":2,\"columnName\":\"warehouse_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"warehouseId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 01:50:48\",\"usableColumn\":false},{\"capJavaField\":\"OperatorId\",\"columnComment\":\"操作人（关联sys_user）\",\"columnId\":3,\"columnName\":\"operator_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"operatorId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 01:50:48\",\"usableColumn\":false},{\"capJavaField\":\"OutType\",\"columnComment\":\"出库类型（关联数据字典）\",\"columnId\":4,\"columnName\":\"out_type\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictTy', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:51:40', 61);
INSERT INTO `sys_oper_log` VALUES (176, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"outOrder\",\"className\":\"OutOrder\",\"columns\":[{\"capJavaField\":\"OutOrderId\",\"columnComment\":\"出库单编号（主键）\",\"columnId\":1,\"columnName\":\"out_order_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"outOrderId\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 01:51:40\",\"usableColumn\":false},{\"capJavaField\":\"WarehouseId\",\"columnComment\":\"仓库编号\",\"columnId\":2,\"columnName\":\"warehouse_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"warehouseId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 01:51:40\",\"usableColumn\":false},{\"capJavaField\":\"OperatorId\",\"columnComment\":\"操作人（关联sys_user）\",\"columnId\":3,\"columnName\":\"operator_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"operatorId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 01:51:40\",\"usableColumn\":false},{\"capJavaField\":\"OutType\",\"columnComment\":\"出库类型（关联数据字典）\",\"columnId\":4,\"columnName\":\"out_type\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictTy', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:52:57', 58);
INSERT INTO `sys_oper_log` VALUES (177, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"outOrder\",\"className\":\"OutOrder\",\"columns\":[{\"capJavaField\":\"OutOrderId\",\"columnComment\":\"出库单编号（主键）\",\"columnId\":1,\"columnName\":\"out_order_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"outOrderId\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 01:52:57\",\"usableColumn\":false},{\"capJavaField\":\"WarehouseId\",\"columnComment\":\"仓库编号\",\"columnId\":2,\"columnName\":\"warehouse_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"warehouseId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 01:52:57\",\"usableColumn\":false},{\"capJavaField\":\"OperatorId\",\"columnComment\":\"操作人（关联sys_user）\",\"columnId\":3,\"columnName\":\"operator_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"operatorId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 01:52:57\",\"usableColumn\":false},{\"capJavaField\":\"OutType\",\"columnComment\":\"出库类型（关联数据字典）\",\"columnId\":4,\"columnName\":\"out_type\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 23:53:17\",\"dictTy', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:54:11', 51);
INSERT INTO `sys_oper_log` VALUES (178, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"out_order\"}', NULL, 0, NULL, '2025-12-08 01:54:17', 264);
INSERT INTO `sys_oper_log` VALUES (179, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:58:27\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:58:27', 9);
INSERT INTO `sys_oper_log` VALUES (180, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:58:28\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:58:28', 5);
INSERT INTO `sys_oper_log` VALUES (181, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2041', '127.0.0.1', '内网IP', '2041', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:54', 26);
INSERT INTO `sys_oper_log` VALUES (182, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2042', '127.0.0.1', '内网IP', '2042', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:55', 13);
INSERT INTO `sys_oper_log` VALUES (183, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2043', '127.0.0.1', '内网IP', '2043', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:55', 15);
INSERT INTO `sys_oper_log` VALUES (184, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2044', '127.0.0.1', '内网IP', '2044', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:57', 19);
INSERT INTO `sys_oper_log` VALUES (185, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2045', '127.0.0.1', '内网IP', '2045', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:57', 10);
INSERT INTO `sys_oper_log` VALUES (186, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2040', '127.0.0.1', '内网IP', '2040', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:58', 11);
INSERT INTO `sys_oper_log` VALUES (187, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:59:41\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:59:41', 5);
INSERT INTO `sys_oper_log` VALUES (188, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 01:59:47\",\"operatorId\":1,\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"params\":{},\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( warehouse_id,             operator_id,                          total_amount,                                                    create_time )           values ( ?,             ?,                          ?,                                                    ? )\r\n### Cause: java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value\n; Field \'out_order_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'out_order_id\' doesn\'t have a default value', '2025-12-08 01:59:47', 5);
INSERT INTO `sys_oper_log` VALUES (189, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 02:30:06\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251208001\",\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"outType\":\"\",\"params\":{},\"status\":\"0\",\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order`, CONSTRAINT `fk_out_order_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`))\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( out_order_id,             warehouse_id,             operator_id,             out_type,             total_amount,             status,                                       create_time,                                       del_flag )           values ( ?,             ?,             ?,             ?,             ?,             ?,                                       ?,                                       ? )\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order`, CONSTRAINT `fk_out_order_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`))\n; Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order`, CONSTRAINT `fk_out_order_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`)); nested exception is java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order`, CONSTRAINT `fk_out_order_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`))', '2025-12-08 02:30:06', 272);
INSERT INTO `sys_oper_log` VALUES (190, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 02:30:10\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251208001\",\"outOrderItemList\":[{\"amount\":1,\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"outType\":\"\",\"params\":{},\"status\":\"0\",\"totalAmount\":1,\"warehouseId\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order`, CONSTRAINT `fk_out_order_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`))\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.OutOrderMapper.insertOutOrder-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order          ( out_order_id,             warehouse_id,             operator_id,             out_type,             total_amount,             status,                                       create_time,                                       del_flag )           values ( ?,             ?,             ?,             ?,             ?,             ?,                                       ?,                                       ? )\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order`, CONSTRAINT `fk_out_order_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`))\n; Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order`, CONSTRAINT `fk_out_order_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`)); nested exception is java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order`, CONSTRAINT `fk_out_order_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouse` (`warehouse_id`))', '2025-12-08 02:30:10', 20);
INSERT INTO `sys_oper_log` VALUES (191, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 02:34:07\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251208001\",\"outOrderItemList\":[{\"amount\":1,\"createTime\":\"2025-12-08 02:34:07\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251208001\",\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"outType\":\"\",\"params\":{},\"remark\":\"1\",\"status\":\"0\",\"totalAmount\":1,\"warehouseId\":\"WH001\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order_item( id, out_order_id, product_id, quantity, unit_price, amount, create_by, create_time, update_by, update_time, del_flag) values                        ( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))\n; Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`)); nested exception is java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))', '2025-12-08 02:34:07', 24);
INSERT INTO `sys_oper_log` VALUES (192, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 02:34:12\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251208001\",\"outOrderItemList\":[{\"amount\":1,\"createTime\":\"2025-12-08 02:34:12\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251208001\",\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"outType\":\"\",\"params\":{},\"remark\":\"1\",\"status\":\"0\",\"totalAmount\":1,\"warehouseId\":\"WH001\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order_item( id, out_order_id, product_id, quantity, unit_price, amount, create_by, create_time, update_by, update_time, del_flag) values                        ( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))\n; Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`)); nested exception is java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))', '2025-12-08 02:34:12', 16);
INSERT INTO `sys_oper_log` VALUES (193, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 02:34:20\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251208001\",\"outOrderItemList\":[{\"amount\":1,\"createTime\":\"2025-12-08 02:34:20\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251208001\",\"params\":{},\"productId\":\"1\",\"quantity\":1,\"unitPrice\":1}],\"outType\":\"\",\"params\":{},\"remark\":\"1\",\"status\":\"0\",\"totalAmount\":1,\"warehouseId\":\"WH001\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\OutOrderMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: insert into out_order_item( id, out_order_id, product_id, quantity, unit_price, amount, create_by, create_time, update_by, update_time, del_flag) values                        ( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))\n; Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`)); nested exception is java.sql.SQLIntegrityConstraintViolationException: Cannot add or update a child row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))', '2025-12-08 02:34:20', 20);
INSERT INTO `sys_oper_log` VALUES (194, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 03:02:32\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251208001\",\"outOrderItemList\":[{\"amount\":1,\"createTime\":\"2025-12-08 03:02:32\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251208001\",\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":1}],\"outType\":\"\",\"params\":{},\"status\":\"0\",\"totalAmount\":1,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 03:02:32', 16);
INSERT INTO `sys_oper_log` VALUES (195, '出库单管理', 3, 'com.ruoyi.warehouse.controller.OutOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/outOrder/CK20251208001', '127.0.0.1', '内网IP', '[\"CK20251208001\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 03:54:20', 44);
INSERT INTO `sys_oper_log` VALUES (196, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 04:27:29\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251208001\",\"outOrderItemList\":[{\"amount\":6999.00,\"createTime\":\"2025-12-08 04:27:29\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251208001\",\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"outType\":\"01\",\"params\":{},\"status\":\"0\",\"totalAmount\":6999.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 04:27:30', 48);
INSERT INTO `sys_oper_log` VALUES (197, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"出入库统计\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":2003,\"path\":\"warehouse\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 16:47:15', 58);
INSERT INTO `sys_oper_log` VALUES (198, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2046', '127.0.0.1', '内网IP', '2046', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 16:47:28', 27);
INSERT INTO `sys_oper_log` VALUES (199, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"D:\\\\cwenjian\\\\库房管理系统\\\\kufang-Vue3\\\\src\\\\views\\\\warehouse\\\\statistics\\\\inoutStats\\\\index.vue\",\"createBy\":\"admin\",\"icon\":\"dashboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"出入库统计\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2003,\"path\":\"warehouse\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 16:48:27', 31);
INSERT INTO `sys_oper_log` VALUES (200, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse\\\\statistics\\\\inoutStats\\\\index.vue\",\"createTime\":\"2025-12-08 16:48:27\",\"icon\":\"dashboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2047,\"menuName\":\"出入库统计\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2003,\"path\":\"warehouse\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 16:48:42', 19);
INSERT INTO `sys_oper_log` VALUES (201, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse\\\\statistics\\\\inoutStats\\\\index\",\"createTime\":\"2025-12-08 16:48:27\",\"icon\":\"dashboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2047,\"menuName\":\"出入库统计\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2003,\"path\":\"warehouse\",\"perms\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 16:49:50', 18);
INSERT INTO `sys_oper_log` VALUES (202, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse\\\\statistics\\\\inoutStats\\\\index\",\"createTime\":\"2025-12-08 16:48:27\",\"icon\":\"dashboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2047,\"menuName\":\"出入库统计\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2003,\"path\":\"warehouse\",\"perms\":\"warehouse:inoutStats:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 16:52:04', 18);
INSERT INTO `sys_oper_log` VALUES (203, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse\\\\statistics\\\\inoutStats\\\\index\",\"createTime\":\"2025-12-08 16:48:27\",\"icon\":\"dashboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2047,\"menuName\":\"出入库统计\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2003,\"path\":\"inoutStats\",\"perms\":\"warehouse:inoutStats:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 16:53:58', 16);
INSERT INTO `sys_oper_log` VALUES (204, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse\\\\statistics\\\\inoutStats\\\\index\",\"createTime\":\"2025-12-08 16:48:27\",\"icon\":\"dashboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2047,\"menuName\":\"出入库统计\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2003,\"path\":\"inoutStats\",\"perms\":\"warehouse:inoutStats:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 17:00:38', 26);
INSERT INTO `sys_oper_log` VALUES (205, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"inventory\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 17:02:22', 144);
INSERT INTO `sys_oper_log` VALUES (206, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"inventory\",\"className\":\"Inventory\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键ID\",\"columnId\":24,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-08 17:02:22\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ProductId\",\"columnComment\":\"商品编号\",\"columnId\":25,\"columnName\":\"product_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-08 17:02:22\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"productId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"WarehouseId\",\"columnComment\":\"仓库编号\",\"columnId\":26,\"columnName\":\"warehouse_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-08 17:02:22\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"warehouseId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StockNum\",\"columnComment\":\"当前库存（≥0）\",\"columnId\":27,\"columnName\":\"stock_num\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-08 17:02:22\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 17:03:45', 75);
INSERT INTO `sys_oper_log` VALUES (207, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"inventory\"}', NULL, 0, NULL, '2025-12-08 17:04:11', 287);
INSERT INTO `sys_oper_log` VALUES (208, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2049', '127.0.0.1', '内网IP', '2049', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 17:35:17', 25);
INSERT INTO `sys_oper_log` VALUES (209, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2050', '127.0.0.1', '内网IP', '2050', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 17:35:22', 19);
INSERT INTO `sys_oper_log` VALUES (210, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2051', '127.0.0.1', '内网IP', '2051', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 17:35:25', 20);
INSERT INTO `sys_oper_log` VALUES (211, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2052', '127.0.0.1', '内网IP', '2052', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 17:35:26', 13);
INSERT INTO `sys_oper_log` VALUES (212, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2053', '127.0.0.1', '内网IP', '2053', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 17:35:26', 13);
INSERT INTO `sys_oper_log` VALUES (213, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2048', '127.0.0.1', '内网IP', '2048', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 17:35:28', 20);
INSERT INTO `sys_oper_log` VALUES (214, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 18:55:31\",\"inOrderId\":16,\"inOrderItemList\":[{\"amount\":6999.00,\"inOrderId\":16,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251208002\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"warehouseId\":\"WH002\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 18:55:31', 123);
INSERT INTO `sys_oper_log` VALUES (215, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-08 18:55:31\",\"delFlag\":\"0\",\"inOrderId\":16,\"inOrderItemList\":[{\"amount\":6999,\"id\":8,\"inOrderId\":16,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251208002\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-08 19:12:44\",\"warehouseId\":\"WH002\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 19:12:45', 28);
INSERT INTO `sys_oper_log` VALUES (216, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-08 04:27:30\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251208001\",\"outOrderItemList\":[{\"amount\":6999,\"createTime\":\"2025-12-08 04:27:30\",\"delFlag\":\"0\",\"id\":5,\"outOrderId\":\"CK20251208001\",\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"outType\":\"01\",\"params\":{},\"status\":\"1\",\"totalAmount\":6999,\"updateBy\":\"\",\"updateTime\":\"2025-12-09 14:36:14\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 14:36:14', 74);
INSERT INTO `sys_oper_log` VALUES (217, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-08 01:47:40\",\"delFlag\":\"0\",\"inOrderId\":15,\"inOrderItemList\":[{\"amount\":17998,\"id\":7,\"inOrderId\":15,\"params\":{},\"productId\":\"P002\",\"quantity\":2,\"unitPrice\":8999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251208001\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"SUP002\",\"totalAmount\":17998.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-09 15:22:02\",\"warehouseId\":\"WH002\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 15:22:02', 40);
INSERT INTO `sys_oper_log` VALUES (218, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-07 23:52:04\",\"delFlag\":\"0\",\"inOrderId\":14,\"inOrderItemList\":[{\"amount\":6999,\"id\":6,\"inOrderId\":14,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999},{\"amount\":26997.00,\"inOrderId\":14,\"params\":{},\"productId\":\"P002\",\"quantity\":3,\"unitPrice\":8999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251207002\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":33996.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-09 15:35:48\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 15:35:48', 33);
INSERT INTO `sys_oper_log` VALUES (219, '入库管理', 3, 'com.ruoyi.warehouse.controller.InOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/inOrder/16', '127.0.0.1', '内网IP', '[16]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 15:36:04', 32);
INSERT INTO `sys_oper_log` VALUES (220, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-09 15:36:16\",\"inOrderId\":17,\"inOrderItemList\":[{\"amount\":26997.00,\"inOrderId\":17,\"params\":{},\"productId\":\"P002\",\"quantity\":3,\"unitPrice\":8999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251209001\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":26997.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 15:36:16', 32);
INSERT INTO `sys_oper_log` VALUES (221, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-07 23:52:04\",\"delFlag\":\"0\",\"inOrderId\":14,\"inOrderItemList\":[{\"amount\":6999,\"id\":11,\"inOrderId\":14,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999},{\"amount\":26997,\"id\":12,\"inOrderId\":14,\"params\":{},\"productId\":\"P002\",\"quantity\":3,\"unitPrice\":8999},{\"amount\":389.00,\"inOrderId\":14,\"params\":{},\"productId\":\"P003\",\"quantity\":1,\"unitPrice\":389}],\"operatorId\":\"1\",\"orderCode\":\"RK20251207002\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":34385.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-09 15:42:23\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 15:42:23', 20);
INSERT INTO `sys_oper_log` VALUES (222, '商品信息', 1, 'com.ruoyi.warehouse.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/product', '127.0.0.1', '内网IP', '{\"category\":\"4\",\"createTime\":\"2025-12-09 15:59:07\",\"params\":{},\"price\":10,\"productName\":\"薯条\",\"unit\":\"斤\",\"warningNum\":10}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.ProductMapper.insertProduct-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into product          ( product_name,                          unit,             price,             category,             warning_num,                                       create_time )           values ( ?,                          ?,             ?,             ?,             ?,                                       ? )\r\n### Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\n; Field \'product_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'product_id\' doesn\'t have a default value', '2025-12-09 15:59:07', 136);
INSERT INTO `sys_oper_log` VALUES (223, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/statistics/inoutStats/index\",\"createTime\":\"2025-12-08 16:48:27\",\"icon\":\"dashboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2047,\"menuName\":\"出入库统计\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2003,\"path\":\"inoutStats\",\"perms\":\"warehouse:inoutStats:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 17:34:17', 44);
INSERT INTO `sys_oper_log` VALUES (224, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"warehouse/statistics/stockStats/index\",\"createBy\":\"admin\",\"icon\":\"dashboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"库存统计\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":2003,\"path\":\"stockStats\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 17:39:04', 19);
INSERT INTO `sys_oper_log` VALUES (225, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-09 18:12:12\",\"inOrderId\":18,\"inOrderItemList\":[{\"amount\":6999.00,\"inOrderId\":18,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251209002\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 18:12:12', 73);
INSERT INTO `sys_oper_log` VALUES (226, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-09 18:12:12\",\"delFlag\":\"0\",\"inOrderId\":18,\"inOrderItemList\":[{\"amount\":6999,\"id\":17,\"inOrderId\":18,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251209002\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-09 18:13:32\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 18:13:32', 30);
INSERT INTO `sys_oper_log` VALUES (227, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-09 18:14:56\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251209001\",\"outOrderItemList\":[{\"amount\":6999.00,\"createTime\":\"2025-12-09 18:14:56\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251209001\",\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"outType\":\"02\",\"params\":{},\"status\":\"0\",\"totalAmount\":6999.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 18:14:56', 60);
INSERT INTO `sys_oper_log` VALUES (228, '出库单管理', 5, 'com.ruoyi.warehouse.controller.OutOrderController.export()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/export', '127.0.0.1', '内网IP', '{\"pageSize\":\"10\",\"pageNum\":\"1\"}', NULL, 0, NULL, '2025-12-09 18:15:00', 1062);
INSERT INTO `sys_oper_log` VALUES (229, '商品信息', 3, 'com.ruoyi.warehouse.controller.ProductController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/product/P001', '127.0.0.1', '内网IP', '[\"P001\"]', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot delete or update a parent row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.ProductMapper.deleteProductByProductIds-Inline\r\n### The error occurred while setting parameters\r\n### SQL: delete from product where product_id in           (               ?          )\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Cannot delete or update a parent row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))\n; Cannot delete or update a parent row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`)); nested exception is java.sql.SQLIntegrityConstraintViolationException: Cannot delete or update a parent row: a foreign key constraint fails (`ry_vue`.`out_order_item`, CONSTRAINT `fk_out_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`))', '2025-12-09 18:16:15', 101);
INSERT INTO `sys_oper_log` VALUES (230, '用户管理', 3, 'com.ruoyi.web.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/user/2', '127.0.0.1', '内网IP', '[2]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 18:35:02', 41);
INSERT INTO `sys_oper_log` VALUES (231, '库存管理', 5, 'com.ruoyi.warehouse.controller.InventoryController.export()', 'POST', 1, 'admin', '研发部门', '/warehouse/inventory/export', '127.0.0.1', '内网IP', '{\"pageSize\":\"10\",\"pageNum\":\"1\"}', NULL, 0, NULL, '2025-12-12 18:36:04', 970);
INSERT INTO `sys_oper_log` VALUES (232, '商品信息', 1, 'com.ruoyi.warehouse.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/product', '127.0.0.1', '内网IP', '{\"category\":\"2\",\"createTime\":\"2025-12-14 02:56:26\",\"delFlag\":\"\",\"params\":{},\"price\":2,\"productName\":\"2\",\"remark\":\"2\",\"spec\":\"2\",\"unit\":\"2\",\"warningNum\":2}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.ProductMapper.insertProduct-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into product          ( product_name,             spec,             unit,             price,             category,             warning_num,             remark,                          create_time,                                       del_flag )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,                                       ? )\r\n### Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\n; Field \'product_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'product_id\' doesn\'t have a default value', '2025-12-14 02:56:26', 121);
INSERT INTO `sys_oper_log` VALUES (233, '商品信息', 1, 'com.ruoyi.warehouse.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/product', '127.0.0.1', '内网IP', '{\"category\":\"1\",\"createTime\":\"2025-12-15 16:26:07\",\"delFlag\":\"1\",\"params\":{},\"price\":1,\"productName\":\"1\",\"remark\":\"1\",\"spec\":\"1\",\"unit\":\"1\",\"warningNum\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.ProductMapper.insertProduct-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into product          ( product_name,             spec,             unit,             price,             category,             warning_num,             remark,                          create_time,                                       del_flag )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,                                       ? )\r\n### Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\n; Field \'product_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'product_id\' doesn\'t have a default value', '2025-12-15 16:26:07', 100);
INSERT INTO `sys_oper_log` VALUES (234, '商品信息', 1, 'com.ruoyi.warehouse.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/product', '127.0.0.1', '内网IP', '{\"category\":\"1\",\"createTime\":\"2025-12-15 16:28:32\",\"delFlag\":\"1\",\"params\":{},\"price\":1,\"productName\":\"1\",\"remark\":\"1\",\"spec\":\"1\",\"unit\":\"1\",\"warningNum\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.ProductMapper.insertProduct-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into product          ( product_name,             spec,             unit,             price,             category,             warning_num,             remark,                          create_time,                                       del_flag )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,                                       ? )\r\n### Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\n; Field \'product_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'product_id\' doesn\'t have a default value', '2025-12-15 16:28:32', 6);
INSERT INTO `sys_oper_log` VALUES (235, '商品信息', 1, 'com.ruoyi.warehouse.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/product', '127.0.0.1', '内网IP', '{\"category\":\"1\",\"createTime\":\"2025-12-15 17:08:18\",\"delFlag\":\"0\",\"params\":{},\"price\":1,\"productName\":\"1\",\"remark\":\"1\",\"spec\":\"1\",\"unit\":\"1\",\"warningNum\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.ProductMapper.insertProduct-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into product          ( product_name,             spec,             unit,             price,             category,             warning_num,             remark,                          create_time,                                       del_flag )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,                          ?,                                       ? )\r\n### Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\n; Field \'product_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'product_id\' doesn\'t have a default value', '2025-12-15 17:08:18', 10);
INSERT INTO `sys_oper_log` VALUES (236, '商品信息', 1, 'com.ruoyi.warehouse.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/product', '127.0.0.1', '内网IP', '{\"category\":\"1\",\"createTime\":\"2025-12-15 17:15:48\",\"delFlag\":\"0\",\"params\":{},\"price\":1,\"productName\":\"1\",\"spec\":\"1\",\"unit\":\"1\",\"warningNum\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.ProductMapper.insertProduct-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into product          ( product_name,             spec,             unit,             price,             category,             warning_num,                                       create_time,                                       del_flag )           values ( ?,             ?,             ?,             ?,             ?,             ?,                                       ?,                                       ? )\r\n### Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\n; Field \'product_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'product_id\' doesn\'t have a default value', '2025-12-15 17:15:48', 9);
INSERT INTO `sys_oper_log` VALUES (237, '商品信息', 1, 'com.ruoyi.warehouse.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/product', '127.0.0.1', '内网IP', '{\"category\":\"1\",\"createTime\":\"2025-12-15 17:16:25\",\"delFlag\":\"0\",\"params\":{},\"price\":1,\"productName\":\"1\",\"spec\":\"1\",\"unit\":\"1\",\"warningNum\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.ProductMapper.insertProduct-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into product          ( product_name,             spec,             unit,             price,             category,             warning_num,                                       create_time,                                       del_flag )           values ( ?,             ?,             ?,             ?,             ?,             ?,                                       ?,                                       ? )\r\n### Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\n; Field \'product_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'product_id\' doesn\'t have a default value', '2025-12-15 17:16:25', 6);
INSERT INTO `sys_oper_log` VALUES (238, '商品信息', 1, 'com.ruoyi.warehouse.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/product', '127.0.0.1', '内网IP', '{\"category\":\"1\",\"createTime\":\"2025-12-15 17:32:26\",\"delFlag\":\"0\",\"params\":{},\"price\":1,\"productName\":\"1\",\"spec\":\"1\",\"unit\":\"1\",\"warningNum\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.ProductMapper.insertProduct-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into product          ( product_name,             spec,             unit,             price,             category,             warning_num,                                       create_time,                                       del_flag )           values ( ?,             ?,             ?,             ?,             ?,             ?,                                       ?,                                       ? )\r\n### Cause: java.sql.SQLException: Field \'product_id\' doesn\'t have a default value\n; Field \'product_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'product_id\' doesn\'t have a default value', '2025-12-15 17:32:27', 7);
INSERT INTO `sys_oper_log` VALUES (239, '商品信息', 1, 'com.ruoyi.warehouse.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/product', '127.0.0.1', '内网IP', '{\"category\":\"1\",\"createTime\":\"2025-12-15 17:39:56\",\"delFlag\":\"0\",\"params\":{},\"price\":1,\"productId\":\"P031\",\"productName\":\"1\",\"spec\":\"1\",\"unit\":\"1\",\"warningNum\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-15 17:39:56', 134);
INSERT INTO `sys_oper_log` VALUES (240, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-09 15:36:16\",\"delFlag\":\"0\",\"inOrderId\":17,\"inOrderItemList\":[{\"amount\":26997,\"id\":13,\"inOrderId\":17,\"params\":{},\"productId\":\"P002\",\"quantity\":3,\"unitPrice\":8999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251209001\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"SUP001\",\"totalAmount\":26997.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-15 18:42:57\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-15 18:42:57', 199);
INSERT INTO `sys_oper_log` VALUES (241, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-16 13:30:50', 37);
INSERT INTO `sys_oper_log` VALUES (242, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-16 13:30:56', 13);
INSERT INTO `sys_oper_log` VALUES (243, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-16 18:11:06', 48);
INSERT INTO `sys_oper_log` VALUES (244, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-16 18:23:10', 13);
INSERT INTO `sys_oper_log` VALUES (245, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-16 18:47:21', 49);
INSERT INTO `sys_oper_log` VALUES (246, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/15', '127.0.0.1', '内网IP', '15', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-16 18:47:26', 13);
INSERT INTO `sys_oper_log` VALUES (247, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-16 18:47:44', 12);
INSERT INTO `sys_oper_log` VALUES (248, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-17 18:38:36', 55);
INSERT INTO `sys_oper_log` VALUES (249, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-17 18:43:10', 14);
INSERT INTO `sys_oper_log` VALUES (250, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-17 18:54:32', 43);
INSERT INTO `sys_oper_log` VALUES (251, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-18 05:38:33', 86);
INSERT INTO `sys_oper_log` VALUES (252, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: nested exception is org.apache.ibatis.binding.BindingException: Parameter \'productId\' not found. Available parameters are [arg1, arg0, param1, param2]\",\"code\":500}', 0, NULL, '2025-12-18 05:57:29', 47);
INSERT INTO `sys_oper_log` VALUES (253, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: \\r\\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'available_stock\' in \'field list\'\\r\\n### The error may exist in file [D:\\\\cwenjian\\\\库房管理系统\\\\kufang-Java\\\\ruoyi-admin\\\\target\\\\classes\\\\mapper\\\\warehouse\\\\InventoryMapper.xml]\\r\\n### The error may involve com.ruoyi.warehouse.mapper.InventoryMapper.insertInventory-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into inventory          ( product_id,                                       warehouse_id,                                       stock_num,             safety_stock,             locked_stock,             available_stock,             unit,             create_by,             create_time )           values ( ?,                                       ?,                                       ?,             ?,             ?,             ?,             ?,             ?,             ? )\\r\\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'available_stock\' in \'field list\'\\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'available_stock\' in \'field list\'\",\"code\":500}', 0, NULL, '2025-12-18 06:01:06', 158);
INSERT INTO `sys_oper_log` VALUES (254, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"入库失败: \\r\\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'available_stock\' in \'field list\'\\r\\n### The error may exist in file [D:\\\\cwenjian\\\\库房管理系统\\\\kufang-Java\\\\ruoyi-admin\\\\target\\\\classes\\\\mapper\\\\warehouse\\\\InventoryMapper.xml]\\r\\n### The error may involve com.ruoyi.warehouse.mapper.InventoryMapper.insertInventory-Inline\\r\\n### The error occurred while setting parameters\\r\\n### SQL: insert into inventory          ( product_id,                                       warehouse_id,                                       stock_num,             safety_stock,             locked_stock,             available_stock,             unit,             create_by,             create_time )           values ( ?,                                       ?,                                       ?,             ?,             ?,             ?,             ?,             ?,             ? )\\r\\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'available_stock\' in \'field list\'\\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'available_stock\' in \'field list\'\",\"code\":500}', 0, NULL, '2025-12-18 06:01:16', 16);
INSERT INTO `sys_oper_log` VALUES (255, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/17', '127.0.0.1', '内网IP', '17', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 06:04:47', 85);
INSERT INTO `sys_oper_log` VALUES (256, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/15', '127.0.0.1', '内网IP', '15', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 06:30:26', 31);
INSERT INTO `sys_oper_log` VALUES (257, '出库单管理', 3, 'com.ruoyi.warehouse.controller.OutOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/outOrder/CK20251209001', '127.0.0.1', '内网IP', '[\"CK20251209001\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 07:36:43', 33);
INSERT INTO `sys_oper_log` VALUES (258, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-07 23:52:04\",\"delFlag\":\"0\",\"inOrderId\":14,\"inOrderItemList\":[{\"amount\":6999,\"id\":14,\"inOrderId\":14,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999},{\"amount\":26997,\"id\":15,\"inOrderId\":14,\"params\":{},\"productId\":\"P002\",\"quantity\":3,\"unitPrice\":8999},{\"amount\":389,\"id\":16,\"inOrderId\":14,\"params\":{},\"productId\":\"P003\",\"quantity\":1,\"unitPrice\":389}],\"operatorId\":\"1\",\"orderCode\":\"RK20251207002\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"SUP001\",\"totalAmount\":34385.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-18 07:46:05\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 07:46:05', 61);
INSERT INTO `sys_oper_log` VALUES (259, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/14', '127.0.0.1', '内网IP', '14', '{\"msg\":\"入库失败: Cannot invoke \\\"java.lang.Long.longValue()\\\" because the return value of \\\"com.ruoyi.warehouse.domain.Inventory.getStockNum()\\\" is null\",\"code\":500}', 0, NULL, '2025-12-18 07:46:07', 20);
INSERT INTO `sys_oper_log` VALUES (260, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/14', '127.0.0.1', '内网IP', '14', '{\"msg\":\"入库失败: Cannot invoke \\\"java.lang.Long.longValue()\\\" because the return value of \\\"com.ruoyi.warehouse.domain.Inventory.getStockNum()\\\" is null\",\"code\":500}', 0, NULL, '2025-12-18 07:46:12', 30);
INSERT INTO `sys_oper_log` VALUES (261, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-09 18:12:12\",\"delFlag\":\"0\",\"inOrderId\":18,\"inOrderItemList\":[{\"amount\":6999,\"id\":18,\"inOrderId\":18,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251209002\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-18 07:46:21\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 07:46:21', 21);
INSERT INTO `sys_oper_log` VALUES (262, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/18', '127.0.0.1', '内网IP', '18', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 07:46:24', 20);
INSERT INTO `sys_oper_log` VALUES (263, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-18 07:47:13\",\"inOrderId\":19,\"inOrderItemList\":[{\"amount\":6999.00,\"inOrderId\":19,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"11\",\"orderCode\":\"RK20251218001\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"warehouseId\":\"WH002\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 07:47:13', 23);
INSERT INTO `sys_oper_log` VALUES (264, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-18 07:47:13\",\"delFlag\":\"0\",\"inOrderId\":19,\"inOrderItemList\":[{\"amount\":6999,\"id\":24,\"inOrderId\":19,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"11\",\"orderCode\":\"RK20251218001\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-18 07:47:26\",\"warehouseId\":\"WH002\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 07:47:26', 21);
INSERT INTO `sys_oper_log` VALUES (265, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/19', '127.0.0.1', '内网IP', '19', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 07:47:28', 21);
INSERT INTO `sys_oper_log` VALUES (266, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-18 07:50:54\",\"delFlag\":\"0\",\"operatorId\":11,\"outOrderId\":\"CK20251218001\",\"outOrderItemList\":[{\"amount\":0.01,\"createTime\":\"2025-12-18 07:50:54\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251218001\",\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":0.01}],\"outType\":\"\",\"params\":{},\"status\":\"0\",\"totalAmount\":0.01,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 07:50:54', 39);
INSERT INTO `sys_oper_log` VALUES (267, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-18 07:50:54\",\"delFlag\":\"0\",\"operatorId\":11,\"outOrderId\":\"CK20251218001\",\"outOrderItemList\":[{\"amount\":0.01,\"createTime\":\"2025-12-18 07:50:54\",\"delFlag\":\"0\",\"id\":7,\"outOrderId\":\"CK20251218001\",\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":0.01}],\"outType\":\"\",\"params\":{},\"status\":\"1\",\"totalAmount\":0.01,\"updateBy\":\"\",\"updateTime\":\"2025-12-18 07:51:04\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 07:51:04', 28);
INSERT INTO `sys_oper_log` VALUES (268, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-18 08:22:05\",\"delFlag\":\"0\",\"operatorId\":111,\"outOrderId\":\"CK20251218002\",\"outOrderItemList\":[{\"amount\":6999.00,\"createTime\":\"2025-12-18 08:22:05\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251218002\",\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"outType\":\"03\",\"params\":{},\"status\":\"0\",\"totalAmount\":6999.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 08:22:05', 78);
INSERT INTO `sys_oper_log` VALUES (269, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-18 08:22:05\",\"delFlag\":\"0\",\"operatorId\":111,\"outOrderId\":\"CK20251218002\",\"outOrderItemList\":[{\"amount\":6999,\"createTime\":\"2025-12-18 08:22:05\",\"delFlag\":\"0\",\"id\":8,\"outOrderId\":\"CK20251218002\",\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"outType\":\"03\",\"params\":{},\"status\":\"1\",\"totalAmount\":6999,\"updateBy\":\"\",\"updateTime\":\"2025-12-18 08:25:23\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 08:25:23', 34);
INSERT INTO `sys_oper_log` VALUES (270, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/14', '127.0.0.1', '内网IP', '14', '{\"msg\":\"入库失败: Cannot invoke \\\"java.lang.Long.longValue()\\\" because the return value of \\\"com.ruoyi.warehouse.domain.Inventory.getStockNum()\\\" is null\",\"code\":500}', 0, NULL, '2025-12-18 08:33:58', 36);
INSERT INTO `sys_oper_log` VALUES (271, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/14', '127.0.0.1', '内网IP', '14', '{\"msg\":\"入库失败: Cannot invoke \\\"java.lang.Long.longValue()\\\" because the return value of \\\"com.ruoyi.warehouse.domain.Inventory.getStockNum()\\\" is null\",\"code\":500}', 0, NULL, '2025-12-18 08:35:17', 15);
INSERT INTO `sys_oper_log` VALUES (272, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-18 08:35:41\",\"inOrderId\":20,\"inOrderItemList\":[{\"amount\":389.00,\"inOrderId\":20,\"params\":{},\"productId\":\"P003\",\"quantity\":1,\"unitPrice\":389}],\"operatorId\":\"1\",\"orderCode\":\"RK20251218002\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP002\",\"totalAmount\":389.00,\"warehouseId\":\"WH003\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 08:35:41', 42);
INSERT INTO `sys_oper_log` VALUES (273, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/14', '127.0.0.1', '内网IP', '14', '{\"msg\":\"入库失败: Cannot invoke \\\"java.lang.Long.longValue()\\\" because the return value of \\\"com.ruoyi.warehouse.domain.Inventory.getStockNum()\\\" is null\",\"code\":500}', 0, NULL, '2025-12-18 08:39:11', 14);
INSERT INTO `sys_oper_log` VALUES (274, '入库管理', 3, 'com.ruoyi.warehouse.controller.InOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/inOrder/20', '127.0.0.1', '内网IP', '[20]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 08:39:17', 28);
INSERT INTO `sys_oper_log` VALUES (275, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-18 08:39:41\",\"inOrderId\":21,\"inOrderItemList\":[{\"amount\":20997.00,\"inOrderId\":21,\"params\":{},\"productId\":\"P001\",\"quantity\":3,\"unitPrice\":6999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251218002\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":20997.00,\"warehouseId\":\"WH003\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 08:39:41', 17);
INSERT INTO `sys_oper_log` VALUES (276, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-18 08:39:41\",\"delFlag\":\"0\",\"inOrderId\":21,\"inOrderItemList\":[{\"amount\":20997,\"id\":27,\"inOrderId\":21,\"params\":{},\"productId\":\"P001\",\"quantity\":3,\"unitPrice\":6999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251218002\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"SUP001\",\"totalAmount\":20997.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-18 08:39:46\",\"warehouseId\":\"WH003\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 08:39:46', 23);
INSERT INTO `sys_oper_log` VALUES (277, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/21', '127.0.0.1', '内网IP', '21', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 08:39:48', 29);
INSERT INTO `sys_oper_log` VALUES (278, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-18 08:40:41\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251218003\",\"outOrderItemList\":[{\"amount\":20997.00,\"createTime\":\"2025-12-18 08:40:41\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251218003\",\"params\":{},\"productId\":\"P001\",\"quantity\":3,\"unitPrice\":6999}],\"outType\":\"01\",\"params\":{},\"status\":\"0\",\"totalAmount\":20997.00,\"warehouseId\":\"WH003\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 08:40:41', 25);
INSERT INTO `sys_oper_log` VALUES (279, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/14', '127.0.0.1', '内网IP', '14', '{\"msg\":\"入库失败: Cannot invoke \\\"java.lang.Long.longValue()\\\" because the return value of \\\"com.ruoyi.warehouse.domain.Inventory.getStockNum()\\\" is null\",\"code\":500}', 0, NULL, '2025-12-18 18:18:26', 73);
INSERT INTO `sys_oper_log` VALUES (280, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-18 18:20:03\",\"inOrderId\":22,\"inOrderItemList\":[{\"amount\":6999.00,\"inOrderId\":22,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"111\",\"orderCode\":\"RK20251218003\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"warehouseId\":\"WH003\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 18:20:03', 53);
INSERT INTO `sys_oper_log` VALUES (281, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-18 18:20:03\",\"delFlag\":\"0\",\"inOrderId\":22,\"inOrderItemList\":[{\"amount\":6999,\"id\":29,\"inOrderId\":22,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"111\",\"orderCode\":\"RK20251218003\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-18 18:27:52\",\"warehouseId\":\"WH003\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 18:27:52', 36);
INSERT INTO `sys_oper_log` VALUES (282, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/22', '127.0.0.1', '内网IP', '22', '{\"msg\":\"入库失败: Cannot invoke \\\"java.lang.Long.longValue()\\\" because the return value of \\\"com.ruoyi.warehouse.domain.Inventory.getStockNum()\\\" is null\",\"code\":500}', 0, NULL, '2025-12-18 18:31:23', 17);
INSERT INTO `sys_oper_log` VALUES (283, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/14', '127.0.0.1', '内网IP', '14', '{\"msg\":\"入库失败: Cannot invoke \\\"java.lang.Long.longValue()\\\" because the return value of \\\"com.ruoyi.warehouse.domain.Inventory.getStockNum()\\\" is null\",\"code\":500}', 0, NULL, '2025-12-18 18:31:26', 13);
INSERT INTO `sys_oper_log` VALUES (284, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/14', '127.0.0.1', '内网IP', '14', '{\"msg\":\"入库失败: Cannot invoke \\\"java.lang.Long.longValue()\\\" because the return value of \\\"com.ruoyi.warehouse.domain.Inventory.getStockNum()\\\" is null\",\"code\":500}', 0, NULL, '2025-12-18 18:31:33', 12);
INSERT INTO `sys_oper_log` VALUES (285, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/22', '127.0.0.1', '内网IP', '22', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 18:35:39', 44);
INSERT INTO `sys_oper_log` VALUES (286, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/14', '127.0.0.1', '内网IP', '14', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 18:35:41', 44);
INSERT INTO `sys_oper_log` VALUES (287, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-18 18:45:06\",\"inOrderId\":23,\"inOrderItemList\":[{\"amount\":199.00,\"inOrderId\":23,\"params\":{},\"productId\":\"P006\",\"quantity\":1,\"unitPrice\":199}],\"operatorId\":\"1\",\"orderCode\":\"RK20251218004\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":199.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 18:45:06', 34);
INSERT INTO `sys_oper_log` VALUES (288, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-18 18:45:06\",\"delFlag\":\"0\",\"inOrderId\":23,\"inOrderItemList\":[{\"amount\":199,\"id\":31,\"inOrderId\":23,\"params\":{},\"productId\":\"P006\",\"quantity\":1,\"unitPrice\":199}],\"operatorId\":\"1\",\"orderCode\":\"RK20251218004\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"SUP001\",\"totalAmount\":199.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-18 18:45:12\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 18:45:12', 19);
INSERT INTO `sys_oper_log` VALUES (289, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/23', '127.0.0.1', '内网IP', '23', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 18:45:14', 23);
INSERT INTO `sys_oper_log` VALUES (290, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-18 18:58:15\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251218004\",\"outOrderItemList\":[{\"amount\":389.00,\"createTime\":\"2025-12-18 18:58:15\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251218004\",\"params\":{},\"productId\":\"P003\",\"quantity\":1,\"unitPrice\":389}],\"outType\":\"\",\"params\":{},\"status\":\"0\",\"totalAmount\":389.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 18:58:16', 59);
INSERT INTO `sys_oper_log` VALUES (291, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-18 18:58:16\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251218004\",\"outOrderItemList\":[{\"amount\":389,\"createTime\":\"2025-12-18 18:58:16\",\"delFlag\":\"0\",\"id\":10,\"outOrderId\":\"CK20251218004\",\"params\":{},\"productId\":\"P003\",\"quantity\":1,\"unitPrice\":389}],\"outType\":\"\",\"params\":{},\"status\":\"1\",\"totalAmount\":389,\"updateBy\":\"\",\"updateTime\":\"2025-12-18 18:58:23\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-18 18:58:23', 22);
INSERT INTO `sys_oper_log` VALUES (292, '入库管理', 1, 'com.ruoyi.warehouse.controller.InOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-19 02:06:45\",\"inOrderId\":24,\"inOrderItemList\":[{\"amount\":6999.00,\"inOrderId\":24,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251219001\",\"params\":{},\"status\":\"未审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-19 02:06:45', 68);
INSERT INTO `sys_oper_log` VALUES (293, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-19 02:06:45\",\"delFlag\":\"0\",\"inOrderId\":24,\"inOrderItemList\":[{\"amount\":6999,\"id\":33,\"inOrderId\":24,\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"operatorId\":\"1\",\"orderCode\":\"RK20251219001\",\"params\":{},\"status\":\"已审核\",\"supplierId\":\"SUP001\",\"totalAmount\":6999.00,\"updateBy\":\"\",\"updateTime\":\"2025-12-19 02:06:53\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-19 02:06:53', 30);
INSERT INTO `sys_oper_log` VALUES (294, '入库管理', 2, 'com.ruoyi.warehouse.controller.InOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/inOrder/execute/24', '127.0.0.1', '内网IP', '24', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-19 02:06:55', 31);
INSERT INTO `sys_oper_log` VALUES (295, '供应商信息', 1, 'com.ruoyi.warehouse.controller.SupplierController.add()', 'POST', 1, 'admin', '研发部门', '/system/supplier', '127.0.0.1', '内网IP', '{\"address\":\"1\",\"contactPerson\":\"1\",\"createTime\":\"2025-12-19 02:40:33\",\"params\":{},\"phone\":\"18752917609\",\"remark\":\"1\",\"supplierName\":\"字节跳动\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'supplier_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\SupplierMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.SupplierMapper.insertSupplier-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into supplier          ( supplier_name,             contact_person,             phone,             address,             remark,                          create_time )           values ( ?,             ?,             ?,             ?,             ?,                          ? )\r\n### Cause: java.sql.SQLException: Field \'supplier_id\' doesn\'t have a default value\n; Field \'supplier_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'supplier_id\' doesn\'t have a default value', '2025-12-19 02:40:33', 155);
INSERT INTO `sys_oper_log` VALUES (296, '供应商信息', 1, 'com.ruoyi.warehouse.controller.SupplierController.add()', 'POST', 1, 'admin', '研发部门', '/system/supplier', '127.0.0.1', '内网IP', '{\"address\":\"1\",\"contactPerson\":\"1\",\"createTime\":\"2025-12-19 03:03:17\",\"params\":{},\"phone\":\"1\",\"remark\":\"1\",\"supplierId\":\"6d413193387c49af93ce36322c4c8ecc\",\"supplierName\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'supplier_id\' at row 1\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\SupplierMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.SupplierMapper.insertSupplier-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into supplier          ( supplier_id,             supplier_name,             contact_person,             phone,             address,             remark,                          create_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,                          ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'supplier_id\' at row 1\n; Data truncation: Data too long for column \'supplier_id\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'supplier_id\' at row 1', '2025-12-19 03:03:17', 36);
INSERT INTO `sys_oper_log` VALUES (297, '供应商信息', 1, 'com.ruoyi.warehouse.controller.SupplierController.add()', 'POST', 1, 'admin', '研发部门', '/system/supplier', '127.0.0.1', '内网IP', '{\"address\":\"1\",\"contactPerson\":\"18752917609\",\"createTime\":\"2025-12-19 03:03:29\",\"params\":{},\"phone\":\"1\",\"remark\":\"1\",\"supplierId\":\"7e77e943405348d6b86b34ca9f048b06\",\"supplierName\":\"1\"}', NULL, 1, '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'supplier_id\' at row 1\r\n### The error may exist in file [D:\\cwenjian\\库房管理系统\\kufang-Java\\ruoyi-admin\\target\\classes\\mapper\\warehouse\\SupplierMapper.xml]\r\n### The error may involve com.ruoyi.warehouse.mapper.SupplierMapper.insertSupplier-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into supplier          ( supplier_id,             supplier_name,             contact_person,             phone,             address,             remark,                          create_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,                          ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'supplier_id\' at row 1\n; Data truncation: Data too long for column \'supplier_id\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'supplier_id\' at row 1', '2025-12-19 03:03:29', 5);
INSERT INTO `sys_oper_log` VALUES (298, '供应商信息', 1, 'com.ruoyi.warehouse.controller.SupplierController.add()', 'POST', 1, 'admin', '研发部门', '/system/supplier', '127.0.0.1', '内网IP', '{\"address\":\"1\",\"contactPerson\":\"1\",\"createTime\":\"2025-12-19 03:09:12\",\"params\":{},\"phone\":\"1\",\"supplierId\":\"SUP009\",\"supplierName\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-19 03:09:12', 28);
INSERT INTO `sys_oper_log` VALUES (299, '仓库信息', 1, 'com.ruoyi.warehouse.controller.WarehouseController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/warehouse', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-19 03:14:48\",\"location\":\"1\",\"params\":{},\"phone\":\"1\",\"warehouseId\":\"WH007\",\"warehouseName\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-19 03:14:48', 25);
INSERT INTO `sys_oper_log` VALUES (300, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251218004', '127.0.0.1', '内网IP', '\"CK20251218004\"', '{\"msg\":\"出库失败: 锁定库存不足，锁定库存：0\",\"code\":500}', 0, NULL, '2025-12-19 03:18:43', 13);
INSERT INTO `sys_oper_log` VALUES (301, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251218004', '127.0.0.1', '内网IP', '\"CK20251218004\"', '{\"msg\":\"出库失败: 锁定库存不足，锁定库存：0\",\"code\":500}', 0, NULL, '2025-12-19 03:18:50', 13);
INSERT INTO `sys_oper_log` VALUES (302, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251208001', '127.0.0.1', '内网IP', '\"CK20251208001\"', '{\"msg\":\"出库失败: 锁定库存不足，锁定库存：0\",\"code\":500}', 0, NULL, '2025-12-19 03:18:54', 10);
INSERT INTO `sys_oper_log` VALUES (303, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251208001', '127.0.0.1', '内网IP', '\"CK20251208001\"', '{\"msg\":\"出库失败: 锁定库存不足，锁定库存：0\",\"code\":500}', 0, NULL, '2025-12-19 03:19:00', 11);
INSERT INTO `sys_oper_log` VALUES (304, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-19 03:31:09\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251219001\",\"outOrderItemList\":[{\"amount\":8999.00,\"createTime\":\"2025-12-19 03:31:09\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251219001\",\"params\":{},\"productId\":\"P002\",\"quantity\":1,\"unitPrice\":8999}],\"outType\":\"01\",\"params\":{},\"status\":\"0\",\"totalAmount\":8999.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-19 03:31:09', 55);
INSERT INTO `sys_oper_log` VALUES (305, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-19 03:31:10\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251219001\",\"outOrderItemList\":[{\"amount\":8999,\"createTime\":\"2025-12-19 03:31:10\",\"delFlag\":\"0\",\"id\":11,\"outOrderId\":\"CK20251219001\",\"params\":{},\"productId\":\"P002\",\"quantity\":1,\"unitPrice\":8999}],\"outType\":\"01\",\"params\":{},\"status\":\"1\",\"totalAmount\":8999,\"updateBy\":\"\",\"updateTime\":\"2025-12-19 03:31:18\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-19 03:31:18', 33);
INSERT INTO `sys_oper_log` VALUES (306, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251219001', '127.0.0.1', '内网IP', '\"CK20251219001\"', '{\"msg\":\"出库失败: 锁定库存不足，锁定库存：0\",\"code\":500}', 0, NULL, '2025-12-19 03:31:20', 12);
INSERT INTO `sys_oper_log` VALUES (307, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251219001', '127.0.0.1', '内网IP', '\"CK20251219001\"', '{\"msg\":\"出库失败: 锁定库存不足，锁定库存：0\",\"code\":500}', 0, NULL, '2025-12-19 14:46:39', 49);
INSERT INTO `sys_oper_log` VALUES (308, '库存管理', 2, 'com.ruoyi.warehouse.controller.InventoryController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inventory', '127.0.0.1', '内网IP', '{\"availableStock\":1,\"id\":5,\"lockedStock\":1,\"params\":{},\"safetyStock\":0,\"stockNum\":2,\"updateTime\":\"2025-12-19 16:32:50\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-19 16:32:50', 41);
INSERT INTO `sys_oper_log` VALUES (309, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251219001', '127.0.0.1', '内网IP', '\"CK20251219001\"', '{\"msg\":\"出库失败: 锁定库存不足，锁定库存：0\",\"code\":500}', 0, NULL, '2025-12-19 16:33:17', 26);
INSERT INTO `sys_oper_log` VALUES (310, '库存管理', 2, 'com.ruoyi.warehouse.controller.InventoryController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inventory', '127.0.0.1', '内网IP', '{\"availableStock\":2,\"id\":1,\"lockedStock\":1,\"params\":{},\"safetyStock\":0,\"stockNum\":3,\"updateTime\":\"2025-12-19 16:33:35\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-19 16:33:35', 14);
INSERT INTO `sys_oper_log` VALUES (311, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251219001', '127.0.0.1', '内网IP', '\"CK20251219001\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-19 16:33:40', 40);
INSERT INTO `sys_oper_log` VALUES (312, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-20 11:22:45\",\"delFlag\":\"0\",\"operatorId\":11,\"outOrderId\":\"CK20251220001\",\"outOrderItemList\":[{\"amount\":6999.00,\"createTime\":\"2025-12-20 11:22:45\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251220001\",\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"outType\":\"\",\"params\":{},\"status\":\"0\",\"totalAmount\":6999.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:22:45', 68);
INSERT INTO `sys_oper_log` VALUES (313, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createBy\":\"\",\"createTime\":\"2025-12-20 11:22:45\",\"delFlag\":\"0\",\"operatorId\":11,\"outOrderId\":\"CK20251220001\",\"outOrderItemList\":[{\"amount\":6999,\"createTime\":\"2025-12-20 11:22:45\",\"delFlag\":\"0\",\"id\":12,\"outOrderId\":\"CK20251220001\",\"params\":{},\"productId\":\"P001\",\"quantity\":1,\"unitPrice\":6999}],\"outType\":\"\",\"params\":{},\"status\":\"1\",\"totalAmount\":6999,\"updateBy\":\"\",\"updateTime\":\"2025-12-20 11:23:07\",\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:23:08', 30);
INSERT INTO `sys_oper_log` VALUES (314, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251220001', '127.0.0.1', '内网IP', '\"CK20251220001\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:23:10', 33);
INSERT INTO `sys_oper_log` VALUES (315, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.cancel()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/cancel/CK20251218004', '127.0.0.1', '内网IP', '\"CK20251218004\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:34:28', 33);
INSERT INTO `sys_oper_log` VALUES (316, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.cancel()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/cancel/CK20251218001', '127.0.0.1', '内网IP', '\"CK20251218001\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:34:31', 31);
INSERT INTO `sys_oper_log` VALUES (317, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.audit()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/audit/CK20251218004', '127.0.0.1', '内网IP', '\"CK20251218004\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:34:33', 29);
INSERT INTO `sys_oper_log` VALUES (318, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.cancel()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/cancel/CK20251218002', '127.0.0.1', '内网IP', '\"CK20251218002\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:40:25', 43);
INSERT INTO `sys_oper_log` VALUES (319, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.cancel()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/cancel/CK20251208001', '127.0.0.1', '内网IP', '\"CK20251208001\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:40:27', 27);
INSERT INTO `sys_oper_log` VALUES (320, '出库单管理', 3, 'com.ruoyi.warehouse.controller.OutOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/outOrder/CK20251208001', '127.0.0.1', '内网IP', '[\"CK20251208001\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:40:33', 29);
INSERT INTO `sys_oper_log` VALUES (321, '出库单管理', 3, 'com.ruoyi.warehouse.controller.OutOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/outOrder/CK20251218001', '127.0.0.1', '内网IP', '[\"CK20251218001\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:40:34', 22);
INSERT INTO `sys_oper_log` VALUES (322, '出库单管理', 3, 'com.ruoyi.warehouse.controller.OutOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/outOrder/CK20251218002', '127.0.0.1', '内网IP', '[\"CK20251218002\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:40:34', 18);
INSERT INTO `sys_oper_log` VALUES (323, '出库单管理', 3, 'com.ruoyi.warehouse.controller.OutOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/outOrder/CK20251218003', '127.0.0.1', '内网IP', '[\"CK20251218003\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:40:36', 18);
INSERT INTO `sys_oper_log` VALUES (324, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251218004', '127.0.0.1', '内网IP', '\"CK20251218004\"', '{\"msg\":\"出库失败: 库存不足，可用库存：0\",\"code\":500}', 0, NULL, '2025-12-20 11:44:47', 13);
INSERT INTO `sys_oper_log` VALUES (325, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.cancel()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/cancel/CK20251218004', '127.0.0.1', '内网IP', '\"CK20251218004\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:45:06', 27);
INSERT INTO `sys_oper_log` VALUES (326, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.audit()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/audit/CK20251218004', '127.0.0.1', '内网IP', '\"CK20251218004\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:45:28', 23);
INSERT INTO `sys_oper_log` VALUES (327, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251218004', '127.0.0.1', '内网IP', '\"CK20251218004\"', '{\"msg\":\"出库失败: 库存不足，可用库存：0\",\"code\":500}', 0, NULL, '2025-12-20 11:45:30', 12);
INSERT INTO `sys_oper_log` VALUES (328, '出库单管理', 1, 'com.ruoyi.warehouse.controller.OutOrderController.add()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-20 11:45:55\",\"delFlag\":\"0\",\"operatorId\":1,\"outOrderId\":\"CK20251220002\",\"outOrderItemList\":[{\"amount\":8999.00,\"createTime\":\"2025-12-20 11:45:55\",\"delFlag\":\"0\",\"outOrderId\":\"CK20251220002\",\"params\":{},\"productId\":\"P002\",\"quantity\":1,\"unitPrice\":8999}],\"outType\":\"\",\"params\":{},\"status\":\"0\",\"totalAmount\":8999.00,\"warehouseId\":\"WH001\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:45:55', 20);
INSERT INTO `sys_oper_log` VALUES (329, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.audit()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/audit/CK20251220002', '127.0.0.1', '内网IP', '\"CK20251220002\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:45:59', 22);
INSERT INTO `sys_oper_log` VALUES (330, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251220002', '127.0.0.1', '内网IP', '\"CK20251220002\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:46:01', 23);
INSERT INTO `sys_oper_log` VALUES (331, '库存管理', 2, 'com.ruoyi.warehouse.controller.InventoryController.edit()', 'PUT', 1, 'admin', '研发部门', '/warehouse/inventory', '127.0.0.1', '内网IP', '{\"availableStock\":1,\"id\":8,\"lockedStock\":0,\"params\":{},\"safetyStock\":0,\"stockNum\":1,\"updateTime\":\"2025-12-20 11:49:39\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 11:49:39', 37);
INSERT INTO `sys_oper_log` VALUES (332, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.execute()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/execute/CK20251218004', '127.0.0.1', '内网IP', '\"CK20251218004\"', '{\"msg\":\"出库失败: 锁定库存不足，锁定库存：0\",\"code\":500}', 0, NULL, '2025-12-20 13:26:04', 21);
INSERT INTO `sys_oper_log` VALUES (333, '出库单管理', 2, 'com.ruoyi.warehouse.controller.OutOrderController.cancel()', 'POST', 1, 'admin', '研发部门', '/warehouse/outOrder/cancel/CK20251218004', '127.0.0.1', '内网IP', '\"CK20251218004\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:26:13', 33);
INSERT INTO `sys_oper_log` VALUES (334, '出库单管理', 3, 'com.ruoyi.warehouse.controller.OutOrderController.remove()', 'DELETE', 1, 'admin', '研发部门', '/warehouse/outOrder/CK20251218004', '127.0.0.1', '内网IP', '[\"CK20251218004\"]', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:26:22', 22);
INSERT INTO `sys_oper_log` VALUES (335, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/109', '127.0.0.1', '内网IP', '109', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:26:35', 27);
INSERT INTO `sys_oper_log` VALUES (336, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/108', '127.0.0.1', '内网IP', '108', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:26:37', 18);
INSERT INTO `sys_oper_log` VALUES (337, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/102', '127.0.0.1', '内网IP', '102', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:26:39', 17);
INSERT INTO `sys_oper_log` VALUES (338, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/107', '127.0.0.1', '内网IP', '107', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:26:41', 15);
INSERT INTO `sys_oper_log` VALUES (339, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/106', '127.0.0.1', '内网IP', '106', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:26:43', 16);
INSERT INTO `sys_oper_log` VALUES (340, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/105', '127.0.0.1', '内网IP', '105', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:26:44', 15);
INSERT INTO `sys_oper_log` VALUES (341, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/104', '127.0.0.1', '内网IP', '104', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-20 13:26:46', 27);
INSERT INTO `sys_oper_log` VALUES (342, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-12-20 13:26:47', 8);
INSERT INTO `sys_oper_log` VALUES (343, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-12-20 13:26:54', 7);
INSERT INTO `sys_oper_log` VALUES (344, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/101', '127.0.0.1', '内网IP', '101', '{\"msg\":\"存在下级部门,不允许删除\",\"code\":601}', 0, NULL, '2025-12-20 13:26:56', 1);
INSERT INTO `sys_oper_log` VALUES (345, '部门管理', 3, 'com.ruoyi.web.controller.system.SysDeptController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/dept/103', '127.0.0.1', '内网IP', '103', '{\"msg\":\"部门存在用户,不允许删除\",\"code\":601}', 0, NULL, '2025-12-20 13:27:02', 8);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2025-12-07 10:29:39', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2025-12-07 10:29:39', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2025-12-07 10:29:39', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2025-12-07 10:29:39', '', NULL, '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime NULL DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '若依', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-12-20 13:53:08', '2025-12-07 10:29:39', 'admin', '2025-12-07 10:29:39', '', NULL, '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '2', '127.0.0.1', '2025-12-07 10:29:39', '2025-12-07 10:29:39', 'admin', '2025-12-07 10:29:39', '', NULL, '测试员');

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);

-- ----------------------------
-- Table structure for warehouse
-- ----------------------------
DROP TABLE IF EXISTS `warehouse`;
CREATE TABLE `warehouse`  (
  `warehouse_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '仓库编号（主键）',
  `warehouse_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '仓库名称',
  `location` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '位置',
  `manager` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  PRIMARY KEY (`warehouse_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '仓库信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of warehouse
-- ----------------------------
INSERT INTO `warehouse` VALUES ('WH001', '中央仓库', '园区A区1号楼', '张三', '13800138001', '主要存放电器和办公用品', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `warehouse` VALUES ('WH002', '配件仓库', '园区B区3号楼', '李四', '13800138002', '存放耗材和配件', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `warehouse` VALUES ('WH003', '成品仓库', '园区C区5号楼', '王五', '13800138003', '存放成品和待发货商品', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `warehouse` VALUES ('WH004', '原材料仓库', '园区D区2号楼', '赵六', '13800138004', '存放生产原材料', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `warehouse` VALUES ('WH005', '危险品仓库', '园区E区8号楼', '钱七', '13800138005', '存放化学品等危险品', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `warehouse` VALUES ('WH006', '冷库', '园区F区4号楼', '孙八', '13800138006', '低温冷藏仓库', 'admin', '2025-12-07 11:22:05', '', NULL, '0');
INSERT INTO `warehouse` VALUES ('WH007', '1', '1', NULL, '1', NULL, '', '2025-12-19 03:14:48', '', NULL, '0');

-- ----------------------------
-- View structure for v_inout_stats
-- ----------------------------
DROP VIEW IF EXISTS `v_inout_stats`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_inout_stats` AS select cast(`in_order`.`create_time` as date) AS `stat_date`,'in' AS `order_type`,count(0) AS `order_count`,sum(`in_order`.`total_amount`) AS `total_amount` from `in_order` where ((`in_order`.`del_flag` = '0') and (`in_order`.`status` = '1')) group by cast(`in_order`.`create_time` as date) union all select cast(`out_order`.`create_time` as date) AS `stat_date`,'out' AS `order_type`,count(0) AS `order_count`,sum(`out_order`.`total_amount`) AS `total_amount` from `out_order` where ((`out_order`.`del_flag` = '0') and (`out_order`.`status` = '1')) group by cast(`out_order`.`create_time` as date);

-- ----------------------------
-- View structure for v_inventory_summary
-- ----------------------------
DROP VIEW IF EXISTS `v_inventory_summary`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_inventory_summary` AS select `p`.`product_id` AS `product_id`,`p`.`product_name` AS `product_name`,`p`.`spec` AS `spec`,`p`.`unit` AS `unit`,`p`.`category` AS `category`,`p`.`warning_num` AS `warning_num`,`w`.`warehouse_id` AS `warehouse_id`,`w`.`warehouse_name` AS `warehouse_name`,coalesce(`i`.`stock_num`,0) AS `stock_num`,(coalesce(`i`.`stock_num`,0) * `p`.`price`) AS `stock_amount` from ((`product` `p` join `warehouse` `w`) left join `inventory` `i` on(((`p`.`product_id` = `i`.`product_id`) and (`w`.`warehouse_id` = `i`.`warehouse_id`)))) where ((`p`.`del_flag` = '0') and (`w`.`del_flag` = '0'));

SET FOREIGN_KEY_CHECKS = 1;
