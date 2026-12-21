-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: msfuwsr0rbwlw
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `msfuwsr0rbwlw`
--

/*!40000 DROP DATABASE IF EXISTS `msfuwsr0rbwlw`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `msfuwsr0rbwlw` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `msfuwsr0rbwlw`;

--
-- Table structure for table `chatmessage`
--

DROP TABLE IF EXISTS `chatmessage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chatmessage` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `content` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `format` int(11) DEFAULT NULL COMMENT '格式(1:文字，2:图片)',
  `isread` int(11) DEFAULT '0' COMMENT '消息已读(0:未读，1:已读)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='消息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chatmessage`
--

LOCK TABLES `chatmessage` WRITE;
/*!40000 ALTER TABLE `chatmessage` DISABLE KEYS */;
/*!40000 ALTER TABLE `chatmessage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(200) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  `type` int(11) DEFAULT NULL COMMENT '参数类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL,1),(2,'picture2','upload/picture2.jpg',NULL,1),(3,'picture3','upload/picture3.jpg',NULL,1),(11,'baidu','{\"appId\":\"49214550\",\"apiKey\":\"7Otjpv2kn0ljQk45qXOXh5MO\",\"secretKey\":\"BMfbXRbTIVaB4C3SbRTtGqDv1wHDvyXS\"}',NULL,2),(21,'bLoginBackgroundImg','',NULL,3),(22,'bRegisterBackgroundImg','',NULL,3),(23,'bIndexBackgroundImg','',NULL,3),(24,'bTopLogo','',NULL,3),(25,'bHomeLogo','',NULL,3),(26,'fLoginBackgroundImg','',NULL,3),(27,'fRegisterBackgroudImg','',NULL,3),(28,'fTopLogo','',NULL,3);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fangjianleixing`
--

DROP TABLE IF EXISTS `fangjianleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fangjianleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fangjianleixing` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '房间类型',
  PRIMARY KEY (`id`),
  KEY `fangjianleixing_z055` (`fangjianleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='房间类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fangjianleixing`
--

LOCK TABLES `fangjianleixing` WRITE;
/*!40000 ALTER TABLE `fangjianleixing` DISABLE KEYS */;
INSERT INTO `fangjianleixing` VALUES (1,'2026-04-03 23:58:57','家庭套房'),(2,'2026-04-03 23:58:57','圆床房'),(3,'2026-04-03 23:58:57','loft复式'),(4,'2026-04-03 23:58:57','双床房'),(5,'2026-04-03 23:58:57','和室房'),(6,'2026-04-03 23:58:57','帐篷房'),(7,'2026-04-03 23:58:57','双床房'),(8,'2026-04-03 23:58:57','家庭房');
/*!40000 ALTER TABLE `fangjianleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friend`
--

DROP TABLE IF EXISTS `friend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `friend` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `alias` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '别名',
  `type` int(11) DEFAULT '0' COMMENT '类型(0:好友申请，1:好友，2:消息)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='好友表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friend`
--

LOCK TABLES `friend` WRITE;
/*!40000 ALTER TABLE `friend` DISABLE KEYS */;
/*!40000 ALTER TABLE `friend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `minsuruzhu`
--

DROP TABLE IF EXISTS `minsuruzhu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `minsuruzhu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yudingbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '预订编号',
  `minsumingcheng` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '民宿名称',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiamingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家名称',
  `fangjianleixing` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '房间类型',
  `minsuweizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '民宿位置',
  `jiage` double DEFAULT NULL COMMENT '价格/天',
  `fangjianzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单状态',
  `shengyushuliang` int(11) DEFAULT NULL COMMENT '预订数量',
  `ruzhushijian` date NOT NULL COMMENT '入住时间',
  `ruzhutianshu` int(11) NOT NULL COMMENT '入住天数',
  `dingdanjine` double DEFAULT NULL COMMENT '订单金额',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  `yuyueshijian` date DEFAULT NULL COMMENT '预约时间',
  PRIMARY KEY (`id`),
  KEY `fangjianleixing` (`fangjianleixing`),
  CONSTRAINT `minsuruzhu_ibfk_1` FOREIGN KEY (`fangjianleixing`) REFERENCES `fangjianleixing` (`fangjianleixing`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='民宿入住';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `minsuruzhu`
--

LOCK TABLES `minsuruzhu` WRITE;
/*!40000 ALTER TABLE `minsuruzhu` DISABLE KEYS */;
INSERT INTO `minsuruzhu` VALUES (1,'2026-04-03 23:58:57','预订编号1','雪山归心','upload/minsuruzhu_tupian1.jpg,upload/minsuruzhu_tupian2.jpg,upload/minsuruzhu_tupian3.jpg','107','聚福源','家庭套房','雪山脚下',988,'已退房',1,'2026-04-04',18,53,'004','林书豪','13800000004','2026-04-04'),(2,'2026-04-03 23:58:57','预订编号2','沙漠星空','upload/minsuruzhu_tupian2.jpg,upload/minsuruzhu_tupian3.jpg,upload/minsuruzhu_tupian4.jpg','105','锦润达','圆床房','沙漠边缘',728,'已退房',2,'2026-04-04',5,38,'006','孙雨晴','13800000007','2026-04-04'),(3,'2026-04-03 23:58:57','预订编号3','湖畔人家','upload/minsuruzhu_tupian3.jpg,upload/minsuruzhu_tupian4.jpg,upload/minsuruzhu_tupian5.jpg','101','悦来阁','loft复式','湖岸线',658,'已退房',3,'2026-04-04',29,44,'005','郑晓琳','13800000010','2026-04-04'),(4,'2026-04-03 23:58:57','预订编号4','森林氧吧','upload/minsuruzhu_tupian4.jpg,upload/minsuruzhu_tupian5.jpg,upload/minsuruzhu_tupian6.jpg','106','汇利多','双床房','森林公园',528,'已退房',4,'2026-04-04',28,95,'003','黄晓彤','13800000008','2026-04-04'),(5,'2026-04-03 23:58:57','预订编号5','温泉雅居','upload/minsuruzhu_tupian5.jpg,upload/minsuruzhu_tupian6.jpg,upload/minsuruzhu_tupian7.jpg','103','丰益嘉','和室房','温泉区',868,'已退房',5,'2026-04-04',8,24,'007','欧阳晨','13800000009','2026-04-04'),(6,'2026-04-03 23:58:57','预订编号6','星空营地','upload/minsuruzhu_tupian6.jpg,upload/minsuruzhu_tupian7.jpg,upload/minsuruzhu_tupian8.jpg','108','华悦诚','帐篷房','山顶平台',628,'已退房',6,'2026-04-04',27,52,'001','胡宇','13800000006','2026-04-04'),(7,'2026-04-03 23:58:57','预订编号7','竹海听涛','upload/minsuruzhu_tupian7.jpg,upload/minsuruzhu_tupian8.jpg,upload/minsuruzhu_tupian1.jpg','102','乐安居','双床房','竹海深处',538,'已退房',7,'2026-04-04',17,75,'008','马超','13800000003','2026-04-04'),(8,'2026-04-03 23:58:57','预订编号8','茶园物语','upload/minsuruzhu_tupian8.jpg,upload/minsuruzhu_tupian1.jpg,upload/minsuruzhu_tupian2.jpg','104','福满多','家庭房','茶山山腰',588,'已退房',8,'2026-04-04',9,68,'002','黄磊','13800000005','2026-04-04');
/*!40000 ALTER TABLE `minsuruzhu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `minsutuifang`
--

DROP TABLE IF EXISTS `minsutuifang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `minsutuifang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yudingbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '预订编号',
  `minsumingcheng` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '民宿名称',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiamingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家名称',
  `fangjianleixing` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '房间类型',
  `minsuweizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '民宿位置',
  `jiage` double DEFAULT NULL COMMENT '价格/天',
  `shengyushuliang` int(11) DEFAULT NULL COMMENT '退房数量',
  `tuifangshijian` date NOT NULL COMMENT '退房时间',
  `ruzhutianshu` int(11) NOT NULL COMMENT '入住天数',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  PRIMARY KEY (`id`),
  KEY `fangjianleixing` (`fangjianleixing`),
  CONSTRAINT `minsutuifang_ibfk_1` FOREIGN KEY (`fangjianleixing`) REFERENCES `fangjianleixing` (`fangjianleixing`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='民宿退房';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `minsutuifang`
--

LOCK TABLES `minsutuifang` WRITE;
/*!40000 ALTER TABLE `minsutuifang` DISABLE KEYS */;
INSERT INTO `minsutuifang` VALUES (1,'2026-04-03 23:58:57','预订编号1','雪山归心','upload/minsutuifang_tupian1.jpg,upload/minsutuifang_tupian2.jpg,upload/minsutuifang_tupian3.jpg','107','聚福源','家庭套房','雪山脚下',988,1,'2026-04-04',18,'004','林书豪','13800000004'),(2,'2026-04-03 23:58:57','预订编号2','沙漠星空','upload/minsutuifang_tupian2.jpg,upload/minsutuifang_tupian3.jpg,upload/minsutuifang_tupian4.jpg','105','锦润达','圆床房','沙漠边缘',728,2,'2026-04-04',5,'006','孙雨晴','13800000007'),(3,'2026-04-03 23:58:57','预订编号3','湖畔人家','upload/minsutuifang_tupian3.jpg,upload/minsutuifang_tupian4.jpg,upload/minsutuifang_tupian5.jpg','101','悦来阁','loft复式','湖岸线',658,3,'2026-04-04',29,'005','郑晓琳','13800000010'),(4,'2026-04-03 23:58:57','预订编号4','森林氧吧','upload/minsutuifang_tupian4.jpg,upload/minsutuifang_tupian5.jpg,upload/minsutuifang_tupian6.jpg','106','汇利多','双床房','森林公园',528,4,'2026-04-04',28,'003','黄晓彤','13800000008'),(5,'2026-04-03 23:58:57','预订编号5','温泉雅居','upload/minsutuifang_tupian5.jpg,upload/minsutuifang_tupian6.jpg,upload/minsutuifang_tupian7.jpg','103','丰益嘉','和室房','温泉区',868,5,'2026-04-04',8,'007','欧阳晨','13800000009'),(6,'2026-04-03 23:58:57','预订编号6','星空营地','upload/minsutuifang_tupian6.jpg,upload/minsutuifang_tupian7.jpg,upload/minsutuifang_tupian8.jpg','108','华悦诚','帐篷房','山顶平台',628,6,'2026-04-04',27,'001','胡宇','13800000006'),(7,'2026-04-03 23:58:57','预订编号7','竹海听涛','upload/minsutuifang_tupian7.jpg,upload/minsutuifang_tupian8.jpg,upload/minsutuifang_tupian1.jpg','102','乐安居','双床房','竹海深处',538,7,'2026-04-04',17,'008','马超','13800000003'),(8,'2026-04-03 23:58:57','预订编号8','茶园物语','upload/minsutuifang_tupian8.jpg,upload/minsutuifang_tupian1.jpg,upload/minsutuifang_tupian2.jpg','104','福满多','家庭房','茶山山腰',588,8,'2026-04-04',9,'002','黄磊','13800000005');
/*!40000 ALTER TABLE `minsutuifang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `minsuxinxi`
--

DROP TABLE IF EXISTS `minsuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `minsuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `minsumingcheng` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '民宿名称',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `fangjianleixing` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '房间类型',
  `minsuweizhi` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '民宿位置',
  `fangjianshuliang` int(11) DEFAULT NULL COMMENT '房间数量',
  `shengyushuliang` int(11) DEFAULT NULL COMMENT '剩余数量',
  `jiage` double NOT NULL COMMENT '价格/天',
  `fangjiansheshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '房间设施',
  `fangjianjianjie` longtext COLLATE utf8mb4_unicode_ci COMMENT '房间简介',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiamingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家名称',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`),
  KEY `fangjianleixing` (`fangjianleixing`),
  CONSTRAINT `minsuxinxi_ibfk_1` FOREIGN KEY (`fangjianleixing`) REFERENCES `fangjianleixing` (`fangjianleixing`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='民宿信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `minsuxinxi`
--

LOCK TABLES `minsuxinxi` WRITE;
/*!40000 ALTER TABLE `minsuxinxi` DISABLE KEYS */;
INSERT INTO `minsuxinxi` VALUES (1,'2026-04-03 23:58:57','雪山归心','upload/minsuxinxi_雪山归心1.jpg,upload/minsuxinxi_雪山归心2.jpg,upload/minsuxinxi_雪山归心3.jpg','家庭套房','雪山脚下',18,18,988,'地暖加湿器氧气机观景飘窗','三室两卫布局配备制氧设备提供藏装拍照服务','107','聚福源','是','','2026-04-04 07:58:57',1,1),(2,'2026-04-03 23:58:57','沙漠星空','upload/minsuxinxi_沙漠星空1.jpg,upload/minsuxinxi_沙漠星空2.jpg,upload/minsuxinxi_沙漠星空3.jpg','圆床房','沙漠边缘',5,5,728,'空调天文望远镜独立庭院太阳能供电','全玻璃穹顶设计夜晚躺在床上可见银河提供沙漠徒步装备','105','锦润达','是','','2026-04-04 07:58:57',2,2),(3,'2026-04-03 23:58:57','湖畔人家','upload/minsuxinxi_湖畔人家1.jpg,upload/minsuxinxi_湖畔人家2.jpg,upload/minsuxinxi_湖畔人家3.jpg','loft复式','湖岸线',29,29,658,'空调划船工具钓鱼装备湖景露台','下层客厅直面湖景上层卧室带天窗提供电动船租赁','101','悦来阁','是','','2026-04-04 07:58:57',3,3),(4,'2026-04-03 23:58:57','森林氧吧','upload/minsuxinxi_森林氧吧1.jpg,upload/minsuxinxi_森林氧吧2.jpg,upload/minsuxinxi_森林氧吧3.jpg','双床房','森林公园',28,28,528,'地暖空气净化器森林步道图登山杖','全实木打造房间配备PM2.5检测仪提供森林浴向导服务','106','汇利多','是','','2026-04-04 07:58:57',4,4),(5,'2026-04-03 23:58:57','温泉雅居','upload/minsuxinxi_温泉雅居1.jpg,upload/minsuxinxi_温泉雅居2.jpg,upload/minsuxinxi_温泉雅居3.jpg','和室房','温泉区',8,8,868,'空调私汤温泉石板浴温泉蛋制作工具','12㎡室内温泉池24小时恒温榻榻米床铺配樟子门','103','丰益嘉','是','','2026-04-04 07:58:57',5,5),(6,'2026-04-03 23:58:57','星空营地','upload/minsuxinxi_星空营地1.jpg,upload/minsuxinxi_星空营地2.jpg,upload/minsuxinxi_星空营地3.jpg','帐篷房','山顶平台',27,27,628,'太阳能供电星空帐篷户外桌椅烧烤架','高强度防雨帐篷配备舒适床垫公共区域有天文望远镜','108','华悦诚','是','','2026-04-04 07:58:57',6,6),(7,'2026-04-03 23:58:57','竹海听涛','upload/minsuxinxi_竹海听涛1.jpg,upload/minsuxinxi_竹海听涛2.jpg,upload/minsuxinxi_竹海听涛3.jpg','双床房','竹海深处',17,17,538,'空调竹制家具茶桌户外秋千','房间所有家具均为竹制阳台设有吊椅清晨可听鸟鸣','102','乐安居','是','','2026-04-04 07:58:57',7,7),(8,'2026-04-03 23:58:57','茶园物语','upload/minsuxinxi_茶园物语1.jpg,upload/minsuxinxi_茶园物语2.jpg,upload/minsuxinxi_茶园物语3.jpg','家庭房','茶山山腰',9,9,588,'空调功夫茶具观景露台茶园直供茶叶','三室一厅布局儿童游乐区配备绘本适合亲子度假','104','福满多','是','','2026-04-04 07:58:57',8,8);
/*!40000 ALTER TABLE `minsuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `minsuyuding`
--

DROP TABLE IF EXISTS `minsuyuding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `minsuyuding` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yudingbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '预订编号',
  `minsumingcheng` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '民宿名称',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiamingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家名称',
  `fangjianleixing` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '房间类型',
  `minsuweizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '民宿位置',
  `jiage` double DEFAULT NULL COMMENT '价格/天',
  `shengyushuliang` int(11) NOT NULL COMMENT '预约数量',
  `ruzhuriqi` date NOT NULL COMMENT '入住日期',
  `ruzhutianshu` int(11) NOT NULL COMMENT '入住天数',
  `dingdanjine` double DEFAULT NULL COMMENT '订单金额',
  `dingdanzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单状态',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yudingbianhao` (`yudingbianhao`),
  KEY `fangjianleixing` (`fangjianleixing`),
  CONSTRAINT `minsuyuding_ibfk_1` FOREIGN KEY (`fangjianleixing`) REFERENCES `fangjianleixing` (`fangjianleixing`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='民宿预订';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `minsuyuding`
--

LOCK TABLES `minsuyuding` WRITE;
/*!40000 ALTER TABLE `minsuyuding` DISABLE KEYS */;
INSERT INTO `minsuyuding` VALUES (1,'2026-04-03 23:58:57','1111111111','雪山归心','upload/minsuyuding_tupian1.jpg,upload/minsuyuding_tupian2.jpg,upload/minsuyuding_tupian3.jpg','107','聚福源','家庭套房','雪山脚下',988,18,'2026-04-04',18,53,'已入住','2026-04-04 07:58:57','004','林书豪','13800000004','已支付'),(2,'2026-04-03 23:58:57','2222222222','沙漠星空','upload/minsuyuding_tupian2.jpg,upload/minsuyuding_tupian3.jpg,upload/minsuyuding_tupian4.jpg','105','锦润达','圆床房','沙漠边缘',728,5,'2026-04-04',5,38,'已入住','2026-04-04 07:58:57','006','孙雨晴','13800000007','已支付'),(3,'2026-04-03 23:58:57','3333333333','湖畔人家','upload/minsuyuding_tupian3.jpg,upload/minsuyuding_tupian4.jpg,upload/minsuyuding_tupian5.jpg','101','悦来阁','loft复式','湖岸线',658,29,'2026-04-04',29,44,'已入住','2026-04-04 07:58:57','005','郑晓琳','13800000010','已支付'),(4,'2026-04-03 23:58:57','4444444444','森林氧吧','upload/minsuyuding_tupian4.jpg,upload/minsuyuding_tupian5.jpg,upload/minsuyuding_tupian6.jpg','106','汇利多','双床房','森林公园',528,28,'2026-04-04',28,95,'已入住','2026-04-04 07:58:57','003','黄晓彤','13800000008','已支付'),(5,'2026-04-03 23:58:57','5555555555','温泉雅居','upload/minsuyuding_tupian5.jpg,upload/minsuyuding_tupian6.jpg,upload/minsuyuding_tupian7.jpg','103','丰益嘉','和室房','温泉区',868,8,'2026-04-04',8,24,'已入住','2026-04-04 07:58:57','007','欧阳晨','13800000009','已支付'),(6,'2026-04-03 23:58:57','6666666666','星空营地','upload/minsuyuding_tupian6.jpg,upload/minsuyuding_tupian7.jpg,upload/minsuyuding_tupian8.jpg','108','华悦诚','帐篷房','山顶平台',628,27,'2026-04-04',27,52,'已入住','2026-04-04 07:58:57','001','胡宇','13800000006','已支付'),(7,'2026-04-03 23:58:57','7777777777','竹海听涛','upload/minsuyuding_tupian7.jpg,upload/minsuyuding_tupian8.jpg,upload/minsuyuding_tupian1.jpg','102','乐安居','双床房','竹海深处',538,17,'2026-04-04',17,75,'已入住','2026-04-04 07:58:57','008','马超','13800000003','已支付'),(8,'2026-04-03 23:58:57','8888888888','茶园物语','upload/minsuyuding_tupian8.jpg,upload/minsuyuding_tupian1.jpg,upload/minsuyuding_tupian2.jpg','104','福满多','家庭房','茶山山腰',588,9,'2026-04-04',9,68,'已入住','2026-04-04 07:58:57','002','黄磊','13800000005','已支付');
/*!40000 ALTER TABLE `minsuyuding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `introduction` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布人',
  `headportrait` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `typename` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`),
  KEY `typename` (`typename`),
  CONSTRAINT `news_ibfk_1` FOREIGN KEY (`typename`) REFERENCES `newstype` (`typename`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告资讯';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (1,'2026-04-03 23:58:57','传统缸炉烧饼','趁热食用风味足','upload/news_picture1.jpg','宋街缸炉烧饼缸壁烘烤香酥可口圆鼓形','发布人1','upload/news_headportrait1.jpg','美食',1),(2,'2026-04-03 23:58:57','千年宋塔观古城','登塔限票提前预约','upload/news_picture2.jpg','开元寺塔全国重点文保北宋料敌塔高82米','发布人2','upload/news_headportrait2.jpg','景点',2),(3,'2026-04-03 23:58:57','古考场寻迹','遵守文物保护规定','upload/news_picture3.jpg','定州贡院清代科考场所北方保存最完整','发布人3','upload/news_headportrait3.jpg','景点',3),(4,'2026-04-03 23:58:57','百年熏肉解馋','可真空打包带走','upload/news_picture4.jpg','崇文街新宗熏肉陈年老汤熏制香而不腻','发布人4','upload/news_headportrait4.jpg','美食',4),(5,'2026-04-03 23:58:57','公交出行便捷达','查看末班车时间','upload/news_picture5.jpg','1路公交城内十字街站步行225米','发布人5','upload/news_headportrait5.jpg','交通',5),(6,'2026-04-03 23:58:57','古法松醪酒尝鲜','适量饮用不宜过量','upload/news_picture6.jpg','崇文街中山松醪酒黄米酿制含名贵中药','发布人6','upload/news_headportrait6.jpg','美食',6),(7,'2026-04-03 23:58:57','亲手制定瓷','提前预约体验时段','upload/news_picture7.jpg','崇文街定瓷工坊非遗制瓷体验800度烧制','发布人7','upload/news_headportrait7.jpg','配套',7),(8,'2026-04-03 23:58:57','自驾停车无忧','旺季提前占位','upload/news_picture8.jpg','众春园停车场免费停放车位充足','发布人8','upload/news_headportrait8.jpg','交通',8);
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newstype`
--

DROP TABLE IF EXISTS `newstype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `newstype` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `typename` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`),
  KEY `newstype_ofv9` (`typename`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='资讯分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newstype`
--

LOCK TABLES `newstype` WRITE;
/*!40000 ALTER TABLE `newstype` DISABLE KEYS */;
INSERT INTO `newstype` VALUES (1,'2026-04-03 23:58:57','美食'),(2,'2026-04-03 23:58:57','景点'),(3,'2026-04-03 23:58:57','景点'),(4,'2026-04-03 23:58:57','美食'),(5,'2026-04-03 23:58:57','交通'),(6,'2026-04-03 23:58:57','美食'),(7,'2026-04-03 23:58:57','配套'),(8,'2026-04-03 23:58:57','交通');
/*!40000 ALTER TABLE `newstype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pingjiaxinxi`
--

DROP TABLE IF EXISTS `pingjiaxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pingjiaxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yudingbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '预订编号',
  `minsumingcheng` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '民宿名称',
  `pingjiatupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '评价图片',
  `shangjiazhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家账号',
  `shangjiamingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家名称',
  `fangjianleixing` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '房间类型',
  `pingfen` int(11) NOT NULL COMMENT '评分',
  `pingjianeirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '评价内容',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  `pingjiashijian` datetime DEFAULT NULL COMMENT '评价时间',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  PRIMARY KEY (`id`),
  KEY `fangjianleixing` (`fangjianleixing`),
  CONSTRAINT `pingjiaxinxi_ibfk_1` FOREIGN KEY (`fangjianleixing`) REFERENCES `fangjianleixing` (`fangjianleixing`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='评价信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pingjiaxinxi`
--

LOCK TABLES `pingjiaxinxi` WRITE;
/*!40000 ALTER TABLE `pingjiaxinxi` DISABLE KEYS */;
INSERT INTO `pingjiaxinxi` VALUES (1,'2026-04-03 23:58:57','预订编号1','雪山归心','upload/pingjiaxinxi_pingjiatupian1.jpg,upload/pingjiaxinxi_pingjiatupian2.jpg,upload/pingjiaxinxi_pingjiatupian3.jpg','107','聚福源','家庭套房',5,'评价内容1','004','林书豪','13800000004','2026-04-04 07:58:57',1,1,''),(2,'2026-04-03 23:58:57','预订编号2','沙漠星空','upload/pingjiaxinxi_pingjiatupian2.jpg,upload/pingjiaxinxi_pingjiatupian3.jpg,upload/pingjiaxinxi_pingjiatupian4.jpg','105','锦润达','圆床房',5,'评价内容2','006','孙雨晴','13800000007','2026-04-04 07:58:57',2,2,''),(3,'2026-04-03 23:58:57','预订编号3','湖畔人家','upload/pingjiaxinxi_pingjiatupian3.jpg,upload/pingjiaxinxi_pingjiatupian4.jpg,upload/pingjiaxinxi_pingjiatupian5.jpg','101','悦来阁','loft复式',5,'评价内容3','005','郑晓琳','13800000010','2026-04-04 07:58:57',3,3,''),(4,'2026-04-03 23:58:57','预订编号4','森林氧吧','upload/pingjiaxinxi_pingjiatupian4.jpg,upload/pingjiaxinxi_pingjiatupian5.jpg,upload/pingjiaxinxi_pingjiatupian6.jpg','106','汇利多','双床房',5,'评价内容4','003','黄晓彤','13800000008','2026-04-04 07:58:57',4,4,''),(5,'2026-04-03 23:58:57','预订编号5','温泉雅居','upload/pingjiaxinxi_pingjiatupian5.jpg,upload/pingjiaxinxi_pingjiatupian6.jpg,upload/pingjiaxinxi_pingjiatupian7.jpg','103','丰益嘉','和室房',5,'评价内容5','007','欧阳晨','13800000009','2026-04-04 07:58:57',5,5,''),(6,'2026-04-03 23:58:57','预订编号6','星空营地','upload/pingjiaxinxi_pingjiatupian6.jpg,upload/pingjiaxinxi_pingjiatupian7.jpg,upload/pingjiaxinxi_pingjiatupian8.jpg','108','华悦诚','帐篷房',5,'评价内容6','001','胡宇','13800000006','2026-04-04 07:58:57',6,6,''),(7,'2026-04-03 23:58:57','预订编号7','竹海听涛','upload/pingjiaxinxi_pingjiatupian7.jpg,upload/pingjiaxinxi_pingjiatupian8.jpg,upload/pingjiaxinxi_pingjiatupian1.jpg','102','乐安居','双床房',5,'评价内容7','008','马超','13800000003','2026-04-04 07:58:57',7,7,''),(8,'2026-04-03 23:58:57','预订编号8','茶园物语','upload/pingjiaxinxi_pingjiatupian8.jpg,upload/pingjiaxinxi_pingjiatupian1.jpg,upload/pingjiaxinxi_pingjiatupian2.jpg','104','福满多','家庭房',5,'评价内容8','002','黄磊','13800000005','2026-04-04 07:58:57',8,8,'');
/*!40000 ALTER TABLE `pingjiaxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shangjia`
--

DROP TABLE IF EXISTS `shangjia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shangjia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangjiazhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商家账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `shangjiamingcheng` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商家名称',
  `fuzeren` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '负责人',
  `zizhicailiao` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '资质材料',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '头像',
  `shangjiadianhua` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商家电话',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `shangjiazhanghao` (`shangjiazhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='民宿商家';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shangjia`
--

LOCK TABLES `shangjia` WRITE;
/*!40000 ALTER TABLE `shangjia` DISABLE KEYS */;
INSERT INTO `shangjia` VALUES (21,'2026-04-03 23:58:57','107','123456','聚福源','孙俪','','upload/shangjia_touxiang1.jpg','13800000013','是',''),(22,'2026-04-03 23:58:57','105','123456','锦润达','王磊','','upload/shangjia_touxiang2.jpg','13800000001','是',''),(23,'2026-04-03 23:58:57','101','123456','悦来阁','赵芳','','upload/shangjia_touxiang3.jpg','13800000009','是',''),(24,'2026-04-03 23:58:57','106','123456','汇利多','赵敏','','upload/shangjia_touxiang4.jpg','13800000014','是',''),(25,'2026-04-03 23:58:57','103','123456','丰益嘉','刘强','','upload/shangjia_touxiang5.jpg','13800000012','是',''),(26,'2026-04-03 23:58:57','108','123456','华悦诚','王静','','upload/shangjia_touxiang6.jpg','13800000002','是',''),(27,'2026-04-03 23:58:57','102','123456','乐安居','刘敏','','upload/shangjia_touxiang7.jpg','13800000015','是',''),(28,'2026-04-03 23:58:57','104','123456','福满多','李军','','upload/shangjia_touxiang8.jpg','13800000011','是','');
/*!40000 ALTER TABLE `shangjia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(500) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '管理员' COMMENT '角色',
  `image` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2026-04-03 23:58:57','admin','admin','管理员','upload/image1.jpg');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `xingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '姓名',
  `xingbie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `shouji` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhanghao` (`zhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2026-04-03 23:58:57','004','123456','upload/yonghu_touxiang1.jpg','林书豪','男','13800000013'),(12,'2026-04-03 23:58:57','006','123456','upload/yonghu_touxiang2.jpg','孙雨晴','男','13800000001'),(13,'2026-04-03 23:58:57','005','123456','upload/yonghu_touxiang3.jpg','郑晓琳','男','13800000009'),(14,'2026-04-03 23:58:57','003','123456','upload/yonghu_touxiang4.jpg','黄晓彤','男','13800000014'),(15,'2026-04-03 23:58:57','007','123456','upload/yonghu_touxiang5.jpg','欧阳晨','男','13800000012'),(16,'2026-04-03 23:58:57','001','123456','upload/yonghu_touxiang6.jpg','胡宇','女','13800000002'),(17,'2026-04-03 23:58:57','008','123456','upload/yonghu_touxiang7.jpg','马超','女','13800000015'),(18,'2026-04-03 23:58:57','002','123456','upload/yonghu_touxiang8.jpg','黄磊','男','13800000011');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-07 22:49:25
