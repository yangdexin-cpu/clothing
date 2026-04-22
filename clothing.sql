/*
 Navicat Premium Data Transfer

 Source Server         : ydx
 Source Server Type    : MySQL
 Source Server Version : 80030
 Source Host           : localhost:3306
 Source Schema         : clothing

 Target Server Type    : MySQL
 Target Server Version : 80030
 File Encoding         : 65001

 Date: 10/07/2025 09:19:06
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `user_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '关联的用户id',
  `province` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '省份',
  `city` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '城市',
  `district` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '区、县',
  `detail_address` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '详细地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of address
-- ----------------------------
INSERT INTO `address` VALUES ('beb86dd0-8af1-4594-b308-0e407d8d1b54', '3663d70f-7d46-4eb5-add8-521365f5e505', '辽宁', '大连', '沙河口区', '东软信息学院软件园校区');
INSERT INTO `address` VALUES ('c48163b1-58aa-4887-9a4b-2b603878d207', '3663d70f-7d46-4eb5-add8-521365f5e505', '黑龙江', '哈尔滨', '呼兰区', '远东理工');
INSERT INTO `address` VALUES ('fa9f79db-b83e-4eef-a5ce-94ca885ad41b', '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', '内蒙古', '扎兰屯', '蘑菇气', '关门山乡');

-- ----------------------------
-- Table structure for cart
-- ----------------------------
DROP TABLE IF EXISTS `cart`;
CREATE TABLE `cart`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `user_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联的用户主键',
  `sku_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联的SKUID',
  `count` int NULL DEFAULT NULL COMMENT '添加的数量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cart
-- ----------------------------

-- ----------------------------
-- Table structure for clothing_goods
-- ----------------------------
DROP TABLE IF EXISTS `clothing_goods`;
CREATE TABLE `clothing_goods`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `create_at` datetime NOT NULL COMMENT '商品创建时间',
  `belong_shop_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所属店铺的ID',
  `goods_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品编号',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品名称',
  `production_place` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品产地',
  `type_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类的ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of clothing_goods
-- ----------------------------
INSERT INTO `clothing_goods` VALUES ('G001', '2022-12-28 09:44:09', 'S001', 'GG0000002', '耐克男子 Air Max 运动鞋 气垫减震跑步鞋 标准尺码整盒装', '辽宁盘锦', 'T004');
INSERT INTO `clothing_goods` VALUES ('G002', '2022-12-28 08:01:19', 'S002', 'GG0000001', '韩都衣舍女士碎花连衣裙 中长款修身雪纺裙 均码单件装', '辽宁大连', 'T001');
INSERT INTO `clothing_goods` VALUES ('G003', '2023-01-14 05:21:22', 'S003', '641271614816', '七匹狼男士商务休闲裤 直筒纯棉西裤 30-40 码 5 条箱装', '辽宁沈阳', 'T002');
INSERT INTO `clothing_goods` VALUES ('G004', '2023-01-14 05:43:24', 'S004', '655628780989', '蕉下防晒衣女款 透气轻薄皮肤衣 均码 单色系独立包装', '北京', 'T003');
INSERT INTO `clothing_goods` VALUES ('G005', '2023-01-14 05:24:27', 'S005', '697258887281', '南极人男士纯棉短袖 T 恤 简约纯色圆领衫 XL-5XL 10 件混装', '中国台湾', 'T003');
INSERT INTO `clothing_goods` VALUES ('G006', '2023-01-14 05:28:59', 'S006', '520634222552', '李宁女子瑜伽运动裤 高腰收腹紧身裤 26-32 码 3 条组合装', '吉林', 'T002');
INSERT INTO `clothing_goods` VALUES ('G007', '2023-01-14 05:40:56', 'S007', '676238745124', '太平鸟男士牛仔夹克 经典水洗外套 M-3XL 单衣包装', '广东深圳', 'T003');
INSERT INTO `clothing_goods` VALUES ('G008', '2023-01-14 05:36:16', 'S008', '526963125513', '恒源祥男士羊毛衫 圆领保暖针织衫 165-195 尺码 独立盒装', '河北廊坊', 'T003');
INSERT INTO `clothing_goods` VALUES ('G009', '2023-01-14 05:33:16', 'S009', '563409586073', '歌莉娅女士中长款风衣 英伦风百搭外套 均码 防尘袋装', '法国', 'T003');
INSERT INTO `clothing_goods` VALUES ('G010', '2023-01-14 05:39:21', 'S010', '39558510405', '花花公子男士商务皮带 自动扣牛皮腰带 110-130cm 礼盒装', '北京', 'T007');
INSERT INTO `clothing_goods` VALUES ('G011', '2023-01-14 05:31:18', 'S011', '628890430775', '欧时力女士 A 字半身裙 中腰短裙 S-XL 单件挂装', '湖北武汉', 'T001');
INSERT INTO `clothing_goods` VALUES ('G012', '2023-01-14 05:34:40', 'S012', '15630237302', '回力男女同款帆布鞋 经典小白鞋 35-44 码 单双装', '北京', 'T005');
INSERT INTO `clothing_goods` VALUES ('G013', '2023-01-14 05:37:57', 'S013', '39111251972', '鄂尔多斯女士羊绒围巾 长巾大披肩 均码 精美礼盒装', '江苏南京', 'T008');
INSERT INTO `clothing_goods` VALUES ('G014', '2023-01-13 09:31:26', 'S014', 'SMBJB0001', '波司登男士中长款羽绒服 白鸭绒保暖外套 L-3XL 独立防尘袋包装', '中国台湾', 'T003');
INSERT INTO `clothing_goods` VALUES ('G015', '2023-01-14 05:26:42', 'S015', '681613107041', '皮尔卡丹女士真皮手套 加绒加厚防寒手套 均码 礼盒装', '美国', 'T009');

-- ----------------------------
-- Table structure for clothing_goods_description
-- ----------------------------
DROP TABLE IF EXISTS `clothing_goods_description`;
CREATE TABLE `clothing_goods_description`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `goods_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所属商品ID',
  `description_content` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '描述内容正文，富文本数据',
  `description_data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '描述内容正文，原始数据',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_goods_id`(`goods_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of clothing_goods_description
-- ----------------------------
INSERT INTO `clothing_goods_description` VALUES ('D001', 'G001', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i1/2206432192646/O1CN01Guw0vK1VPuar4uweF_!!2206432192646.jpg\"><img src=\"https://img.alicdn.com/imgextra/i4/2219894047810/O1CN01IKl3qm27Z2LBMv49E_!!2219894047810.jpg\"><img src\"https://img.alicdn.com/imgextra/i1/2219894047810/O1CN014mnWci27Z2LBzcKIy_!!2219894047810.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -2128px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/3596645383/O1CN01NxuzxA1pdSpMnbv8h_!!3596645383-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i4/3596645383/O1CN01QFMRfK1pdSpRQxnPZ_!!3596645383-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/3596645383/O1CN0152TrJ31pdSpSWbgcK_!!3596645383-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D002', 'G002', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fimg.alicdn.com%2Fimgextra%2Fi4%2F3663936862%2FO1CN01WVjwtv20Yqe16k1X9_%21%213663936862.jpg&refer=http%3A%2F%2Fimg.alicdn.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=auto?sec=1753539670&t=9c280cda5f1236d309cdb718bc80e903\"><img src=“”https://img.alicdn.com/imgextra/i1/2145291280/O1CN01ytPm1U1LKHz5jFvyL_!!2145291280.jpg><img src=\"https://img.alicdn.com/imgextra/i4/2145291280/O1CN012zqpit1LKHz6hts0L_!!2145291280.jpg\"><img src=\"https://img.alicdn.com/imgextra/i3/2145291280/O1CN01XKfv5u1LKHz3oJnBM_!!2145291280.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -1278.5px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/2780276037/O1CN01OsBbDq1uSziut0XaL_!!2780276037.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/2780276037/O1CN01JJlIXT1uSzilywV0d_!!2780276037.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/2780276037/O1CN01V8iMSj1uSziut1Pcm_!!2780276037.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D003', 'G003', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i2/2143482325/O1CN01yZLO5m1T2tuuPab5Q_!!2143482325.jpg\"><img src=\"https://img.alicdn.com/imgextra/i2/2143482325/O1CN01MsFpV81T2tuswujk1_!!2143482325.jpg\"><img src=\"https://img.alicdn.com/imgextra/i1/2143482325/O1CN01Ua0hEu1T2tuubWoDg_!!2143482325.jpg\"><img src=\"https://img.alicdn.com/imgextra/i4/2143482325/O1CN01FKUj7e1T2tuvb2Cqq_!!2143482325.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: 0px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i1/2212283592847/O1CN01cJvXua1WtyPKtmQdm_!!2212283592847-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/2212283592847/O1CN01BgFBx91WtyPHzBwvD_!!2212283592847-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D004', 'G004', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i1/1021347836/O1CN01FXj1uH27kwbSUE0rQ_!!1021347836.jpg\"><img src=\"https://img.alicdn.com/imgextra/i3/2219727065300/O1CN011taAo41p1SCaeTUut_!!2219727065300.jpg\"><img src=\"https://img.alicdn.com/imgextra/i3/O1CN01XU1Y2d1Sk7fIMOkeU_!!6000000002284-2-tps-1125-1446.png\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -4315.5px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/2200737947216/O1CN01loTKjd23Ayb6gCD8m_!!2200737947216-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i4/2200737947216/O1CN01Uvwo2y23AyhspzDvf_!!2200737947216-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D005', 'G005', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i3/2217790311294/O1CN01j9bK551LQhZBeT0Ch_!!2217790311294.jpg\"><img src=\"https://img.alicdn.com/imgextra/i1/2217790311294/O1CN01zr5kcB1LQhZCH7pTU_!!2217790311294.jpg\"><img src=\"https://img.alicdn.com/imgextra/i4/2217790311294/O1CN01GhshLW1LQhZCH8IaM_!!2217790311294.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -5724.5px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/2209256389973/O1CN01X83v9x2NXgfcFmRlq_!!2209256389973-1-scmitem1000.gif\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D006', 'G006', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i1/3378974168/O1CN01b2udQo1gezjRwsCo0_!!3378974168.jpg\"><img src=\"https://img.alicdn.com/imgextra/i1/3378974168/O1CN01b2udQo1gezjRwsCo0_!!3378974168.jpg\"><img src=\"https://img.alicdn.com/imgextra/i1/3378974168/O1CN01b2udQo1gezjRwsCo0_!!3378974168.jpg\"><img src=\"https://img.alicdn.com/imgextra/i3/3378974168/O1CN01cLrDcR1gezkj03erN_!!3378974168.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -597.5px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/3596645270/O1CN01QsgXvV1oni1IBDBws_!!3596645270-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/3596645270/O1CN0190nz4w1oni1NZ55U2_!!3596645270-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D007', 'G007', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i3/2217523083749/O1CN01lIx4Yt1dZ5rRt9YHN_!!2217523083749.jpg\"><img src=\"https://img.alicdn.com/imgextra/i1/2217523083749/O1CN01x7nmqP1dZ5rRz9o94_!!2217523083749.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://static.asus.com.cn/store/20220908/14453299565057.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://static.asus.com.cn/store/20220908/14453310050555.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D008', 'G008', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i1/249196403/O1CN01o83U3J1xAcuHQzVXu_!!249196403.jpg\"><img src=\"https://img.alicdn.com/imgextra/i4/249196403/O1CN01yYkSC51xAcuD5MLbv_!!249196403.jpg\"><img src=\"https://img.alicdn.com/imgextra/i3/249196403/O1CN011TlUrH1xAcu9ezKlv_!!249196403.jpg\"><img src=\"https://img.alicdn.com/imgextra/i1/249196403/O1CN01xtibGN1xAcuAEL0f6_!!249196403.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/2207861514614/O1CN01AzqIWh1jxG7JX5e9D_!!2207861514614-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/2207861514614/O1CN01Q3Lb0j1jxG7NEHGCE_!!2207861514614-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i4/2207861514614/O1CN01DuTHMZ1jxG7LyVSdB_!!2207861514614-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i1/2207861514614/O1CN01aJyLd01jxG7NTpv1O_!!2207861514614-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i1/2207861514614/O1CN01zcHuFD1jxGCETNhhZ_!!2207861514614-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D009', 'G009', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://cbu01.alicdn.com/img/ibank/O1CN010zXuyW1dI98LrmKtq_!!2092303712-0-cib.jpg\"><img src=\"https://cbu01.alicdn.com/img/ibank/O1CN011Wl0HU1dI98OEHESf_!!2092303712-0-cib.jpg\"><img src=\"https://img.alicdn.com/imgextra/i1/692278852/O1CN01v5xUzP2FGH0fssY2G_!!692278852.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -2519px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i1/2212939381584/O1CN01PtfWVT1NZW8sxtXKz_!!2212939381584-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/2212939381584/O1CN01WmROPT1NZW8rgRgKJ_!!2212939381584-0-scmitem6000.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D010', 'G010', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i3/2209855381553/O1CN010Rkeib1NLK09ZEjWZ_!!2209855381553.png\"><img src=\"https://img.alicdn.com/imgextra/i2/2209855381553/O1CN01D2odns1NLK3OaiNrL_!!2209855381553.jpg\"><img src=\"https://img.alicdn.com/imgextra/i3/2209855381553/O1CN01r8gZMc1NLK0Ci9DEk_!!2209855381553.png\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -819px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/143412934/O1CN01ZtVNHl1XXopX2rma8_!!143412934.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i4/143412934/O1CN01YHRoie1XXopbuH3Za_!!143412934.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D011', 'G011', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i2/2208681015/O1CN016RxKAJ1JMv092I2Vv_!!2208681015.jpg\"><img src=\"https://img.alicdn.com/imgextra/i4/2208681015/O1CN01JZ2Kl31JMus99eHyW_!!2208681015.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/880734502/O1CN01AdyQxt1j7xtKkm0Dy_!!880734502.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/880734502/O1CN01vPq5Ih1j7xtNfAKTg_!!880734502.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/880734502/O1CN01jVr59h1j7xtNksfZs_!!880734502.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/880734502/O1CN0169LNdL1j7xtVMnCp5_!!880734502.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D012', 'G012', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i3/68050674/O1CN01h77kVP1GqjTpmMnIk_!!68050674.jpg\"><img src=\"https://img.alicdn.com/imgextra/i3/68050674/O1CN01XQX5151GqjTrHem3z_!!68050674.jpg\"><img  src=\"https://img.alicdn.com/imgextra/i2/68050674/O1CN014gu1qn1GqjToczGxI_!!68050674.jpg\"><img src=\"https://img.alicdn.com/imgextra/i4/68050674/O1CN01l57PA61GqjnukP3IX_!!68050674.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -897px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i4/412218317/O1CN01XbvQZk2BJEccX51jM_!!412218317.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/412218317/O1CN01YiHZLc2BJEccfxbtt_!!412218317.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/412218317/O1CN01BEM2Il2BJEccf3PyO_!!412218317.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D013', 'G013', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=https://img.alicdn.com/imgextra/i4/2780057914/O1CN01J34A6T28KfSbEW5ot_!!2780057914.jpg\"><img src=\"https://img.alicdn.com/imgextra/i3/2780057914/O1CN017Joxef28KfSdHawLB_!!2780057914.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -2028.5px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/2209658519923/O1CN01vUNR4l2NAmxxZN14c_!!2209658519923.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/2209658519923/O1CN01ZaOhEt2NAmy5ZT4T8_!!2209658519923.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/2209658519923/O1CN01riNiY72NAmy5ZSKkG_!!2209658519923.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D014', 'G014', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i1/158748311/O1CN01duVjag2BGUlEbWdhv-158748311.jpg\"><img src=\"https://img.alicdn.com/imgextra/i4/158748311/O1CN01wWXCxs2BGUlCiZPgF-158748311.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -1275px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i3/1770955031/TB2qHpRpHJmpuFjSZFwXXaE4VXa_!!1770955031.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i4/1770955031/TB2uORzpJBopuFjSZPcXXc9EpXa_!!1770955031.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i1/1770955031/O1CN01PCTENe1n2FF9o2BfC_!!1770955031.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D015', 'G015', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i3/2218302513931/O1CN013jS45t1euRzYonhcu_!!2218302513931.jpg\"><img src=\"https://img.alicdn.com/imgextra/i4/2218302513931/O1CN01O5p1ST1euRzaO7ALh_!!2218302513931.jpg\"><img src= \"https://img.alicdn.com/imgextra/i1/2218302513931/O1CN01Av2sGf1euRzbMd2lB_!!2218302513931.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: -960.5px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i4/50181365/O1CN01qE2jqI1LxDALlfvuN_!!50181365-0-scmitem1000.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/50181365/O1CN017NLhnx1LxDAMR5tZW_!!50181365-0-scmitem1000.jpg\"}},{\"insert\":\"\\n\"}]}');
INSERT INTO `clothing_goods_description` VALUES ('D016', 'G016', '<div class=\"ql-editor\" data-gramm=\"false\" contenteditable=\"true\"><p><img src=\"https://img.alicdn.com/imgextra/i1/2206526824576/O1CN01H6TxdN1jfr9a8lv9X_!!2206526824576.jpg\"></p><p><img src=\"https://img.alicdn.com/imgextra/i1/2206526824576/O1CN01DIyKwu1jfr9Xr8XC7_!!2206526824576.jpg\"></p><p><img src=\"https://img.alicdn.com/imgextra/i1/2206526824576/O1CN01ULV3WN1jfr9h4OzAG_!!2206526824576.jpg\"></p><p><img src=\"https://img.alicdn.com/imgextra/i4/2206526824576/O1CN016SHxzW1jfr9cb63S5_!!2206526824576.jpg\"></p><p><img src=\"https://img.alicdn.com/imgextra/i2/2206526824576/O1CN01EGEaAt1jfr9j75mkj_!!2206526824576.jpg\"></p></div><div class=\"ql-clipboard\" contenteditable=\"true\" tabindex=\"-1\"></div><div class=\"ql-tooltip ql-hidden\" style=\"margin-top: 0px;\"><a class=\"ql-preview\" target=\"_blank\" href=\"about:blank\"></a><input type=\"text\" data-formula=\"e=mc^2\" data-link=\"https://quilljs.com\" data-video=\"Embed URL\"><a class=\"ql-action\"></a><a class=\"ql-remove\"></a></div>', '{\"ops\":[{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i1/2206526824576/O1CN01H6TxdN1jfr9a8lv9X_!!2206526824576.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i1/2206526824576/O1CN01DIyKwu1jfr9Xr8XC7_!!2206526824576.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i1/2206526824576/O1CN01ULV3WN1jfr9h4OzAG_!!2206526824576.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i4/2206526824576/O1CN016SHxzW1jfr9cb63S5_!!2206526824576.jpg\"}},{\"insert\":\"\\n\"},{\"insert\":{\"image\":\"https://img.alicdn.com/imgextra/i2/2206526824576/O1CN01EGEaAt1jfr9j75mkj_!!2206526824576.jpg\"}},{\"insert\":\"\\n\"}]}');

-- ----------------------------
-- Table structure for clothing_goods_review
-- ----------------------------
DROP TABLE IF EXISTS `clothing_goods_review`;
CREATE TABLE `clothing_goods_review`  (
  `id` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `goods_id` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_id` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `rating` int NOT NULL,
  `comment` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `create_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  CONSTRAINT `clothing_goods_review_chk_1` CHECK (`rating` between 1 and 5)
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of clothing_goods_review
-- ----------------------------
INSERT INTO `clothing_goods_review` VALUES ('018e858b-d009-4a84-9d0a-4849c2bb6d2d', 'G004', '3663d70f-7d46-4eb5-add8-521365f5e505', 4, '真不错', '2025-07-09 23:09:02');
INSERT INTO `clothing_goods_review` VALUES ('18cbec5c-c3f0-491d-8cf6-4ab1b323325a', 'G004', '3663d70f-7d46-4eb5-add8-521365f5e505', 5, '第四次购买，冲冲冲', '2025-07-09 23:39:42');
INSERT INTO `clothing_goods_review` VALUES ('1e2e231e-cde3-433b-af11-82c39309fae2', 'G004', '3663d70f-7d46-4eb5-add8-521365f5e505', 5, '第三次购买，超级棒', '2025-07-09 23:24:57');
INSERT INTO `clothing_goods_review` VALUES ('1e83296d-a316-4f55-b37e-169323dfb38f', 'G010', '3663d70f-7d46-4eb5-add8-521365f5e505', 5, '品质真没的说，超级棒。', '2025-07-09 23:22:54');
INSERT INTO `clothing_goods_review` VALUES ('af8840ed-7d18-4b4d-8cba-dcbc8ee40c9d', 'G004', '3663d70f-7d46-4eb5-add8-521365f5e505', 5, '防晒功能真的很好', '2025-07-09 23:08:43');

-- ----------------------------
-- Table structure for clothing_goods_sku
-- ----------------------------
DROP TABLE IF EXISTS `clothing_goods_sku`;
CREATE TABLE `clothing_goods_sku`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `goods_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所属商品ID',
  `sku_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'SKU编号',
  `sku_uni_code` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'SKU唯一编码，系统根据参数生成，用于判定唯一性',
  `remark` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'SKU备注，用来描述唯一商品的属性',
  `inventory` int NOT NULL COMMENT '库存量',
  `original_price` decimal(10, 2) NOT NULL COMMENT '原价',
  `current_price` decimal(10, 2) NOT NULL COMMENT '现价',
  `box_size_length` int NOT NULL COMMENT '包装尺寸长，精确到厘米',
  `box_size_width` int NOT NULL COMMENT '包装尺寸宽，精确到厘米',
  `box_size_height` int NOT NULL COMMENT '包装尺寸高，精确到厘米',
  `box_weight` int NOT NULL COMMENT '包装重量，单位克',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_sku_no`(`sku_no` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of clothing_goods_sku
-- ----------------------------
INSERT INTO `clothing_goods_sku` VALUES ('K001', 'G001', '4836652813235', 'a24bbd35-3d28-448d-b147-ad6d27072a9b:0e1d9a5a-bd13-4bc8-9696-b11cfa8afb69', '颜色：白色', 300, 700.00, 200.00, 60, 60, 60, 12000);
INSERT INTO `clothing_goods_sku` VALUES ('K002', 'G001', 'GG000000101', '8a2f0e9f-2073-436e-80bc-250220453a98:ccfb17be-4ba7-41fa-9028-821f3f5b35f3', '款式：气垫减震款', 99, 999.00, 99.99, 10, 10, 10, 100);
INSERT INTO `clothing_goods_sku` VALUES ('K003', 'G002', '697258887281', '1208a31a-3f35-44f9-b899-14d945919338:16ce83cf-d0fc-4e03-bc6d-511fa6396474&ac5f91f8-5a20-4301-81c6-c6405ec75388:c913ba1e-9949-48e0-81d6-1124028fe6df', '大碎花', 308, 9699.00, 259.00, 50, 50, 30, 3000);
INSERT INTO `clothing_goods_sku` VALUES ('K004', 'G002', '5634095860731', '56717f81-f502-4c47-8362-64ca5a953140:66e55c0f-a91b-4b7a-a704-59e343979683', '小碎花', 302, 149.00, 88.00, 50, 50, 50, 12990);
INSERT INTO `clothing_goods_sku` VALUES ('K005', 'G003', 'GG000000102', '8a2f0e9f-2073-436e-80bc-250220453a98:01b7c7cf-394e-4328-a220-073ecd2d59e3', '凉爽冰丝面料', 99, 999.45, 109.00, 10, 10, 10, 123);
INSERT INTO `clothing_goods_sku` VALUES ('K006', 'G003', '23306658128', '3ad7121c-a904-4d96-9268-94c90ef05685:32519549-c398-4a46-b537-1d0c52daae91', '黄色工整款', 231, 6498.00, 250.00, 50, 50, 30, 4300);
INSERT INTO `clothing_goods_sku` VALUES ('K007', 'G004', '39111251972', '600fa0e9-4d62-4b68-9ba3-45ba6e6644a8:ad0894d7-899a-415a-89be-dac0ef0758fb', '透气散热', 322, 743.00, 333.00, 300, 400, 300, 1200);
INSERT INTO `clothing_goods_sku` VALUES ('K008', 'G004', '697258887282', '1208a31a-3f35-44f9-b899-14d945919338:4103232d-41e9-437f-a0a0-cdd98c274b84&ac5f91f8-5a20-4301-81c6-c6405ec75388:63784551-f18e-4472-aca2-7fba7e5cca11', '颜色：粉白', 555, 15999.00, 79.00, 50, 50, 40, 2300);
INSERT INTO `clothing_goods_sku` VALUES ('K009', 'G005', '6845059297002', '8e016339-0129-4a37-b64f-d9dcbaf79515:46cbaee7-8ba8-4578-bbfb-ff69f5a1c47d', '面料：纯棉', 3000, 4158.00, 300.00, 500, 500, 500, 4000);
INSERT INTO `clothing_goods_sku` VALUES ('K010', 'G005', '4867277149710', '02d19b87-7c65-4cae-8952-ed2e7c9511b2:cbe91a7b-95c9-4c53-b5d9-1ee3600ae7da', '款式：条条格款', 300, 32.90, 31.90, 40, 40, 40, 10000);
INSERT INTO `clothing_goods_sku` VALUES ('K011', 'G006', '4857762802615', '0ff9f6d6-289a-4ecf-a451-3cce848b0b3f:3773caaa-c267-49fe-98f3-33f9a418ab56', '款式：加长，高腰', 22, 177.60, 155.60, 60, 60, 30, 2340);
INSERT INTO `clothing_goods_sku` VALUES ('K012', 'G006', '5634095860732', '56717f81-f502-4c47-8362-64ca5a953140:62dfd5b0-19f6-44c7-8544-5aeb94eb4947', '颜色：黑色', 442, 200.00, 150.00, 70, 70, 70, 34000);
INSERT INTO `clothing_goods_sku` VALUES ('K013', 'G007', '123214', 'd6ad65c8-bb91-4353-b6a0-e090152bc0eb:c2528700-7d89-4dde-be14-50dda006c786', '提花面料', 12, 120.00, 99.00, 5, 4, 5, 5);
INSERT INTO `clothing_goods_sku` VALUES ('K014', 'G007', '4857762802614', '0ff9f6d6-289a-4ecf-a451-3cce848b0b3f:276b3c00-ddce-442c-89a6-dfa21239f5c2', '帅气浅色', 322, 88.80, 88.80, 59, 59, 32, 4300);
INSERT INTO `clothing_goods_sku` VALUES ('K015', 'G008', '6845059297001', '8e016339-0129-4a37-b64f-d9dcbaf79515:f6c1361f-38eb-4348-b75b-2e7aa3f5a350', '均码', 600, 3258.00, 325.00, 40, 40, 40, 3000);
INSERT INTO `clothing_goods_sku` VALUES ('K016', 'G008', '4867277149711', '02d19b87-7c65-4cae-8952-ed2e7c9511b2:fd80cd3f-107b-4565-82fd-4a906962a8c8', '经典时尚', 332, 66.00, 64.40, 60, 60, 60, 53000);
INSERT INTO `clothing_goods_sku` VALUES ('K017', 'G009', '57445706122216432', '690d7c9c-fdf3-4047-bb92-b77bdf4869f9:1c07a00c-0d25-49c6-9631-c2d2262a2ec5', '外表光滑面料', 50, 3199.00, 315.90, 40, 40, 50, 1200);
INSERT INTO `clothing_goods_sku` VALUES ('K018', 'G009', '5050928158286', '8b7e25cd-e4e8-49e1-b245-09d8964b930b:795c47e2-be90-4acf-9eba-a04306d21c48&bd521864-ccda-4431-a9b4-63e83b4339fe:086fb92f-f6b7-4fd8-97da-21eabf867b6f', '外表尼龙面料', 55, 9999.00, 998.00, 50, 50, 30, 2300);
INSERT INTO `clothing_goods_sku` VALUES ('K019', 'G010', '4876547847687', 'b7816b73-f975-41f1-a137-6f843716f2f3:a12f5040-a372-4e02-a82f-e38a5b63abf5', '精致礼盒款', 432, 28.90, 23.90, 40, 40, 40, 1200);
INSERT INTO `clothing_goods_sku` VALUES ('K020', 'G010', '641271614816', '0f53cc77-c8d2-4acc-9db4-39a8244d0ca1:cdd6a965-e292-4c68-a417-82e687fc9587', '新款卡口', 300, 14.90, 14.10, 20, 20, 20, 200);
INSERT INTO `clothing_goods_sku` VALUES ('K021', 'G011', '39129041191', '600fa0e9-4d62-4b68-9ba3-45ba6e6644a8:ecc375c0-7074-4c05-b55f-a0e40b231dd6', '白月光款', 332, 389.00, 224.00, 70, 70, 30, 2210);
INSERT INTO `clothing_goods_sku` VALUES ('K022', 'G011', '57445706122216431', '690d7c9c-fdf3-4047-bb92-b77bdf4869f9:2c428bd8-9ea4-4bab-8b75-e372eb7f2005', '褶皱短裙', 30, 3199.00, 309.00, 30, 30, 40, 1400);
INSERT INTO `clothing_goods_sku` VALUES ('K023', 'G012', '4911925949598', 'd6ad65c8-bb91-4353-b6a0-e090152bc0eb:135174f2-b660-40a4-9483-b1e5186f5ffd', '厚底', 80, 124.90, 119.90, 300, 300, 300, 3000);
INSERT INTO `clothing_goods_sku` VALUES ('K024', 'G012', '23306658129', '3ad7121c-a904-4d96-9268-94c90ef05685:d071a007-cecd-4f4b-852c-9871acdfba17', '防滑防臭', 332, 8788.00, 699.00, 50, 50, 30, 3100);
INSERT INTO `clothing_goods_sku` VALUES ('K025', 'G013', '641271614817', '0f53cc77-c8d2-4acc-9db4-39a8244d0ca1:814a668c-b499-4554-81bc-3e388b3682df', '花式心动款（无礼盒）', 300, 30.90, 29.90, 50, 50, 50, 600);
INSERT INTO `clothing_goods_sku` VALUES ('K026', 'G013', '4696421565277', '2132826c-55d4-49c7-8871-3335dcd8f0c2:aa815803-6b93-4fa2-a405-054874d7b09b', '精美礼盒款', 533, 59.00, 55.00, 60, 50, 30, 3200);
INSERT INTO `clothing_goods_sku` VALUES ('K027', 'G014', '4696421565278', '2132826c-55d4-49c7-8871-3335dcd8f0c2:5d3147b7-67cd-4f62-a73c-3f6b20cd2681', '品质绒', 339, 228.00, 219.00, 120, 120, 80, 12990);
INSERT INTO `clothing_goods_sku` VALUES ('K028', 'G014', '4876547847688', 'b7816b73-f975-41f1-a137-6f843716f2f3:7bf621a1-8487-4046-992d-7caf11e2da9c', '经典黑色', 322, 289.00, 283.00, 70, 70, 70, 12420);
INSERT INTO `clothing_goods_sku` VALUES ('K029', 'G015', '4877450032275', 'a24bbd35-3d28-448d-b147-ad6d27072a9b:13bec485-8bea-44e2-9323-37f041268e51', '绝美', 399, 800.00, 549.00, 70, 70, 70, 12800);
INSERT INTO `clothing_goods_sku` VALUES ('K030', 'G015', '5050928158287', '8b7e25cd-e4e8-49e1-b245-09d8964b930b:795c47e2-be90-4acf-9eba-a04306d21c48&bd521864-ccda-4431-a9b4-63e83b4339fe:a4a7db03-1e3b-4c11-9eff-99da02e85e00', '加绒', 323, 13199.00, 150.00, 50, 50, 30, 2900);

-- ----------------------------
-- Table structure for clothing_goods_sku_img
-- ----------------------------
DROP TABLE IF EXISTS `clothing_goods_sku_img`;
CREATE TABLE `clothing_goods_sku_img`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `create_at` datetime NOT NULL COMMENT '图片上传时间',
  `belong_goods_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所属商品ID',
  `sku_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所属SKU ID',
  `image` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片资源URL',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of clothing_goods_sku_img
-- ----------------------------
INSERT INTO `clothing_goods_sku_img` VALUES ('I001', '2023-01-14 06:07:09', 'G001', 'K001', '/res/goods/sku-images/img_011.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I002', '2023-01-14 05:48:17', 'G001', 'K002', '/res/goods/sku-images/img_012.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I003', '2023-01-14 05:49:00', 'G002', 'K003', '/res/goods/sku-images/img_021.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I004', '2023-01-14 06:17:53', 'G002', 'K004', '/res/goods/sku-images/img_022.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I005', '2023-01-14 06:12:39', 'G003', 'K005', '/res/goods/sku-images/img_031.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I006', '2023-01-14 05:57:10', 'G003', 'K006', '/res/goods/sku-images/img_032.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I007', '2023-01-14 06:14:36', 'G004', 'K007', '/res/goods/sku-images/img_041.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I008', '2023-01-14 06:03:05', 'G004', 'K008', '/res/goods/sku-images/img_042.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I009', '2023-01-14 06:13:54', 'G005', 'K009', '/res/goods/sku-images/img_051.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I010', '2023-01-14 05:48:01', 'G005', 'K010', '/res/goods/sku-images/img_052.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I011', '2023-01-14 05:56:20', 'G006', 'K011', '/res/goods/sku-images/img_061.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I012', '2023-01-14 05:59:19', 'G006', 'K012', '/res/goods/sku-images/img_062.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I013', '2023-01-14 06:10:25', 'G007', 'K013', '/res/goods/sku-images/img_071.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I014', '2023-01-14 06:16:47', 'G007', 'K014', '/res/goods/sku-images/img_072.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I015', '2023-01-14 05:54:05', 'G008', 'K015', '/res/goods/sku-images/img_081.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I016', '2023-01-14 05:49:04', 'G008', 'K016', '/res/goods/sku-images/img_082.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I017', '2023-01-14 06:09:27', 'G009', 'K017', '/res/goods/sku-images/img_091.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I018', '2023-01-14 06:08:09', 'G009', 'K018', '/res/goods/sku-images/img_092.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I019', '2023-01-14 06:01:45', 'G010', 'K019', '/res/goods/sku-images/img_111.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I020', '2023-01-14 06:11:50', 'G010', 'K020', '/res/goods/sku-images/img_112.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I021', '2023-01-14 06:04:01', 'G011', 'K021', '/res/goods/sku-images/img_121.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I022', '2023-01-14 05:52:22', 'G011', 'K022', '/res/goods/sku-images/img_122.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I023', '2023-01-14 06:10:29', 'G012', 'K023', '/res/goods/sku-images/img_131.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I024', '2023-01-14 05:50:44', 'G012', 'K024', '/res/goods/sku-images/img_132.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I025', '2023-01-14 06:00:53', 'G013', 'K025', '/res/goods/sku-images/img_141.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I026', '2023-01-14 06:05:15', 'G013', 'K026', '/res/goods/sku-images/img_142.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I027', '2023-01-14 05:54:48', 'G014', 'K027', '/res/goods/sku-images/img_151.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I028', '2023-01-14 06:05:52', 'G014', 'K028', '/res/goods/sku-images/img_152.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I029', '2023-01-14 05:58:36', 'G015', 'K029', '/res/goods/sku-images/img_161.png');
INSERT INTO `clothing_goods_sku_img` VALUES ('I030', '2023-01-14 06:16:05', 'G015', 'K030', '/res/goods/sku-images/img_162.png');

-- ----------------------------
-- Table structure for clothing_goods_type
-- ----------------------------
DROP TABLE IF EXISTS `clothing_goods_type`;
CREATE TABLE `clothing_goods_type`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `create_at` datetime NOT NULL COMMENT '商品分类创建时间',
  `belong_group_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所属分类组的ID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品分类名称',
  `description` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品分类介绍',
  `image` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类图片',
  `sort` int NOT NULL COMMENT '显示排序编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of clothing_goods_type
-- ----------------------------
INSERT INTO `clothing_goods_type` VALUES ('T001', '2023-01-13 08:55:42', 'TG001', '裙子', '短裙、碎花裙、长裙等', '/res/goods-type/image/img_1.png', 3);
INSERT INTO `clothing_goods_type` VALUES ('T002', '2022-12-27 11:16:12', 'TG001', '裤子', '瑜伽运动裤、商务休闲裤、短裤', '/res/goods-type/image/img_2.png', 2);
INSERT INTO `clothing_goods_type` VALUES ('T003', '2023-07-02 20:35:19', 'TG001', '衣服', '防晒衣、短袖、夹克、羊毛衫，风衣', '/res/goods-type/image/img_3.png', 3);
INSERT INTO `clothing_goods_type` VALUES ('T004', '2023-07-02 20:38:45', 'TG002', '运动鞋', '跑鞋、篮球鞋、足球鞋', '/res/goods-type/image/img_4.png', 5);
INSERT INTO `clothing_goods_type` VALUES ('T005', '2023-01-13 08:58:31', 'TG002', '休闲鞋', '帆布鞋、凉鞋、增高鞋', '/res/goods-type/image/img_5.png', 3);
INSERT INTO `clothing_goods_type` VALUES ('T006', '2023-07-03 21:24:56', 'TG002', '高跟鞋', '商务高跟、休闲高跟', '/res/goods-type/image/img.png', 1);
INSERT INTO `clothing_goods_type` VALUES ('T007', '2023-01-13 09:04:05', 'TG003', '皮带', '纯皮，学生皮带，尼龙款', '/res/goods-type/image/img_6.png', 3);
INSERT INTO `clothing_goods_type` VALUES ('T008', '2022-12-26 05:43:15', 'TG003', '围巾', '装饰围巾，保暖围巾，长款，短款', '/res/goods-type/image/img_7.png', 1);
INSERT INTO `clothing_goods_type` VALUES ('T009', '2022-12-27 11:15:47', 'TG003', '手套', '皮手套，毛线手套，胶皮手套', '/res/goods-type/image/img_8.png', 1);

-- ----------------------------
-- Table structure for clothing_goods_type_group
-- ----------------------------
DROP TABLE IF EXISTS `clothing_goods_type_group`;
CREATE TABLE `clothing_goods_type_group`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `create_at` datetime NOT NULL COMMENT '分类组创建时间',
  `belong_shop_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '所属店铺的ID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品分类组名称',
  `description` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品分类组介绍',
  `sort` int NOT NULL COMMENT '显示排序编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of clothing_goods_type_group
-- ----------------------------
INSERT INTO `clothing_goods_type_group` VALUES ('TG001', '2023-01-13 09:01:05', 'S001', '衣、裤、裙', '衣服，裤子，裙子等', 3);
INSERT INTO `clothing_goods_type_group` VALUES ('TG002', '2022-12-26 04:55:09', 'S001', '鞋子', '运动鞋，平底鞋，老爹鞋，凉鞋等', 2);
INSERT INTO `clothing_goods_type_group` VALUES ('TG003', '2022-12-26 04:51:40', 'S001', '配饰类', '帽子，围脖，手套，袜子等', 1);

-- ----------------------------
-- Table structure for clothing_shop
-- ----------------------------
DROP TABLE IF EXISTS `clothing_shop`;
CREATE TABLE `clothing_shop`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `create_at` datetime NOT NULL COMMENT '店铺创建的时间',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '店铺名称',
  `description` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '店铺的简单介绍',
  `business_time` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '营业时间说明',
  `phone` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '店铺的联系电话',
  `theme` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '店铺页面的主题色',
  `owner_user` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '店铺的所属者用户',
  `logo` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '店铺的LOGO图片',
  `is_self_support` bit(1) NOT NULL COMMENT '是否是自营店标识',
  `check_state` int NOT NULL COMMENT '店铺注册审核状态：0未审核，10店铺被管理员关停，100审核通过',
  `business_state` int NOT NULL COMMENT '店铺营业状态，10已打烊，20营业中',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of clothing_shop
-- ----------------------------
INSERT INTO `clothing_shop` VALUES ('S001', '2023-01-13 16:12:16', '欣欣服装店', '欣欣服装店，里面服装应有尽有，欢迎前来选购哦！哦哦', '', '17551663496', '#da2210', '18cd28e7-92a2-4fe6-9e63-a649bb9894e6', '/res/shop/logo/img.png', b'1', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S002', '2023-01-13 16:12:16', '洋洋服装店', '洋洋服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '18887277822', '#B26B73', '4905a128-f750-43b1-9de6-b5e7c32e7538', '/res/shop/logo/img_1.png', b'1', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S003', '2023-01-13 16:12:16', '航航服装店', '航航服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '18822197398', '#9F78C6', '0ddd2c2e-bd8f-4a13-987a-04242ae60eed', '/res/shop/logo/img_2.png', b'1', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S004', '2023-01-13 16:12:16', '博博服装店', '博博服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '17177438534', '#A7BEDA', '3d52c7d1-fccc-4e70-9c17-cbe599cc6bce', '/res/shop/logo/img_3.png', b'1', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S005', '2023-01-13 16:12:16', '聂聂服装店', '聂聂服装店，里面服装应有尽有，欢迎前来选购哦！', '24小时营业', '18123676103', '#A87BFE', '19cfd70a-9763-4353-b786-9dbee564baa0', '/res/shop/logo/img_4.png', b'0', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S006', '2023-01-13 16:12:16', '小张服装店', '小张服装店，里面服装应有尽有，欢迎前来选购哦！', '工作日全天营业，早八晚五', '18242205599', '#1F5303', 'a9845816-5383-4c46-9dc7-3c64b94ff40b', '/res/shop/logo/img_5.png', b'0', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S007', '2023-01-13 16:12:16', '小李服装店', '小李服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '13247571675', '#B2A28A', 'e168652f-df52-4b84-83d7-70980e7f6804', '/res/shop/logo/img_6.png', b'1', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S008', '2023-01-13 16:12:16', '小代服装店', '小代服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '17578826488', '#5FF0B0', 'c8c8f449-6583-436a-8ce5-a8850237e61d', '/res/shop/logo/img_7.png', b'1', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S009', '2023-01-13 16:12:16', '一月服装店', '一月服装店，里面服装应有尽有，欢迎前来选购哦！', '仅周末营业，节假日不休', '17549454504', '#7AE9B4', '577d5c11-f737-4e08-9eaa-75a418f62365', '/res/shop/logo/img_8.png', b'0', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S010', '2023-01-13 16:12:16', '二月服装店', '二月服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '17723663004', '#76D9D3', '3ce314f5-5a6b-4d21-bd37-b17bed8b6865', '/res/shop/logo/img_9.png', b'0', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S011', '2023-01-13 16:12:16', '三月服装店', '三月服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '13508963185', '#151725', '7da5b19a-cbea-4d78-90bb-df27f701d43b', '/res/shop/logo/img_10.png', b'0', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S012', '2023-01-13 16:12:16', '四月服装店', '四月服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '18698203921', '#5D41ED', '6dc498f5-bf2b-42cc-9618-19b23e26679d', '/res/shop/logo/img_11.png', b'0', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S013', '2023-01-13 16:12:16', '小猫服装店', '小猫服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '15874726402', '#00CF2D', '37058c3d-fa15-49ad-b5c3-eb66997ab0b8', '/res/shop/logo/img_12.png', b'0', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S014', '2023-01-13 16:12:16', '小狗服装店', '小狗服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '14928594648', '#29EFAE', 'f1848142-e7cd-48e5-a0c9-4bb356936b3f', '/res/shop/logo/img_13.png', b'1', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S015', '2022-12-24 09:32:14', '走走服装店', '走走服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '18842656880', '#c700b6', 'b2c466f6-dbce-40c5-b05c-5c50e4c46e20', '/res/shop/logo/img_14.png', b'1', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S016', '2023-01-13 16:12:16', '看看服装店', '看看服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '17824367616', '#448311', '90c517b9-d9bf-4e56-9d57-738a2b3365a6', '/res/shop/logo/img_15.png', b'1', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S017', '2023-01-13 16:12:16', '跑跑服装店', '跑跑服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '17601342244', '#C23DF2', '7821b4e9-70da-4bdd-be20-37dd6de00bb4', '/res/shop/logo/img_16.png', b'0', 100, 20);
INSERT INTO `clothing_shop` VALUES ('S018', '2023-01-13 16:12:16', '飞飞服装店', '飞飞服装店，里面服装应有尽有，欢迎前来选购哦！', '早八晚五', '17732121175', '#50C946', '5c520278-1be0-4cd1-a8f7-57e911fe56b7', '/res/shop/logo/img_17.png', b'0', 100, 20);

-- ----------------------------
-- Table structure for clothing_user
-- ----------------------------
DROP TABLE IF EXISTS `clothing_user`;
CREATE TABLE `clothing_user`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `create_at` datetime NOT NULL COMMENT '用户注册时间',
  `number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户账号',
  `password_secret` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户密码密文',
  `email` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户的电子邮件',
  `nickname` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户的昵称',
  `avatar` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户的头像资源路径',
  `phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '电话号码',
  `is_super_admin` bit(1) NULL DEFAULT NULL COMMENT '用户是否为超级管理员',
  `sex` int NULL DEFAULT NULL COMMENT '用户性别，0女，1男，2保密',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of clothing_user
-- ----------------------------
INSERT INTO `clothing_user` VALUES ('0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', '2025-06-27 09:52:31', 'yangdexin', 'E10ADC3949BA59ABBE56E057F20F883E', '2012250228@qq.com', '杨', '/res/user/avatar/img.png', '15114706657', b'1', 0);
INSERT INTO `clothing_user` VALUES ('3663d70f-7d46-4eb5-add8-521365f5e505', '2025-07-06 20:11:02', '021', 'E10ADC3949BA59ABBE56E057F20F883E', '021@qq.com', '021', '/res/user/avatar/img.png', '02102102102', b'0', 0);
INSERT INTO `clothing_user` VALUES ('928be136-7b31-4e62-a036-e847bbcc680c', '2025-07-07 17:03:06', '123', '202CB962AC59075B964B07152D234B70', '123@qq.com', '123', '/res/user/avatar/img.png', '12312312312', b'1', 1);
INSERT INTO `clothing_user` VALUES ('a54016bb-9af7-4800-b6b4-db5fb2874115', '2025-06-27 11:14:20', 'liyuhang', 'E10ADC3949BA59ABBE56E057F20F883E', '256132@qq.com', '李玉航', '/res/user/avatar/img.png', '11598745858', b'0', 1);

-- ----------------------------
-- Table structure for goods
-- ----------------------------
DROP TABLE IF EXISTS `goods`;
CREATE TABLE `goods`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `goods_no` varchar(6) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `goods_type` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `production_place` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `remark` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `price` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of goods
-- ----------------------------
INSERT INTO `goods` VALUES (1, '夏季李宁轻薄款短袖', 'G00001', 'T血', '大连', '白色，均码，男女同款', '190');
INSERT INTO `goods` VALUES (4, '夏季清爽连衣裙', 'G00002', '裙子', '大连', '碎花裙，彩色', '120');
INSERT INTO `goods` VALUES (8, '冬季款安踏增高板鞋', 'G00003', '鞋子', '内蒙古', '白色，增高，保暖', '200');
INSERT INTO `goods` VALUES (9, '冬季加厚羽绒服', 'G00004', '羽绒服', '大连', '加厚，羽绒，甩卖', '300');
INSERT INTO `goods` VALUES (10, '鸭舌帽', 'G00005', '帽子', '哈尔滨', '红色，透气', '20');

-- ----------------------------
-- Table structure for order
-- ----------------------------
DROP TABLE IF EXISTS `order`;
CREATE TABLE `order`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `create_at` datetime NOT NULL COMMENT '下订单的时间',
  `total_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '总金额',
  `user_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联的用户主键',
  `total_count` int NULL DEFAULT NULL COMMENT '订单包含的商品总数量',
  `state` int NULL DEFAULT NULL COMMENT '订单状态,0待发货，10已发货，20已完成',
  `address` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '收货地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order
-- ----------------------------
INSERT INTO `order` VALUES ('081288f5-f1d8-45d4-8bfe-af146a66adda', '2025-07-08 20:40:58', 218.90, '3663d70f-7d46-4eb5-add8-521365f5e505', 2, 20, '辽宁 大连 沙河口区 东软信息学院软件园校区');
INSERT INTO `order` VALUES ('0dca4ccc-c43d-42a7-9c18-1281c9f9ac6a', '2025-07-06 13:58:02', 333.00, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 1, 0, '内蒙古 扎兰屯 蘑菇气 关门山乡');
INSERT INTO `order` VALUES ('1a737b9f-3092-44f3-ba16-5da29cfff8bf', '2025-07-10 08:55:39', 200.00, '3663d70f-7d46-4eb5-add8-521365f5e505', 1, 20, '辽宁 大连 沙河口区 东软信息学院软件园校区');
INSERT INTO `order` VALUES ('1b47e475-1721-407f-b333-bf324e1fe088', '2025-07-05 18:47:41', 333.00, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 1, 20, NULL);
INSERT INTO `order` VALUES ('2adcba6c-d701-4888-8e08-afdade954b5f', '2024-07-07 16:25:41', 4199.00, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 1, 20, '山东省济宁市袁庄村');
INSERT INTO `order` VALUES ('5b87b266-32bd-44ca-ae18-a46a0ddec3cc', '2025-07-05 18:49:44', 557.00, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 2, 20, NULL);
INSERT INTO `order` VALUES ('75014d80-4808-4e2d-abfb-901006593723', '2025-07-05 19:12:06', 658.00, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 2, 0, NULL);
INSERT INTO `order` VALUES ('a1a7f016-43e6-4d00-857c-9792d9e693cd', '2024-07-14 16:24:54', 110.00, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 1, 10, '辽宁省大连市西岗区');
INSERT INTO `order` VALUES ('a8b289bf-85e3-493f-9d71-93608729eff6', '2025-07-05 18:55:46', 549.00, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 1, 0, NULL);
INSERT INTO `order` VALUES ('ac67193a-924a-4c5a-aed8-14cd9cd461f5', '2024-07-21 17:14:34', 3369.60, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 3, 0, '河北省石家庄');
INSERT INTO `order` VALUES ('af1757ef-1e3d-4cd9-9f60-734d5e9cc13a', '2025-07-05 18:52:22', 356.90, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 2, 0, NULL);
INSERT INTO `order` VALUES ('ba2e6e4e-2a75-443e-b601-fbf8e900339c', '2025-07-08 20:41:10', 224.00, '3663d70f-7d46-4eb5-add8-521365f5e505', 1, 20, '辽宁 大连 沙河口区 东软信息学院软件园校区');
INSERT INTO `order` VALUES ('c8b4a4d7-fb55-4225-b584-237a74458544', '2025-07-05 18:48:09', 300.00, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 1, 20, NULL);
INSERT INTO `order` VALUES ('dfa534d0-f51e-4b47-abc3-4b26d4e70647', '2025-07-05 18:56:09', 0.00, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 0, 0, NULL);
INSERT INTO `order` VALUES ('effa1151-b661-4dd7-8416-4eb01af8d756', '2024-07-28 16:12:44', 55.00, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 1, 20, '黑龙江哈尔滨市');
INSERT INTO `order` VALUES ('ff522492-4b5c-4b1d-a1e0-703568cc4290', '2025-07-05 19:11:29', 311.20, '0f1f325d-aff1-45b7-97ea-38a4ef5de6ff', 2, 20, NULL);

-- ----------------------------
-- Table structure for order_item
-- ----------------------------
DROP TABLE IF EXISTS `order_item`;
CREATE TABLE `order_item`  (
  `id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主键',
  `order_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联的用户主键',
  `sku_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联的SKUID',
  `count` int NULL DEFAULT NULL COMMENT '订单中包含的数量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_item
-- ----------------------------
INSERT INTO `order_item` VALUES ('019a1bd4-63d6-4ed5-9e94-5a1a91df509e', '2adcba6c-d701-4888-8e08-afdade954b5f', 'K001', 1);
INSERT INTO `order_item` VALUES ('0e4457be-ff32-4a43-85c1-7f89d4415811', 'a8b289bf-85e3-493f-9d71-93608729eff6', 'K029', 1);
INSERT INTO `order_item` VALUES ('2be83726-2df9-4d27-93ce-9f05b9b9c3be', '5b87b266-32bd-44ca-ae18-a46a0ddec3cc', 'K021', 1);
INSERT INTO `order_item` VALUES ('32b6b902-f453-4fa4-be93-54d3c13afe34', 'a1a7f016-43e6-4d00-857c-9792d9e693cd', 'K002', 1);
INSERT INTO `order_item` VALUES ('33ea64a7-00ca-4021-af09-2a5abfb2d977', 'ffbb1eb0-fd1e-4734-8bc7-f35d6916690d', 'K021', 1);
INSERT INTO `order_item` VALUES ('36c90013-7b3f-492b-ba8e-ee19c2b02ffe', 'b305b7f2-3f84-4134-8307-e4d0990f8733', 'K007', 1);
INSERT INTO `order_item` VALUES ('38966627-a952-442f-a6f1-71b48a305367', '081288f5-f1d8-45d4-8bfe-af146a66adda', 'K023', 1);
INSERT INTO `order_item` VALUES ('51919424-c1bc-4731-9cbc-020e3f522f0b', 'effa1151-b661-4dd7-8416-4eb01af8d756', 'K003', 1);
INSERT INTO `order_item` VALUES ('53847c21-95cc-4b85-ae3b-ff7c62ca4e35', 'af1757ef-1e3d-4cd9-9f60-734d5e9cc13a', 'K007', 1);
INSERT INTO `order_item` VALUES ('6e536b63-b70b-4ccc-b464-4e715c6df612', 'ffbb1eb0-fd1e-4734-8bc7-f35d6916690d', 'K017', 1);
INSERT INTO `order_item` VALUES ('79408a3e-7e85-44b2-b032-21face20a3a1', '75014d80-4808-4e2d-abfb-901006593723', 'K005', 1);
INSERT INTO `order_item` VALUES ('8a25ed80-ec82-4441-8bc5-6fa3607beff2', 'ac67193a-924a-4c5a-aed8-14cd9cd461f5', 'K004', 1);
INSERT INTO `order_item` VALUES ('91471770-391b-4f72-81c9-10fb91f48430', '1b47e475-1721-407f-b333-bf324e1fe088', 'K007', 1);
INSERT INTO `order_item` VALUES ('96733cab-cad2-4b31-bef3-d45704fc449b', 'af1757ef-1e3d-4cd9-9f60-734d5e9cc13a', 'K019', 1);
INSERT INTO `order_item` VALUES ('9a651e7f-5ee1-4a9c-9d14-5535b68ab72d', 'ff522492-4b5c-4b1d-a1e0-703568cc4290', 'K011', 2);
INSERT INTO `order_item` VALUES ('9a9e5d1b-6f70-4c4a-9796-d752a5d8d652', '0dca4ccc-c43d-42a7-9c18-1281c9f9ac6a', 'K007', 1);
INSERT INTO `order_item` VALUES ('9fe86e3c-9414-4a5c-b06c-e1f6c305c691', '298005f8-bd36-4e55-8843-1ca084969ce8', 'K001', 2);
INSERT INTO `order_item` VALUES ('aff1185c-d99c-4c5e-89ab-110002ff5997', '5b87b266-32bd-44ca-ae18-a46a0ddec3cc', 'K007', 1);
INSERT INTO `order_item` VALUES ('b368fba8-f371-4004-be61-045dc20c6af3', 'ba2e6e4e-2a75-443e-b601-fbf8e900339c', 'K021', 1);
INSERT INTO `order_item` VALUES ('b90fccec-cc86-4a58-a264-02fcfbadbc4f', 'ac67193a-924a-4c5a-aed8-14cd9cd461f5', 'K005', 1);
INSERT INTO `order_item` VALUES ('bae6e221-25ac-45a6-9d88-3f9e93cf17f5', 'ac67193a-924a-4c5a-aed8-14cd9cd461f5', 'K006', 2);
INSERT INTO `order_item` VALUES ('bc9755d4-5e9e-475a-bd9e-f48ae3e251ea', '1a737b9f-3092-44f3-ba16-5da29cfff8bf', 'K001', 1);
INSERT INTO `order_item` VALUES ('c3f92081-abc0-4272-b254-3c0c74e6ca33', '75014d80-4808-4e2d-abfb-901006593723', 'K029', 1);
INSERT INTO `order_item` VALUES ('f45e3bc6-6ccc-44f3-9533-eccfbb6e9f0d', '081288f5-f1d8-45d4-8bfe-af146a66adda', 'K013', 1);
INSERT INTO `order_item` VALUES ('f52ae279-90b5-43d2-847d-9eb6cefa61ab', 'c8b4a4d7-fb55-4225-b584-237a74458544', 'K009', 1);

SET FOREIGN_KEY_CHECKS = 1;
