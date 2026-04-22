## 项目概述
这是一个基于Java Web开发的B2C服装电商平台，采用自定义MVC框架构建，包含前台商城和后台管理两大功能模块。

## 技术架构
### 后端技术栈
- 开发语言 : Java
- Web框架 : 自定义MVC框架（类似Spring MVC）
  - 前端控制器: FrontController
  - 注解驱动: @Controller , @RequestMapping , @RequestParam 等
- 数据库 : MySQL 8.0
- 数据访问 : 自定义JDBC模板（JDBCTemplate）
- 连接池 : Apache Commons DBCP2
- 视图技术 : JSP + JSTL
### 前端技术
- 页面 : JSP
- 样式 : CSS（在views目录中）
- 图片资源 : 存储在web/res目录下
## 核心功能模块
### 1. 用户管理
- 用户注册/登录
- 用户信息管理
- 密码修改
- 地址管理
- 支持超级管理员和普通用户角色
### 2. 商品管理
- 商品分类管理（多级分类）
- 商品信息管理（名称、产地、编号等）
- 商品SKU管理（规格、价格、库存）
- 商品图片管理
- 商品描述（富文本）
- 商品搜索和排序
### 3. 店铺管理
- 店铺信息管理
- 店铺商品分类
- 店铺Logo管理
### 4. 购物车功能
- 添加商品到购物车
- 购物车列表展示
- 购物车数量管理
### 5. 订单管理
- 订单创建
- 订单确认
- 订单支付
- 订单取消
- 订单状态管理（待支付、已完成）
- 订单倒计时功能
### 6. 商品评价
- 商品评论功能
## 数据库设计
主要数据表包括：

- user : 用户表
- shop : 店铺表
- clothing_goods : 商品表
- goods_sku : 商品SKU表
- goods_type : 商品分类表
- cart : 购物车表
- order : 订单表
- order_item : 订单明细表
- address : 地址表
- goods_review : 商品评价表
## 测试账号
根据文件夹名称，系统预设了以下测试账号：

- 管理员账号 : yangdexin / 123456
- 普通用户账号 : 021 / 123456
## 主要控制器
- ClothingMallController : 商城主页、搜索、店铺展示
- UserController : 用户管理
- CartController : 购物车管理
- OrderController : 订单管理
- Backstage : 后台管理
## 项目特点
1. 自定义MVC框架 : 项目使用自己开发的轻量级MVC框架，体现了对Web框架原理的理解
2. 分层架构 : 严格遵循Controller-Service-DAO三层架构
3. 注解驱动 : 使用自定义注解简化配置
4. 完整的电商流程 : 涵盖了从商品浏览到下单支付的完整电商流程
5. 多店铺支持 : 支持多个店铺入驻和管理
