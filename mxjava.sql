/*
 Navicat Premium Data Transfer

 Source Server         : luo
 Source Server Type    : MySQL
 Source Server Version : 80016
 Source Host           : localhost:3306
 Source Schema         : mxjava

 Target Server Type    : MySQL
 Target Server Version : 80016
 File Encoding         : 65001

 Date: 09/01/2026 12:02:25
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `login_name` varchar(50) CHARACTER SET utf16 COLLATE utf16_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf16 COLLATE utf16_general_ci NOT NULL,
  `name` varchar(50) CHARACTER SET utf16 COLLATE utf16_general_ci NOT NULL,
  `gender` char(1) CHARACTER SET utf16 COLLATE utf16_general_ci NULL DEFAULT NULL,
  `birth_date` date NULL DEFAULT NULL,
  `specialty` varchar(100) CHARACTER SET utf16 COLLATE utf16_general_ci NULL DEFAULT NULL,
  `qualification` varchar(100) CHARACTER SET utf16 COLLATE utf16_general_ci NULL DEFAULT NULL,
  `role` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `login_name`(`login_name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf16 COLLATE = utf16_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', '123456', '张主任', '男', '1970-01-10', '内科', '主任医师', 1);
INSERT INTO `sys_user` VALUES (2, 'doctor1', '654321', '小罗臻', '女', '1985-05-20', '妇科', '主治医生', 2);
INSERT INTO `sys_user` VALUES (3, 'sd', '123920', '超级管理员', '男', '1980-01-01', '系统管理', '超级管理员', 3);

SET FOREIGN_KEY_CHECKS = 1;
