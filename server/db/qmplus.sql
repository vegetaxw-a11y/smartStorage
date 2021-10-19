/*
 Navicat Premium Data Transfer

 Source Server         : 127.0.0.1
 Source Server Type    : MariaDB
 Source Server Version : 100604
 Source Host           : localhost:3306
 Source Schema         : qmplus

 Target Server Type    : MariaDB
 Target Server Version : 100604
 File Encoding         : 65001

 Date: 19/10/2021 18:55:53
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cabinet_detial
-- ----------------------------
DROP TABLE IF EXISTS `cabinet_detial`;
CREATE TABLE `cabinet_detial` (
  `shelfid` varchar(11) NOT NULL,
  `platformid` varchar(11) DEFAULT NULL,
  `product_weight` varbinary(10) DEFAULT NULL,
  PRIMARY KEY (`shelfid`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of cabinet_detial
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for casbin_rule
-- ----------------------------
DROP TABLE IF EXISTS `casbin_rule`;
CREATE TABLE `casbin_rule` (
  `p_type` varchar(100) DEFAULT NULL,
  `v0` varchar(100) DEFAULT NULL,
  `v1` varchar(100) DEFAULT NULL,
  `v2` varchar(100) DEFAULT NULL,
  `v3` varchar(100) DEFAULT NULL,
  `v4` varchar(100) DEFAULT NULL,
  `v5` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of casbin_rule
-- ----------------------------
BEGIN;
INSERT INTO `casbin_rule` VALUES ('p', '999', '/base/login', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/base/register', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/menu/getMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/menu/getMenuList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/menu/getBaseMenuTree', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/menu/getMenuAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/menu/getBaseMenuById', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/user/changePassword', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/user/uploadHeaderImg', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/user/getInfoList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/user/getUserList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageOrder/createSmartStorageOrder', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageOrder/deleteSmartStorageOrder', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageOrder/deleteSmartStorageOrderByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageOrder/updateSmartStorageOrder', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageOrder/findSmartStorageOrder', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageOrder/GetSmartStorageOrderInfoById', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageOrder/getAllOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageOrder/updateSmartStorageOrderStatus', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageOrder/getMyOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageProduct/createSmartStorageProduct', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageProduct/deleteSmartStorageProduct', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageProduct/deleteSmartStorageProductByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageProduct/updateSmartStorageProduct', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageProduct/findSmartStorageProduct', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageProduct/getSmartStorageProductList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '999', '/smartStorageProduct/getSmartStorageProductValidList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/base/login', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/base/register', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/api/createApi', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/api/getApiList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/api/getApiById', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/api/deleteApi', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/api/updateApi', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/api/getAllApis', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/authority/createAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/authority/deleteAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/authority/getAuthorityList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/authority/setDataAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/authority/updateAuthority', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/authority/copyAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/menu/getMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/menu/getMenuList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/menu/addBaseMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/menu/getBaseMenuTree', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/menu/addMenuAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/menu/getMenuAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/menu/deleteBaseMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/menu/updateBaseMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/menu/getBaseMenuById', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/user/changePassword', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/user/uploadHeaderImg', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/user/getInfoList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/user/getUserList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/user/setUserAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/user/deleteUser', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/user/updateUser', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/fileUploadAndDownload/upload', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/fileUploadAndDownload/getFileList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/fileUploadAndDownload/deleteFile', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/casbin/updateCasbin', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/casbin/getPolicyPathByAuthorityId', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/casbin/casbinTest/:pathParam', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/jwt/jsonInBlacklist', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/system/getSystemConfig', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/system/setSystemConfig', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/customer/customer', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/customer/customer', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/customer/customer', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/customer/customer', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/customer/customerList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/autoCode/createTemp', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/autoCode/getTables', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/autoCode/getDB', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/autoCode/getColume', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysDictionaryDetail/createSysDictionaryDetail', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysDictionaryDetail/deleteSysDictionaryDetail', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysDictionaryDetail/updateSysDictionaryDetail', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysDictionaryDetail/findSysDictionaryDetail', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysDictionaryDetail/getSysDictionaryDetailList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysDictionary/createSysDictionary', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysDictionary/deleteSysDictionary', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysDictionary/updateSysDictionary', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysDictionary/findSysDictionary', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysDictionary/getSysDictionaryList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysOperationRecord/createSysOperationRecord', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysOperationRecord/deleteSysOperationRecord', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysOperationRecord/updateSysOperationRecord', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysOperationRecord/findSysOperationRecord', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysOperationRecord/getSysOperationRecordList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sysOperationRecord/deleteSysOperationRecordByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sscp/createCabinetProduct', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sscp/deleteCabinetProduct', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sscp/deleteCabinetProductByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sscp/updateCabinetProduct', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sscp/findCabinetProduct', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sscp/getCabinetProductList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sscp/updateShelf', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/sscp/prepareShelf', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCabinet/createSmartStorageCabinet', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCabinet/deleteSmartStorageCabinet', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCabinet/deleteSmartStorageCabinetByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCabinet/updateSmartStorageCabinet', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCabinet/findSmartStorageCabinet', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCabinet/getSmartStorageCabinetList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageDoor/createSmartStorageDoor', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageDoor/deleteSmartStorageDoor', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageDoor/deleteSmartStorageDoorByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageDoor/updateSmartStorageDoor', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageDoor/findSmartStorageDoor', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageDoor/getSmartStorageDoorList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageMonitor/createSmartStorageMonitor', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageMonitor/deleteSmartStorageMonitor', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageMonitor/deleteSmartStorageMonitorByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageMonitor/updateSmartStorageMonitor', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageMonitor/findSmartStorageMonitor', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageMonitor/getSmartStorageMonitorList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageOrder/createSmartStorageOrder', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageOrder/deleteSmartStorageOrder', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageOrder/deleteSmartStorageOrderByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageOrder/updateSmartStorageOrder', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageOrder/findSmartStorageOrder', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageOrder/GetSmartStorageOrderInfoById', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageOrder/getAllOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageOrder/updateSmartStorageOrderStatus', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageOrder/getMyOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageProduct/createSmartStorageProduct', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageProduct/deleteSmartStorageProduct', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageProduct/deleteSmartStorageProductByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageProduct/updateSmartStorageProduct', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageProduct/findSmartStorageProduct', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageProduct/getSmartStorageProductList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageProduct/getSmartStorageProductValidList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageProduct/getLowNumberProductList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssq/createSmartStorageQuota', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssq/deleteSmartStorageQuota', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssq/deleteSmartStorageQuotaByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssq/updateSmartStorageQuota', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssq/findSmartStorageQuota', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssq/getSmartStorageQuotaList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStoragePassWeight/createSmartStoragePassWeight', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStoragePassWeight/deleteSmartStoragePassWeight', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStoragePassWeight/deleteSmartStoragePassWeightByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStoragePassWeight/updateSmartStoragePassWeight', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStoragePassWeight/findSmartStoragePassWeight', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStoragePassWeight/getSmartStoragePassWeightList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCurrentOrder/createSmartStorageCurrentOrder', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCurrentOrder/deleteSmartStorageCurrentOrder', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCurrentOrder/deleteSmartStorageCurrentOrderByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCurrentOrder/updateSmartStorageCurrentOrder', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCurrentOrder/findSmartStorageCurrentOrder', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageCurrentOrder/getSmartStorageCurrentOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssss/createSmartStorageSystemStatus', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssss/deleteSmartStorageSystemStatus', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssss/deleteSmartStorageSystemStatusByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssss/updateSmartStorageSystemStatus', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssss/findSmartStorageSystemStatus', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssss/getSmartStorageSystemStatusList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageComLog/createSmartStorageComLog', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageComLog/deleteSmartStorageComLog', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageComLog/deleteSmartStorageComLogByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageComLog/updateSmartStorageComLog', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageComLog/findSmartStorageComLog', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/smartStorageComLog/getSmartStorageComLogList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/hkScan/createHkScan', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/hkScan/deleteHkScan', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/hkScan/deleteHkScanByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/hkScan/updateHkScan', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/hkScan/findHkScan', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/hkScan/getHkScanList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssssl/createSmartStorageSystemStatusList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssssl/deleteSmartStorageSystemStatusList', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssssl/deleteSmartStorageSystemStatusListByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssssl/updateSmartStorageSystemStatusList', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssssl/findSmartStorageSystemStatusList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssssl/getSmartStorageSystemStatusListList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '1', '/ssssl/findSmartStorageSystemStatusListBysId', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/base/login', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/base/register', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/api/createApi', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/api/getApiList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/api/getApiById', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/api/deleteApi', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/api/updateApi', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/api/getAllApis', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/authority/createAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/authority/deleteAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/authority/getAuthorityList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/authority/setDataAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/authority/updateAuthority', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/authority/copyAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/menu/getMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/menu/getMenuList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/menu/addBaseMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/menu/getBaseMenuTree', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/menu/addMenuAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/menu/getMenuAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/menu/deleteBaseMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/menu/updateBaseMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/menu/getBaseMenuById', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/user/changePassword', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/user/uploadHeaderImg', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/user/getInfoList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/user/getUserList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/user/setUserAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/user/deleteUser', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/user/updateUser', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/fileUploadAndDownload/upload', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/fileUploadAndDownload/getFileList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/fileUploadAndDownload/deleteFile', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/casbin/updateCasbin', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/casbin/getPolicyPathByAuthorityId', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/casbin/casbinTest/:pathParam', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/jwt/jsonInBlacklist', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/system/getSystemConfig', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/system/setSystemConfig', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/customer/customer', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/customer/customer', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/customer/customer', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/customer/customer', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/customer/customerList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/autoCode/createTemp', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/autoCode/getTables', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/autoCode/getDB', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/autoCode/getColume', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysDictionaryDetail/createSysDictionaryDetail', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysDictionaryDetail/deleteSysDictionaryDetail', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysDictionaryDetail/updateSysDictionaryDetail', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysDictionaryDetail/findSysDictionaryDetail', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysDictionaryDetail/getSysDictionaryDetailList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysDictionary/createSysDictionary', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysDictionary/deleteSysDictionary', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysDictionary/updateSysDictionary', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysDictionary/findSysDictionary', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysDictionary/getSysDictionaryList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysOperationRecord/createSysOperationRecord', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysOperationRecord/deleteSysOperationRecord', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysOperationRecord/updateSysOperationRecord', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysOperationRecord/findSysOperationRecord', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysOperationRecord/getSysOperationRecordList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sysOperationRecord/deleteSysOperationRecordByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sscp/createCabinetProduct', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sscp/deleteCabinetProduct', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sscp/deleteCabinetProductByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sscp/updateCabinetProduct', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sscp/findCabinetProduct', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sscp/getCabinetProductList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sscp/updateShelf', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/sscp/prepareShelf', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCabinet/createSmartStorageCabinet', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCabinet/deleteSmartStorageCabinet', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCabinet/deleteSmartStorageCabinetByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCabinet/updateSmartStorageCabinet', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCabinet/findSmartStorageCabinet', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCabinet/getSmartStorageCabinetList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageDoor/createSmartStorageDoor', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageDoor/deleteSmartStorageDoor', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageDoor/deleteSmartStorageDoorByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageDoor/updateSmartStorageDoor', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageDoor/findSmartStorageDoor', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageDoor/getSmartStorageDoorList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageMonitor/createSmartStorageMonitor', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageMonitor/deleteSmartStorageMonitor', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageMonitor/deleteSmartStorageMonitorByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageMonitor/updateSmartStorageMonitor', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageMonitor/findSmartStorageMonitor', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageMonitor/getSmartStorageMonitorList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageOrder/createSmartStorageOrder', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageOrder/deleteSmartStorageOrder', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageOrder/deleteSmartStorageOrderByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageOrder/updateSmartStorageOrder', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageOrder/findSmartStorageOrder', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageOrder/GetSmartStorageOrderInfoById', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageOrder/getAllOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageOrder/updateSmartStorageOrderStatus', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageOrder/getMyOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageProduct/createSmartStorageProduct', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageProduct/deleteSmartStorageProduct', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageProduct/deleteSmartStorageProductByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageProduct/updateSmartStorageProduct', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageProduct/findSmartStorageProduct', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageProduct/getSmartStorageProductList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageProduct/getSmartStorageProductValidList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageProduct/getLowNumberProductList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssq/createSmartStorageQuota', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssq/deleteSmartStorageQuota', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssq/deleteSmartStorageQuotaByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssq/updateSmartStorageQuota', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssq/findSmartStorageQuota', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssq/getSmartStorageQuotaList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStoragePassWeight/createSmartStoragePassWeight', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStoragePassWeight/deleteSmartStoragePassWeight', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStoragePassWeight/deleteSmartStoragePassWeightByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStoragePassWeight/updateSmartStoragePassWeight', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStoragePassWeight/findSmartStoragePassWeight', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStoragePassWeight/getSmartStoragePassWeightList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCurrentOrder/createSmartStorageCurrentOrder', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCurrentOrder/deleteSmartStorageCurrentOrder', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCurrentOrder/deleteSmartStorageCurrentOrderByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCurrentOrder/updateSmartStorageCurrentOrder', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCurrentOrder/findSmartStorageCurrentOrder', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageCurrentOrder/getSmartStorageCurrentOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssss/createSmartStorageSystemStatus', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssss/deleteSmartStorageSystemStatus', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssss/deleteSmartStorageSystemStatusByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssss/updateSmartStorageSystemStatus', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssss/findSmartStorageSystemStatus', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssss/getSmartStorageSystemStatusList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageComLog/createSmartStorageComLog', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageComLog/deleteSmartStorageComLog', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageComLog/deleteSmartStorageComLogByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageComLog/updateSmartStorageComLog', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageComLog/findSmartStorageComLog', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/smartStorageComLog/getSmartStorageComLogList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/hkScan/createHkScan', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/hkScan/deleteHkScan', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/hkScan/deleteHkScanByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/hkScan/updateHkScan', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/hkScan/findHkScan', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/hkScan/getHkScanList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssssl/createSmartStorageSystemStatusList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssssl/deleteSmartStorageSystemStatusList', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssssl/deleteSmartStorageSystemStatusListByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssssl/updateSmartStorageSystemStatusList', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssssl/findSmartStorageSystemStatusList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssssl/getSmartStorageSystemStatusListList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '888', '/ssssl/findSmartStorageSystemStatusListBysId', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/base/login', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/base/register', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/api/createApi', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/api/getApiList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/api/getApiById', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/api/deleteApi', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/api/updateApi', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/api/getAllApis', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/authority/createAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/authority/deleteAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/authority/getAuthorityList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/authority/setDataAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/authority/updateAuthority', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/authority/copyAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/menu/getMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/menu/getMenuList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/menu/addBaseMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/menu/getBaseMenuTree', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/menu/addMenuAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/menu/getMenuAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/menu/deleteBaseMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/menu/updateBaseMenu', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/menu/getBaseMenuById', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/user/changePassword', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/user/uploadHeaderImg', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/user/getInfoList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/user/getUserList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/user/setUserAuthority', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/user/deleteUser', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/user/updateUser', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/fileUploadAndDownload/upload', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/fileUploadAndDownload/getFileList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/fileUploadAndDownload/deleteFile', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/casbin/updateCasbin', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/casbin/getPolicyPathByAuthorityId', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/casbin/casbinTest/:pathParam', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/jwt/jsonInBlacklist', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/system/getSystemConfig', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/system/setSystemConfig', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/customer/customer', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/customer/customer', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/customer/customer', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/customer/customer', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/customer/customerList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/autoCode/createTemp', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/autoCode/getTables', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/autoCode/getDB', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/autoCode/getColume', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysDictionaryDetail/createSysDictionaryDetail', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysDictionaryDetail/deleteSysDictionaryDetail', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysDictionaryDetail/updateSysDictionaryDetail', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysDictionaryDetail/findSysDictionaryDetail', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysDictionaryDetail/getSysDictionaryDetailList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysDictionary/createSysDictionary', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysDictionary/deleteSysDictionary', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysDictionary/updateSysDictionary', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysDictionary/findSysDictionary', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysDictionary/getSysDictionaryList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysOperationRecord/createSysOperationRecord', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysOperationRecord/deleteSysOperationRecord', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysOperationRecord/updateSysOperationRecord', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysOperationRecord/findSysOperationRecord', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysOperationRecord/getSysOperationRecordList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sysOperationRecord/deleteSysOperationRecordByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sscp/createCabinetProduct', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sscp/deleteCabinetProduct', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sscp/deleteCabinetProductByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sscp/updateCabinetProduct', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sscp/findCabinetProduct', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sscp/getCabinetProductList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sscp/updateShelf', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/sscp/prepareShelf', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCabinet/createSmartStorageCabinet', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCabinet/deleteSmartStorageCabinet', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCabinet/deleteSmartStorageCabinetByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCabinet/updateSmartStorageCabinet', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCabinet/findSmartStorageCabinet', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCabinet/getSmartStorageCabinetList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageDoor/createSmartStorageDoor', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageDoor/deleteSmartStorageDoor', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageDoor/deleteSmartStorageDoorByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageDoor/updateSmartStorageDoor', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageDoor/findSmartStorageDoor', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageDoor/getSmartStorageDoorList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageMonitor/createSmartStorageMonitor', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageMonitor/deleteSmartStorageMonitor', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageMonitor/deleteSmartStorageMonitorByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageMonitor/updateSmartStorageMonitor', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageMonitor/findSmartStorageMonitor', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageMonitor/getSmartStorageMonitorList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageOrder/createSmartStorageOrder', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageOrder/deleteSmartStorageOrder', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageOrder/deleteSmartStorageOrderByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageOrder/updateSmartStorageOrder', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageOrder/findSmartStorageOrder', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageOrder/GetSmartStorageOrderInfoById', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageOrder/getAllOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageOrder/updateSmartStorageOrderStatus', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageOrder/getMyOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageProduct/createSmartStorageProduct', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageProduct/deleteSmartStorageProduct', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageProduct/deleteSmartStorageProductByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageProduct/updateSmartStorageProduct', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageProduct/findSmartStorageProduct', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageProduct/getSmartStorageProductList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageProduct/getSmartStorageProductValidList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageProduct/getLowNumberProductList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssq/createSmartStorageQuota', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssq/deleteSmartStorageQuota', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssq/deleteSmartStorageQuotaByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssq/updateSmartStorageQuota', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssq/findSmartStorageQuota', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssq/getSmartStorageQuotaList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStoragePassWeight/createSmartStoragePassWeight', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStoragePassWeight/deleteSmartStoragePassWeight', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStoragePassWeight/deleteSmartStoragePassWeightByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStoragePassWeight/updateSmartStoragePassWeight', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStoragePassWeight/findSmartStoragePassWeight', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStoragePassWeight/getSmartStoragePassWeightList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCurrentOrder/createSmartStorageCurrentOrder', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCurrentOrder/deleteSmartStorageCurrentOrder', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCurrentOrder/deleteSmartStorageCurrentOrderByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCurrentOrder/updateSmartStorageCurrentOrder', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCurrentOrder/findSmartStorageCurrentOrder', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageCurrentOrder/getSmartStorageCurrentOrderList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssss/createSmartStorageSystemStatus', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssss/deleteSmartStorageSystemStatus', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssss/deleteSmartStorageSystemStatusByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssss/updateSmartStorageSystemStatus', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssss/findSmartStorageSystemStatus', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssss/getSmartStorageSystemStatusList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageComLog/createSmartStorageComLog', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageComLog/deleteSmartStorageComLog', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageComLog/deleteSmartStorageComLogByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageComLog/updateSmartStorageComLog', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageComLog/findSmartStorageComLog', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/smartStorageComLog/getSmartStorageComLogList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/hkScan/createHkScan', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/hkScan/deleteHkScan', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/hkScan/deleteHkScanByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/hkScan/updateHkScan', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/hkScan/findHkScan', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/hkScan/getHkScanList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssssl/createSmartStorageSystemStatusList', 'POST', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssssl/deleteSmartStorageSystemStatusList', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssssl/deleteSmartStorageSystemStatusListByIds', 'DELETE', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssssl/updateSmartStorageSystemStatusList', 'PUT', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssssl/findSmartStorageSystemStatusList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssssl/getSmartStorageSystemStatusListList', 'GET', '', '', '');
INSERT INTO `casbin_rule` VALUES ('p', '777', '/ssssl/findSmartStorageSystemStatusListBysId', 'GET', '', '', '');
COMMIT;

-- ----------------------------
-- Table structure for comlog
-- ----------------------------
DROP TABLE IF EXISTS `comlog`;
CREATE TABLE `comlog` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `send_date` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `com` varchar(255) DEFAULT NULL,
  `PC` varchar(255) DEFAULT NULL,
  `PC_mean` varchar(255) DEFAULT NULL,
  `BACK` varchar(255) DEFAULT NULL,
  `back_mean` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of comlog
-- ----------------------------
BEGIN;
INSERT INTO `comlog` VALUES (1, NULL, '1', '1', '1', '1', '1');
COMMIT;

-- ----------------------------
-- Table structure for exa_customers
-- ----------------------------
DROP TABLE IF EXISTS `exa_customers`;
CREATE TABLE `exa_customers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '客户名',
  `customer_phone_data` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL COMMENT '客户电话',
  `sys_user_id` int(10) unsigned DEFAULT NULL COMMENT '负责员工id',
  `sys_user_authority_id` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL COMMENT '负责员工角色',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_exa_customers_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of exa_customers
-- ----------------------------
BEGIN;
INSERT INTO `exa_customers` VALUES (1, '2020-02-25 18:01:48', '2020-04-10 12:29:29', NULL, '测试客户', '1761111111', 10, '888');
COMMIT;

-- ----------------------------
-- Table structure for exa_file_chunks
-- ----------------------------
DROP TABLE IF EXISTS `exa_file_chunks`;
CREATE TABLE `exa_file_chunks` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `exa_file_id` int(10) unsigned DEFAULT NULL COMMENT '文件id',
  `file_chunk_path` varchar(255) DEFAULT NULL COMMENT '切片路径',
  `file_chunk_number` int(11) DEFAULT NULL COMMENT '切片标号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_exa_file_chunks_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of exa_file_chunks
-- ----------------------------
BEGIN;
INSERT INTO `exa_file_chunks` VALUES (1, '2020-07-15 15:46:48', '2020-07-15 15:46:48', NULL, 1, './breakpointDir/708380ffc2e460ca5c6e2a6460f5d305/download.png_0', 0);
COMMIT;

-- ----------------------------
-- Table structure for exa_file_upload_and_downloads
-- ----------------------------
DROP TABLE IF EXISTS `exa_file_upload_and_downloads`;
CREATE TABLE `exa_file_upload_and_downloads` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL COMMENT '文件名',
  `url` varchar(255) DEFAULT NULL COMMENT '文件URL',
  `tag` varchar(255) DEFAULT NULL COMMENT '文件类型',
  `key` varchar(255) DEFAULT NULL COMMENT '标记',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_file_upload_and_downloads_deleted_at` (`deleted_at`) USING BTREE,
  KEY `idx_exa_file_upload_and_downloads_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of exa_file_upload_and_downloads
-- ----------------------------
BEGIN;
INSERT INTO `exa_file_upload_and_downloads` VALUES (17, '2020-04-26 11:51:39', '2020-04-26 11:51:39', NULL, '10.png', 'http://qmplusimg.henrongyi.top/158787308910.png', 'png', '158787308910.png');
INSERT INTO `exa_file_upload_and_downloads` VALUES (19, '2020-04-27 15:48:38', '2020-04-27 15:48:38', NULL, 'logo.png', 'http://qmplusimg.henrongyi.top/1587973709logo.png', 'png', '1587973709logo.png');
INSERT INTO `exa_file_upload_and_downloads` VALUES (20, '2020-07-18 16:34:42', '2020-07-18 16:34:42', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '15950612822+徐望+101410322251654+身份证.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (21, '2020-07-18 16:40:41', '2020-07-18 16:40:41', NULL, '6+徐望+101410322251654+考生诚信复试承诺.jpg', 'fileDir/', 'jpg', '15950616416+徐望+101410322251654+考生诚信复试承诺.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (22, '2020-07-18 16:44:24', '2020-07-18 16:44:24', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '15950617932+徐望+101410322251654+身份证.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (23, '2020-07-18 16:59:57', '2020-07-18 16:59:57', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595062797..jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (24, '2020-07-18 21:23:24', '2020-07-18 21:23:24', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595078604_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (25, '2020-07-18 21:34:36', '2020-07-18 21:34:36', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595079276_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (26, '2020-07-18 21:35:20', '2020-07-18 21:35:20', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595079320_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (27, '2020-07-18 21:36:00', '2020-07-18 21:36:00', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595079360_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (28, '2020-07-18 21:38:05', '2020-07-18 21:38:05', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595079485_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (29, '2020-07-18 21:45:49', '2020-07-18 21:45:49', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595079949_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (30, '2020-07-18 21:58:13', '2020-07-18 21:58:13', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595080693_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (31, '2020-07-18 21:58:44', '2020-07-18 21:58:44', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595080724_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (32, '2020-07-18 22:02:23', '2020-07-18 22:02:23', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595080943_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (33, '2020-07-18 22:05:50', '2020-07-18 22:05:50', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595081150_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (34, '2020-07-18 22:08:00', '2020-07-18 22:08:00', NULL, '2+徐望+101410322251654+身份证.jpg', 'fileDir/', 'jpg', '1595081280_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (35, '2020-07-20 11:49:49', '2020-07-20 11:49:49', NULL, '176_272354_e50d5bc53324bad.jpg', 'fileDir/', 'jpg', '1595216989_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (36, '2020-07-28 15:37:37', '2020-07-28 15:37:37', NULL, 'n-tab@2x.png', 'http://tools.softcx.cn/nielsen/xsbz/fileDir/software/1595921857_10.png', 'png', '1595921857_10.png');
INSERT INTO `exa_file_upload_and_downloads` VALUES (37, '2020-07-28 15:38:53', '2020-07-28 15:38:53', NULL, 'n-tab@2x.png', 'http://tools.softcx.cn/nielsen/xsbz/fileDir/software/1595921933_10.png', 'png', '1595921933_10.png');
INSERT INTO `exa_file_upload_and_downloads` VALUES (38, '2020-07-28 15:40:45', '2020-07-28 15:40:45', NULL, 'n-tab@2x.png', 'http://tools.softcx.cn/nielsen/xsbz/fileDir/software/1595922045_10.png', 'png', '1595922045_10.png');
INSERT INTO `exa_file_upload_and_downloads` VALUES (39, '2020-07-28 16:46:01', '2020-07-28 16:46:01', NULL, 'n-tab@2x.png', 'http://tools.softcx.cn/nielsen/xsbz/fileDir/software/1595925961_10.png', 'png', '1595925961_10.png');
INSERT INTO `exa_file_upload_and_downloads` VALUES (40, '2020-07-28 16:46:12', '2020-07-28 16:46:12', NULL, 'n-tab@2x.png', 'http://tools.softcx.cn/nielsen/xsbz/fileDir/software/1595925972_10.png', 'png', '1595925972_10.png');
INSERT INTO `exa_file_upload_and_downloads` VALUES (41, '2020-07-28 16:46:23', '2020-07-28 16:46:23', NULL, 'n-tab@2x.png', 'http://tools.softcx.cn/nielsen/xsbz/fileDir/software/1595925983_10.png', 'png', '1595925983_10.png');
INSERT INTO `exa_file_upload_and_downloads` VALUES (42, '2020-10-10 10:32:41', '2020-10-10 10:32:41', NULL, '6bdbf26d2348fd517d512d504fbc6fb.jpg', 'http://tools.softcx.cn/nielsen/xsbz/fileDir/software/1602297161_10.jpg', 'jpg', '1602297161_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (43, '2020-10-10 15:13:54', '2020-10-10 15:13:54', NULL, '6bdbf26d2348fd517d512d504fbc6fb.jpg', 'http://tools.softcx.cn/nielsen/xsbz/fileDir/software/1602314034_10.jpg', 'jpg', '1602314034_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (44, '2020-10-10 15:13:59', '2020-10-10 15:13:59', NULL, '6bdbf26d2348fd517d512d504fbc6fb_meitu_1.jpg', 'http://tools.softcx.cn/nielsen/xsbz/fileDir/software/1602314039_10.jpg', 'jpg', '1602314039_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (45, '2020-10-10 16:53:26', '2020-10-10 16:53:26', NULL, '6bdbf26d2348fd517d512d504fbc6fb_meitu_1.jpg', 'http://tools.softcx.cn/nielsen/xsbz/fileDir/software/1602320006_10.jpg', 'jpg', '1602320006_10.jpg');
INSERT INTO `exa_file_upload_and_downloads` VALUES (46, '2020-11-13 17:02:14', '2020-11-13 17:02:14', NULL, 'download (1).png', 'http://localhost/gofile/fileDir/software/1605258134_10.png', 'png', '1605258134_10.png');
COMMIT;

-- ----------------------------
-- Table structure for exa_files
-- ----------------------------
DROP TABLE IF EXISTS `exa_files`;
CREATE TABLE `exa_files` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL COMMENT '文件名',
  `file_md5` varchar(255) DEFAULT NULL COMMENT '文件md5',
  `file_path` varchar(255) DEFAULT NULL COMMENT '文件路径',
  `chunk_total` int(11) DEFAULT NULL COMMENT '切片总数',
  `is_finish` tinyint(1) DEFAULT NULL COMMENT '是否完整',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_exa_files_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of exa_files
-- ----------------------------
BEGIN;
INSERT INTO `exa_files` VALUES (1, '2020-07-15 15:46:47', '2020-07-15 15:46:47', NULL, 'download.png', '708380ffc2e460ca5c6e2a6460f5d305', '', 1, 0);
COMMIT;

-- ----------------------------
-- Table structure for exa_simple_uploaders
-- ----------------------------
DROP TABLE IF EXISTS `exa_simple_uploaders`;
CREATE TABLE `exa_simple_uploaders` (
  `chunk_number` varchar(191) DEFAULT NULL COMMENT '当前切片标记',
  `current_chunk_size` varchar(191) DEFAULT NULL COMMENT '当前切片容量',
  `current_chunk_path` varchar(191) DEFAULT NULL COMMENT '切片本地路径',
  `total_size` varchar(191) DEFAULT NULL COMMENT '总容量',
  `identifier` varchar(191) DEFAULT NULL COMMENT '文件标识（md5）',
  `filename` varchar(191) DEFAULT NULL COMMENT '文件名',
  `total_chunks` varchar(191) DEFAULT NULL COMMENT '切片总数',
  `is_done` tinyint(1) DEFAULT NULL COMMENT '是否上传完成',
  `file_path` varchar(191) DEFAULT NULL COMMENT '文件本地路径'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of exa_simple_uploaders
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for exa_wf_leaves
-- ----------------------------
DROP TABLE IF EXISTS `exa_wf_leaves`;
CREATE TABLE `exa_wf_leaves` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `cause` varchar(191) DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_exa_wf_leaves_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of exa_wf_leaves
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for hk_scan
-- ----------------------------
DROP TABLE IF EXISTS `hk_scan`;
CREATE TABLE `hk_scan` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `scan_id` varchar(255) DEFAULT NULL COMMENT '员工扫描ID',
  `scan_pic` varchar(600) DEFAULT NULL COMMENT '摄像图像',
  `scan_status` varchar(255) DEFAULT NULL COMMENT '摄像状态',
  `door_open_status` varchar(255) DEFAULT NULL COMMENT '门开状态',
  `door_close_status` varchar(255) DEFAULT NULL COMMENT '门关状态',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_hk_scan_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=195 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of hk_scan
-- ----------------------------
BEGIN;
INSERT INTO `hk_scan` VALUES (1, '2021-01-07 21:41:37', '2021-01-07 21:41:37', NULL, '', '', '', '', '');
INSERT INTO `hk_scan` VALUES (2, '2021-01-07 22:25:01', '2021-01-07 22:25:01', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_850848328.bmp', '', '', '');
INSERT INTO `hk_scan` VALUES (3, '2021-01-07 22:29:40', '2021-01-07 22:29:40', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_2131221353.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (4, '2021-01-07 22:29:41', '2021-01-07 22:29:41', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_297894438.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (5, '2021-01-07 22:29:41', '2021-01-07 22:29:41', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_404369135.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (6, '2021-01-07 22:29:41', '2021-01-07 22:29:41', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_394035233.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (7, '2021-01-07 22:29:42', '2021-01-07 22:29:42', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1681730332.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (8, '2021-01-07 22:29:42', '2021-01-07 22:29:42', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_2121744184.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (9, '2021-01-07 22:29:43', '2021-01-07 22:29:43', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1143912835.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (10, '2021-01-07 22:29:43', '2021-01-07 22:29:43', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_734309554.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (11, '2021-01-07 22:29:43', '2021-01-07 22:29:43', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1452220574.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (12, '2021-01-07 22:29:44', '2021-01-07 22:29:44', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1087551833.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (13, '2021-01-07 22:29:44', '2021-01-07 22:29:44', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_598450491.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (14, '2021-01-07 22:29:44', '2021-01-07 22:29:44', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_457079010.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (15, '2021-01-07 22:29:45', '2021-01-07 22:29:45', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_2053837478.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (16, '2021-01-07 22:29:45', '2021-01-07 22:29:45', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_736267638.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (17, '2021-01-07 22:29:45', '2021-01-07 22:29:45', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1685578492.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (18, '2021-01-07 22:29:46', '2021-01-07 22:29:46', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1519804357.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (19, '2021-01-07 22:29:46', '2021-01-07 22:29:46', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_353937237.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (20, '2021-01-07 22:29:46', '2021-01-07 22:29:46', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_422795106.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (21, '2021-01-07 22:29:46', '2021-01-07 22:29:46', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_804520610.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (22, '2021-01-07 22:29:47', '2021-01-07 22:29:47', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1059027267.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (23, '2021-01-07 22:29:47', '2021-01-07 22:29:47', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1122531287.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (24, '2021-01-07 22:29:47', '2021-01-07 22:29:47', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1970049594.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (25, '2021-01-07 22:29:47', '2021-01-07 22:29:47', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_827739892.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (26, '2021-01-07 22:29:48', '2021-01-07 22:29:48', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1355120468.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (27, '2021-01-07 22:29:48', '2021-01-07 22:29:48', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1188510941.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (28, '2021-01-07 22:29:48', '2021-01-07 22:29:48', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1543633605.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (29, '2021-01-07 22:29:49', '2021-01-07 22:29:49', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1611242304.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (30, '2021-01-07 22:29:49', '2021-01-07 22:29:49', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1288422399.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (31, '2021-01-07 22:29:49', '2021-01-07 22:29:49', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_407953491.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (32, '2021-01-07 22:29:50', '2021-01-07 22:29:50', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_198728901.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (33, '2021-01-07 22:29:50', '2021-01-07 22:29:50', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_129631042.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (34, '2021-01-07 22:29:52', '2021-01-07 22:29:52', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1549873370.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (35, '2021-01-07 22:29:52', '2021-01-07 22:29:52', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_508381893.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (36, '2021-01-07 22:29:53', '2021-01-07 22:29:53', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_2144996402.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (37, '2021-01-07 22:29:53', '2021-01-07 22:29:53', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_302587571.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (38, '2021-01-07 22:29:53', '2021-01-07 22:29:53', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_371163460.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (39, '2021-01-07 22:29:54', '2021-01-07 22:29:54', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_444480165.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (40, '2021-01-07 22:29:55', '2021-01-07 22:29:55', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_745268476.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (41, '2021-01-07 22:29:55', '2021-01-07 22:29:55', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1292695485.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (42, '2021-01-07 22:29:55', '2021-01-07 22:29:55', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_916066411.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (43, '2021-01-07 22:29:56', '2021-01-07 22:29:56', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_2049282590.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (44, '2021-01-07 22:29:56', '2021-01-07 22:29:56', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1910398197.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (45, '2021-01-07 22:29:56', '2021-01-07 22:29:56', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1924992384.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (46, '2021-01-07 22:29:56', '2021-01-07 22:29:56', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1532905503.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (47, '2021-01-07 22:29:57', '2021-01-07 22:29:57', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1131513992.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (48, '2021-01-07 22:29:57', '2021-01-07 22:29:57', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1893123844.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (49, '2021-01-07 22:29:57', '2021-01-07 22:29:57', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_291459459.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (50, '2021-01-07 22:29:57', '2021-01-07 22:29:57', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_464515744.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (51, '2021-01-07 22:29:58', '2021-01-07 22:29:58', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_336099261.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (52, '2021-01-07 22:29:58', '2021-01-07 22:29:58', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_926132242.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (53, '2021-01-07 22:29:58', '2021-01-07 22:29:58', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1144721132.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (54, '2021-01-07 22:29:58', '2021-01-07 22:29:58', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_787504815.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (55, '2021-01-07 22:29:59', '2021-01-07 22:29:59', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1584752664.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (56, '2021-01-07 22:29:59', '2021-01-07 22:29:59', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1617871678.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (57, '2021-01-07 22:29:59', '2021-01-07 22:29:59', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_279108299.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (58, '2021-01-07 22:30:00', '2021-01-07 22:30:00', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1628104520.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (59, '2021-01-07 22:30:00', '2021-01-07 22:30:00', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_530057861.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (60, '2021-01-07 22:30:00', '2021-01-07 22:30:00', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_30359021.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (61, '2021-01-07 22:30:00', '2021-01-07 22:30:00', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_285294926.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (62, '2021-01-07 22:30:01', '2021-01-07 22:30:01', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1250063587.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (63, '2021-01-07 22:30:03', '2021-01-07 22:30:03', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_986687572.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (64, '2021-01-07 22:30:03', '2021-01-07 22:30:03', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_173675424.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (65, '2021-01-07 22:30:05', '2021-01-07 22:30:05', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1151848019.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (66, '2021-01-07 22:30:13', '2021-01-07 22:30:13', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_972890840.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (67, '2021-01-07 22:30:14', '2021-01-07 22:30:14', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_1565058760.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (68, '2021-01-07 22:30:14', '2021-01-07 22:30:14', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_453734388.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (69, '2021-01-07 22:30:15', '2021-01-07 22:30:15', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_396851367.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (70, '2021-01-07 22:46:16', '2021-01-07 22:46:16', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_414647894.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (71, '2021-01-07 22:46:16', '2021-01-07 22:46:16', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_663733300.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (72, '2021-01-07 22:49:38', '2021-01-07 22:49:38', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_607770074.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (73, '2021-01-07 22:50:48', '2021-01-07 22:50:48', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_PASS_946421682.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (74, '2021-01-07 22:59:06', '2021-01-07 22:59:06', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_FAIL_1002757978.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (75, '2021-01-07 23:00:14', '2021-01-07 23:00:14', NULL, '1', 'ACS_LocalTimeMINOR_FACE_VERIFY_FAIL_1606776486.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (76, '2021-01-07 23:04:12', '2021-01-07 23:04:12', NULL, '1', 'CARD_1_229188769.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (77, '2021-01-19 22:47:59', '2021-01-19 22:47:59', NULL, '1', 'CARD_1_340704832.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (78, '2021-01-19 22:48:14', '2021-01-19 22:48:14', NULL, '1', 'CARD_1_1208013836.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (79, '2021-01-19 22:48:16', '2021-01-19 22:48:16', NULL, '1', 'CARD_1_1409476902.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (80, '2021-01-19 22:48:20', '2021-01-19 22:48:20', NULL, '1', 'CARD_1_764890680.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (81, '2021-01-19 22:50:39', '2021-01-19 22:50:39', NULL, '1', 'CARD_1_1646550795.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (82, '2021-01-19 22:50:53', '2021-01-19 22:50:53', NULL, '1', 'CARD_1_377116646.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (83, '2021-01-19 22:51:11', '2021-01-19 22:51:11', NULL, '1', 'CARD_1_427420028.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (84, '2021-01-19 22:51:13', '2021-01-19 22:51:13', NULL, '1', 'CARD_1_1402831122.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (85, '2021-01-19 22:51:14', '2021-01-19 22:51:14', NULL, '1', 'CARD_1_16133285.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (86, '2021-01-19 22:51:24', '2021-01-19 22:51:24', NULL, '1', 'CARD_1_1616068006.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (87, '2021-01-19 22:51:27', '2021-01-19 22:51:27', NULL, '1', 'CARD_1_176995008.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (88, '2021-01-19 22:51:34', '2021-01-19 22:51:34', NULL, '1', 'CARD_1_519188135.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (89, '2021-01-19 22:51:43', '2021-01-19 22:51:43', NULL, '1', 'CARD_1_6614102.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (90, '2021-01-19 22:51:46', '2021-01-19 22:51:46', NULL, '1', 'CARD_1_85459687.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (91, '2021-01-19 22:51:47', '2021-01-19 22:51:47', NULL, '1', 'CARD_1_825943855.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (92, '2021-01-19 23:03:35', '2021-01-19 23:03:35', NULL, '1', 'CARD_1_593053101.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (93, '2021-01-19 23:03:37', '2021-01-19 23:03:37', NULL, '1', 'CARD_1_356468039.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (94, '2021-01-19 23:03:38', '2021-01-19 23:03:38', NULL, '1', 'CARD_1_158393055.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (95, '2021-01-19 23:03:41', '2021-01-19 23:03:41', NULL, '1', 'CARD_1_138240193.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (96, '2021-01-19 23:03:46', '2021-01-19 23:03:46', NULL, '1', 'CARD_1_1927904493.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (97, '2021-01-19 23:03:48', '2021-01-19 23:03:48', NULL, '1', 'CARD_1_1469590787.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (98, '2021-01-19 23:07:55', '2021-01-19 23:07:55', NULL, '1', 'CARD_1_1231062994.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (99, '2021-01-19 23:07:57', '2021-01-19 23:07:57', NULL, '1', 'CARD_1_448368603.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (100, '2021-01-24 16:39:55', '2021-01-24 16:39:55', NULL, '1', 'CARD_1_326949538.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (101, '2021-01-24 16:39:55', '2021-01-24 16:39:55', NULL, '1', 'CARD_1_1880921763.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (102, '2021-01-24 16:39:55', '2021-01-24 16:39:55', NULL, '1', 'CARD_1_1412964134.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (103, '2021-01-24 16:39:56', '2021-01-24 16:39:56', NULL, '1', 'CARD_1_279014976.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (104, '2021-01-24 16:39:58', '2021-01-24 16:39:58', NULL, '1', 'CARD_1_1612604520.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (105, '2021-01-24 16:41:16', '2021-01-24 16:41:16', NULL, '1', 'CARD_1_1736918334.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (106, '2021-01-24 16:41:22', '2021-01-24 16:41:22', NULL, '1', 'CARD_1_1404875661.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (107, '2021-01-24 16:41:38', '2021-01-24 16:41:38', NULL, '1', 'CARD_1_561513947.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (108, '2021-01-24 16:41:43', '2021-01-24 16:41:43', NULL, '1', 'CARD_1_1619415092.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (109, '2021-01-24 16:41:58', '2021-01-24 16:41:58', NULL, '1', 'CARD_1_314571041.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (110, '2021-01-24 16:42:06', '2021-01-24 16:42:06', NULL, '1', 'CARD_1_826764128.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (111, '2021-01-24 16:45:18', '2021-01-24 16:45:18', NULL, '1', 'CARD_1_1410297080.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (112, '2021-01-24 16:45:22', '2021-01-24 16:45:22', NULL, '1', 'CARD_1_1904582468.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (113, '2021-01-24 16:45:26', '2021-01-24 16:45:26', NULL, '1', 'CARD_1_507750443.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (114, '2021-01-24 16:50:10', '2021-01-24 16:50:10', NULL, '1', 'CARD_1_1344833064.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (115, '2021-01-24 16:50:18', '2021-01-24 16:50:18', NULL, '1', 'CARD_1_648100792.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (116, '2021-01-24 16:50:20', '2021-01-24 16:50:20', NULL, '1', 'CARD_1_1721629283.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (117, '2021-01-24 16:50:23', '2021-01-24 16:50:23', NULL, '1', 'CARD_1_653992295.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (118, '2021-01-24 16:51:21', '2021-01-24 16:51:21', NULL, '1', 'CARD_1_410811724.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (119, '2021-01-24 16:51:41', '2021-01-24 16:51:41', NULL, '1', 'CARD_1_1334328463.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (120, '2021-01-24 16:52:28', '2021-01-24 16:52:28', NULL, '1', 'CARD_1_1580398156.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (121, '2021-01-24 16:54:37', '2021-01-24 16:54:37', NULL, '1', 'CARD_1_1342552420.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (122, '2021-01-24 16:54:38', '2021-01-24 16:54:38', NULL, '1', 'CARD_1_188727257.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (123, '2021-01-24 16:54:44', '2021-01-24 16:54:44', NULL, '1', 'CARD_1_1066065105.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (124, '2021-01-24 17:02:59', '2021-01-24 17:02:59', NULL, '1', 'CARD_1_1972393144.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (125, '2021-01-24 17:03:03', '2021-01-24 17:03:03', NULL, '1', 'CARD_1_348890733.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (126, '2021-01-24 17:03:05', '2021-01-24 17:03:05', NULL, '1', 'CARD_1_1800178863.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (127, '2021-01-24 17:03:07', '2021-01-24 17:03:07', NULL, '1', 'CARD_1_2134731214.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (128, '2021-01-24 17:03:10', '2021-01-24 17:03:10', NULL, '1', 'CARD_1_1418881646.bmp', 'MINOR_FACE_VERIFY_FAIL', '', '');
INSERT INTO `hk_scan` VALUES (129, '2021-01-24 17:03:17', '2021-01-24 17:03:17', NULL, '1', 'CARD_1_1245708978.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (130, '2021-01-24 17:03:29', '2021-01-24 17:03:29', NULL, '1', 'CARD_1_1574275292.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (131, '2021-10-02 16:27:56', '2021-10-02 16:27:56', NULL, '1', 'CARD_1_1465587628.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (132, '2021-10-02 16:27:57', '2021-10-02 16:27:57', NULL, '1', 'CARD_1_880162808.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (133, '2021-10-02 16:27:57', '2021-10-02 16:27:57', NULL, '1', 'CARD_1_179112210.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (134, '2021-10-02 16:27:58', '2021-10-02 16:27:58', NULL, '1', 'CARD_1_640618508.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (135, '2021-10-02 16:37:46', '2021-10-02 16:37:46', NULL, '1', 'CARD_1_1562148909.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (136, '2021-10-02 16:50:13', '2021-10-02 16:50:13', NULL, '1', 'CARD_1_1884030218.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (137, '2021-10-02 16:50:13', '2021-10-02 16:50:13', NULL, '1', 'CARD_1_1628511215.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (138, '2021-10-02 16:50:13', '2021-10-02 16:50:13', NULL, '1', 'CARD_1_2069120613.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (139, '2021-10-02 16:50:13', '2021-10-02 16:50:13', NULL, '1', 'CARD_1_666882037.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (140, '2021-10-02 16:50:13', '2021-10-02 16:50:13', NULL, '1', 'CARD_1_902721269.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (141, '2021-10-02 16:50:13', '2021-10-02 16:50:13', NULL, '1', 'CARD_1_1839510151.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (142, '2021-10-02 16:50:13', '2021-10-02 16:50:13', NULL, '1', 'CARD_1_908220539.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (143, '2021-10-02 16:50:26', '2021-10-02 16:50:26', NULL, '1', 'CARD_1_634048218.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (144, '2021-10-02 16:50:28', '2021-10-02 16:50:28', NULL, '1', 'CARD_1_141964075.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (145, '2021-10-02 18:08:23', '2021-10-02 18:08:23', NULL, '1', 'CARD_1_99547231.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (146, '2021-10-02 18:15:30', '2021-10-02 18:15:30', NULL, '1', 'CARD_1_2083711789.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (147, '2021-10-02 18:16:46', '2021-10-02 18:16:46', NULL, '1', 'CARD_1_2141619603.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (148, '2021-10-02 18:16:58', '2021-10-02 18:16:58', NULL, '1', 'CARD_1_1607898380.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (149, '2021-10-02 18:19:18', '2021-10-02 18:19:18', NULL, '1', 'CARD_1_1288499181.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (150, '2021-10-02 18:21:09', '2021-10-02 18:21:09', NULL, '1', 'CARD_1_1912947801.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (151, '2021-10-02 18:21:21', '2021-10-02 18:21:21', NULL, '1', 'CARD_1_1819861965.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (152, '2021-10-02 18:22:31', '2021-10-02 18:22:31', NULL, '1', 'CARD_1_1895368163.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (153, '2021-10-02 18:22:34', '2021-10-02 18:22:34', NULL, '1', 'CARD_1_1252168887.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (154, '2021-10-02 18:22:34', '2021-10-02 18:22:34', NULL, '1', 'CARD_1_1453366533.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (155, '2021-10-02 18:22:37', '2021-10-02 18:22:37', NULL, '1', 'CARD_1_1038173797.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (156, '2021-10-05 10:30:02', '2021-10-05 10:30:02', NULL, '1', 'CARD_1_1296334658.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (157, '2021-10-05 10:32:45', '2021-10-05 10:32:45', NULL, '1', 'CARD_1_1515354966.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (158, '2021-10-05 10:34:04', '2021-10-05 10:34:04', NULL, '1', 'CARD_1_1974943057.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (159, '2021-10-05 10:34:06', '2021-10-05 10:34:06', NULL, '1', 'CARD_1_1443018293.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (160, '2021-10-05 10:34:06', '2021-10-05 10:34:06', NULL, '1', 'CARD_1_1578136242.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (161, '2021-10-05 10:34:15', '2021-10-05 10:34:15', NULL, '1', 'CARD_1_2125105776.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (162, '2021-10-05 10:35:04', '2021-10-05 10:35:04', NULL, '1', 'CARD_1_282751235.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (163, '2021-10-05 10:35:06', '2021-10-05 10:35:06', NULL, '1', 'CARD_1_1879048744.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (164, '2021-10-05 10:35:07', '2021-10-05 10:35:07', NULL, '1', 'CARD_1_1129837160.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (165, '2021-10-05 10:38:55', '2021-10-05 10:38:55', NULL, '1', 'CARD_1_1119333571.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (166, '2021-10-05 10:39:30', '2021-10-05 10:39:30', NULL, '1', 'CARD_1_826735669.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (167, '2021-10-05 10:45:04', '2021-10-05 10:45:04', NULL, '1', 'CARD_1_914146565.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (168, '2021-10-05 10:45:05', '2021-10-05 10:45:05', NULL, '1', 'CARD_1_86018817.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (169, '2021-10-05 10:46:34', '2021-10-05 10:46:34', NULL, '1', 'CARD_1_1569614265.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (170, '2021-10-05 10:46:45', '2021-10-05 10:46:45', NULL, '1', 'CARD_1_551872279.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (171, '2021-10-05 10:48:33', '2021-10-05 10:48:33', NULL, '1', 'CARD_1_210464595.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (172, '2021-10-05 10:48:33', '2021-10-05 10:48:33', NULL, '1', 'CARD_1_1628154993.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (173, '2021-10-05 10:48:42', '2021-10-05 10:48:42', NULL, '1', 'CARD_1_166270370.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (174, '2021-10-05 10:48:50', '2021-10-05 10:48:50', NULL, '1', 'CARD_1_235838757.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (175, '2021-10-05 10:48:53', '2021-10-05 10:48:53', NULL, '1', 'CARD_1_1695445386.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (176, '2021-10-05 10:48:58', '2021-10-05 10:48:58', NULL, '1', 'CARD_1_905463458.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (177, '2021-10-05 10:50:34', '2021-10-05 10:50:34', NULL, '1', 'CARD_1_208304935.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (178, '2021-10-05 10:51:04', '2021-10-05 10:51:04', NULL, '1', 'CARD_1_319121981.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (179, '2021-10-05 10:51:35', '2021-10-05 10:51:35', NULL, '1', 'CARD_1_547499294.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (180, '2021-10-05 10:54:40', '2021-10-05 10:54:40', NULL, '1', 'CARD_1_580203809.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (181, '2021-10-05 10:54:40', '2021-10-05 10:54:40', NULL, '1', 'CARD_1_1640699175.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (182, '2021-10-05 11:01:27', '2021-10-05 11:01:27', NULL, '1', 'CARD_1_1026055298.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (183, '2021-10-05 11:10:21', '2021-10-05 11:10:21', NULL, '1', 'CARD_1_605236517.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (184, '2021-10-05 11:10:21', '2021-10-05 11:10:21', NULL, '1', 'CARD_1_515475556.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (185, '2021-10-05 11:10:25', '2021-10-05 11:10:25', NULL, '1', 'CARD_1_1426587189.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (186, '2021-10-05 11:13:25', '2021-10-05 11:13:25', NULL, '1', 'CARD_1_1286656770.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (187, '2021-10-05 11:15:49', '2021-10-05 11:15:49', NULL, '1', 'CARD_1_2065482862.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (188, '2021-10-05 11:18:38', '2021-10-05 11:18:38', NULL, '1', 'CARD_1_1132139564.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (189, '2021-10-05 11:40:49', '2021-10-05 11:40:49', NULL, '1', 'CARD_1_938573684.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (190, '2021-10-05 11:56:40', '2021-10-05 11:56:40', NULL, '1', 'CARD_1_1279361133.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (191, '2021-10-06 09:24:27', '2021-10-06 09:24:27', NULL, '1', 'CARD_1_765097933.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (192, '2021-10-06 09:24:28', '2021-10-06 09:24:28', NULL, '1', 'CARD_1_1431393695.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (193, '2021-10-06 09:24:28', '2021-10-06 09:24:28', NULL, '1', 'CARD_1_1309353201.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
INSERT INTO `hk_scan` VALUES (194, '2021-10-06 09:24:29', '2021-10-06 09:24:29', NULL, '1', 'CARD_1_395492592.bmp', 'MINOR_FACE_VERIFY_PASS', '', '');
COMMIT;

-- ----------------------------
-- Table structure for jwt_blacklists
-- ----------------------------
DROP TABLE IF EXISTS `jwt_blacklists`;
CREATE TABLE `jwt_blacklists` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `jwt` text DEFAULT NULL COMMENT 'jwt',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_jwt_blacklists_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of jwt_blacklists
-- ----------------------------
BEGIN;
INSERT INTO `jwt_blacklists` VALUES (57, '2020-07-15 17:19:21', '2020-07-15 17:19:21', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNTk1Mzg1MjEyLCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE1OTQ3Nzk0MTJ9.TC6EGAoJimAHoWqPFc_OH0YeQLDC3HzxDf5-Mo2j3SU');
INSERT INTO `jwt_blacklists` VALUES (58, '2020-11-05 15:45:31', '2020-11-05 15:45:31', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA1MDgwMTM0LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDQ0NzQzMzR9.d9TCciG44Dzah4u16oLX-HuuxZrk93wTGxQI9yfUI5c');
INSERT INTO `jwt_blacklists` VALUES (59, '2020-11-05 16:22:08', '2020-11-05 16:22:08', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA1MTY3MTY0LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDQ1NjEzNjR9.zFP4MUNwnyrKaque3Ib1bm5PRs2PBUEFCoP1lw41Koc');
INSERT INTO `jwt_blacklists` VALUES (60, '2020-11-06 15:45:36', '2020-11-06 15:45:36', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA1MTcxMTMwLCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDQ1NjUzMzB9.vDLl8jTad_l-1x6JjEbBKx01J7iou8Dcz_Q7f6FolL8');
INSERT INTO `jwt_blacklists` VALUES (61, '2020-11-06 16:30:53', '2020-11-06 16:30:53', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA1MjU0OTA1LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDQ2NDkxMDV9.s8vM2KybOqWnsimsoKK4gzrraLrc_HErZDRh7ltw1Ww');
INSERT INTO `jwt_blacklists` VALUES (62, '2020-11-08 16:26:06', '2020-11-08 16:26:06', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA1MjU4MTQ4LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDQ2NTIzNDh9.XnUNo02dAwjncRJBDXBa77aQ5q7DXMiHPq9NJdBqAq8');
INSERT INTO `jwt_blacklists` VALUES (63, '2020-11-13 15:45:56', '2020-11-13 15:45:56', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA1NDMwODc2LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDQ4MjUwNzZ9.TWKK0PeC3yN1jdHgpM3LCZ-mMyQsiy18odQwnPQZqPs');
INSERT INTO `jwt_blacklists` VALUES (64, '2020-11-13 16:44:42', '2020-11-13 16:44:42', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA1ODYxODU5LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDUyNTYwNTl9.cXB8CQJmOCsIqi818wAySeTOpuTA7uwASx1w8kRAz9w');
INSERT INTO `jwt_blacklists` VALUES (65, '2020-11-13 17:01:39', '2020-11-13 17:01:39', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA1ODYyNDM0LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDUyNTY2MzR9.1MplmOmi-PQcCtRQnl-6nFeRdF6lJLNteFfRQv1Q44o');
INSERT INTO `jwt_blacklists` VALUES (66, '2020-11-20 10:30:25', '2020-11-20 10:30:25', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA1ODYxOTI5LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDUyNTYxMjl9.FrlpxRWF9dGQW-s09WoTBBM0OM6IkE3AnsccDPVEQSg');
INSERT INTO `jwt_blacklists` VALUES (67, '2020-12-02 22:42:55', '2020-12-02 22:42:55', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiMGViMDg3MzItZTNkNy00NjZmLTg1N2UtZTE4MDQ4MzExOWM3IiwiSUQiOjEsIlVzZXJuYW1lIjoiYWRtaW4iLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiQnVmZmVyVGltZSI6ODY0MDAsImV4cCI6MTYwNzQyMTYyNiwiaXNzIjoicW1QbHVzIiwibmJmIjoxNjA2ODE1ODI2fQ.eurend_5a5xTtw1pyvDLjvpRkY_QNjlgyhvsmF2YW9Y');
INSERT INTO `jwt_blacklists` VALUES (68, '2020-12-11 17:01:46', '2020-12-11 17:01:46', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA4MTMwMDM2LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDc1MjQyMzZ9.hWmgieJrlZUcq2Etp1IVCPKipfIwEpAU5sGpwvN2kHk');
INSERT INTO `jwt_blacklists` VALUES (69, '2021-01-02 21:12:56', '2021-01-02 21:12:56', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEwLCJOaWNrTmFtZSI6Iui2hee6p-euoeeQhuWRmCIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjA5NzQ1MjE4LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MDkxMzk0MTh9.6TyjSsu10EVSc99NSReNwCdSx27CJqlJHWn0QUr1k1I');
INSERT INTO `jwt_blacklists` VALUES (70, '2021-10-06 16:31:24', '2021-10-06 16:31:24', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjM0MTEzNzQxLCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzM1MDc5NDF9.C2Rz4UK6KVwjSKdkXKjCN4eGktcVtt7s2lwuMu0NKXg');
INSERT INTO `jwt_blacklists` VALUES (71, '2021-10-07 11:08:27', '2021-10-07 11:08:27', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjMzNzY1MTk2LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzMxNTkzOTZ9.WKzfh-CT6h9-iAS-d1P4rB5MQnMlQ9iRRczgSjHz0SA');
INSERT INTO `jwt_blacklists` VALUES (72, '2021-10-07 11:34:33', '2021-10-07 11:34:33', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjM0MTgxMjk0LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzM1NzU0OTR9.iqZYZ7CwEtE4hIPgxxJRxc1sC1rhRYsJYTUNGVakMmY');
INSERT INTO `jwt_blacklists` VALUES (73, '2021-10-07 11:35:06', '2021-10-07 11:35:06', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2JlZWRmNDctZjgyZS00ODVjLTgxNTItZDY1NzJjNDg5NmFjIiwiSUQiOjMyLCJOaWNrTmFtZSI6Iua4qeaBqSIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjM0MTgyNDg1LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzM1NzY2ODV9.Zcal-EolPwqvLW0IDDiYSbgx7fqQdHIkCDIMUgw18KY');
INSERT INTO `jwt_blacklists` VALUES (74, '2021-10-07 11:35:46', '2021-10-07 11:35:46', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjM0MTgyNTEyLCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzM1NzY3MTJ9.HyClreCZnxFv3rJupHz0d8wO6LCyUJgM6gC8NwQ2I7k');
INSERT INTO `jwt_blacklists` VALUES (75, '2021-10-11 13:46:42', '2021-10-11 13:46:42', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjM0NTI3MDQ0LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzM5MjEyNDR9.ZoFzmIl8MuwMf-vm7p9SeJuTG3YV4rEjKBR-qYhemi8');
INSERT INTO `jwt_blacklists` VALUES (76, '2021-10-11 15:41:40', '2021-10-11 15:41:40', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjM0NTQyODk0LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzM5MzcwOTR9.wt8CkWYuit-BnM1QwolSkIRmlRt-O3BDLKzdc6WOE88');
INSERT INTO `jwt_blacklists` VALUES (77, '2021-10-18 15:13:11', '2021-10-18 15:13:11', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2JlZWRmNDctZjgyZS00ODVjLTgxNTItZDY1NzJjNDg5NmFjIiwiSUQiOjMyLCJOaWNrTmFtZSI6Iua4qeaBqSIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjM0NTQyOTQ4LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzM5MzcxNDh9.xDocD0sdsOC_-XLFnebiolNmvkCPAhKvMWESbQVWtBE');
INSERT INTO `jwt_blacklists` VALUES (78, '2021-10-18 15:31:19', '2021-10-18 15:31:19', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjM1MTQ2OTQzLCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzQ1NDExNDN9.tUjVQz8xgtCqms4NwebN5UF8seB0dn3BIPiR_LUq-ZI');
INSERT INTO `jwt_blacklists` VALUES (79, '2021-10-18 22:33:20', '2021-10-18 22:33:20', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjM1MTUzMzMyLCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzQ1NDc1MzJ9.ZRSrovFC3VtW-oD_koTikKKTuupo7242fOPWFBFhM7A');
INSERT INTO `jwt_blacklists` VALUES (80, '2021-10-19 11:47:13', '2021-10-19 11:47:13', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjM1MjEzMTU2LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzQ2MDczNTZ9.bGabmTfZjtyZZAvXzYDmfu2Ib_fBAZYvcywfp9wk4P4');
INSERT INTO `jwt_blacklists` VALUES (81, '2021-10-19 17:41:13', '2021-10-19 17:41:13', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjM1MjQxMDQ5LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzQ2MzUyNDl9.9ZQdSgizzVRtdlJCdHr3maJDl6nMSqSmHsbNriQpdKE');
INSERT INTO `jwt_blacklists` VALUES (82, '2021-10-19 17:41:39', '2021-10-19 17:41:39', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2JlZWRmNDctZjgyZS00ODVjLTgxNTItZDY1NzJjNDg5NmFjIiwiSUQiOjMyLCJOaWNrTmFtZSI6Iua4qeaBqSIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjM1MjQxMjgzLCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzQ2MzU0ODN9.QsFu3_xCDUgnFf-g4HTVYr0qHus8qs4IithxT-VaGGw');
INSERT INTO `jwt_blacklists` VALUES (83, '2021-10-19 17:42:22', '2021-10-19 17:42:22', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2JlZWRmNDctZjgyZS00ODVjLTgxNTItZDY1NzJjNDg5NmFjIiwiSUQiOjMyLCJOaWNrTmFtZSI6Iua4qeaBqSIsIkF1dGhvcml0eUlkIjoiODg4IiwiZXhwIjoxNjM1MjQxMzI3LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzQ2MzU1Mjd9.nIMTr_fVv4QX66lkqqwtSn9IjIvGBHB_UU6Z2fUTOck');
INSERT INTO `jwt_blacklists` VALUES (84, '2021-10-19 18:01:52', '2021-10-19 18:01:52', NULL, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVVUlEIjoiY2UwZDY2ODUtYzE1Zi00MTI2LWE1YjQtODkwYmM5ZDIzNTZkIiwiSUQiOjEsIk5pY2tOYW1lIjoi6LaF57qn566h55CG5ZGYIiwiQXV0aG9yaXR5SWQiOiIxIiwiZXhwIjoxNjM1MjQxMzQ4LCJpc3MiOiJxbVBsdXMiLCJuYmYiOjE2MzQ2MzU1NDh9.KSQsY2R9UZJ-QLm2zBVMsioASUYp85xkGFXlu8oGJSM');
COMMIT;

-- ----------------------------
-- Table structure for s_s_mount_product_log
-- ----------------------------
DROP TABLE IF EXISTS `s_s_mount_product_log`;
CREATE TABLE `s_s_mount_product_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `cabinet_id` int(11) DEFAULT NULL,
  `product_id` varchar(255) DEFAULT NULL,
  `product_name` varchar(2000) DEFAULT NULL COMMENT '货物名称',
  `product_number` int(10) DEFAULT NULL COMMENT '货物变更',
  `pre_number` int(10) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_s_s_mount_product_log_deleted_at` (`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of s_s_mount_product_log
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_cabinet
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_cabinet`;
CREATE TABLE `smart_storage_cabinet` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `cabinet_id` int(11) DEFAULT NULL,
  `cabinet_name` varchar(2000) DEFAULT NULL,
  `cabinet_position` varchar(2000) DEFAULT NULL,
  `max_weight` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `cabinet_id` (`cabinet_id`) USING BTREE,
  KEY `idx_smart_storage_cabinet_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_cabinet
-- ----------------------------
BEGIN;
INSERT INTO `smart_storage_cabinet` VALUES (17, '2020-11-08 19:15:01', '2021-10-02 16:17:51', NULL, 3, 'COM1-3-1', 'COM1-3-1', 0);
INSERT INTO `smart_storage_cabinet` VALUES (18, '2021-10-06 14:34:40', '2021-10-06 14:34:40', NULL, 4, 'COM1-3-2', 'COM1-3-2', 0);
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_cabinet_product
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_cabinet_product`;
CREATE TABLE `smart_storage_cabinet_product` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `cabinet_id` int(11) DEFAULT NULL,
  `product_id` varchar(255) DEFAULT NULL,
  `weight` int(11) DEFAULT NULL,
  `product_number` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `cabinet_id` (`cabinet_id`,`product_id`) USING BTREE,
  KEY `product_id` (`product_id`) USING BTREE,
  KEY `idx_smart_storage_cabinet_product_deleted_at` (`deleted_at`) USING BTREE,
  CONSTRAINT `smart_storage_cabinet_product_ibfk_1` FOREIGN KEY (`cabinet_id`) REFERENCES `smart_storage_cabinet` (`cabinet_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `smart_storage_cabinet_product_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `smart_storage_product` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_cabinet_product
-- ----------------------------
BEGIN;
INSERT INTO `smart_storage_cabinet_product` VALUES (78, '2021-10-02 16:22:43', '2021-10-06 09:26:21', 3, '123', 386, 1, NULL);
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_com_log
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_com_log`;
CREATE TABLE `smart_storage_com_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `func` varchar(255) DEFAULT NULL,
  `isret` varchar(255) DEFAULT NULL,
  `tatoo` varchar(255) DEFAULT NULL,
  `sendCmd` varchar(255) DEFAULT NULL,
  `receiveCmd` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_smart_storage_com_log_deleted_at` (`deleted_at`) USING BTREE,
  KEY `updated_at` (`updated_at`) USING BTREE,
  KEY `func` (`func`,`tatoo`) USING BTREE,
  KEY `receiveCmd` (`receiveCmd`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8786 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_com_log
-- ----------------------------
BEGIN;
INSERT INTO `smart_storage_com_log` VALUES (8663, '2021-01-24 16:34:47', '2021-01-24 16:34:47', NULL, '33', '31', '19a1', '020e3331013100000019a1015e03', '02 13 33 31 01 31 37 00 00 00 00 00 00 19 a1 5a 01 f4 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8664, '2021-01-24 16:34:47', '2021-01-24 16:34:47', NULL, '35', '31', '43b5', '020f353101313000000043b501cf03', '02 10 35 31 01 31 30 00 00 00 43 b5 5a 02 2a 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8665, '2021-01-24 16:34:48', '2021-01-24 16:34:48', NULL, '35', '31', '78e8', '020f353101313000000078e8023703', '02 10 35 31 01 31 30 00 00 00 78 e8 5a 02 92 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8666, '2021-01-24 16:34:49', '2021-01-24 16:34:50', NULL, '35', '31', '350b', '020f3531013132000000350b011903', '02 10 35 31 01 31 32 00 00 00 35 0b 5a 01 74 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8667, '2021-01-24 16:34:50', '2021-01-24 16:34:50', NULL, '35', '31', '7421', '020f35310131310000007421016d03', '02 10 35 31 01 31 31 00 00 00 74 21 5a 01 c8 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8668, '2021-01-24 16:35:11', '2021-01-24 16:35:11', NULL, '34', '31', 'ca41', '021234310131e8030000000000ca41029f03', '02 13 34 31 01 31 fa 03 00 00 00 00 00 ca 41 5a 03 0c 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8669, '2021-01-24 16:35:12', '2021-01-24 16:35:12', NULL, '35', '31', '0701', '020f3531013130000000070100df03', '02 10 35 31 01 31 30 00 00 00 07 01 5a 01 3a 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8670, '2021-01-24 16:35:14', '2021-01-24 16:35:14', NULL, '35', '31', 'aa30', '020f3531013131000000aa3001b203', '02 10 35 31 01 31 31 00 00 00 aa 30 5a 02 0d 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8671, '2021-01-24 16:35:37', '2021-01-24 16:35:37', NULL, '32', '31', 'c2c4', '020e32310131010200c2c4022c03', '02 13 32 31 01 31 f4 01 00 00 01 02 00 c2 c4 5a 03 80 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8672, '2021-01-24 16:35:37', '2021-01-24 16:35:37', NULL, '36', '31', 'b00b', '021b363101313100007a430000000064000000000000b00b02c103', '02 1c 36 31 01 31 31 00 00 7a 43 00 00 00 00 64 00 00 00 00 00 00 b0 0b 5a 03 1c 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8673, '2021-01-24 16:35:37', '2021-01-24 16:35:37', NULL, '35', '31', '48b0', '020f353101313000000048b001cf03', '02 10 35 31 01 31 30 00 00 00 48 b0 5a 02 2a 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8674, '2021-01-24 16:35:38', '2021-01-24 16:35:38', NULL, '35', '31', '7279', '020f3531013130000000727901c203', '02 10 35 31 01 31 30 00 00 00 72 79 5a 02 1d 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8675, '2021-01-24 16:35:39', '2021-01-24 16:35:39', NULL, '35', '31', '5c0d', '020f35310131320000005c0d014203', '02 10 35 31 01 31 32 00 00 00 5c 0d 5a 01 9d 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8676, '2021-01-24 16:35:40', '2021-01-24 16:35:40', NULL, '35', '31', '9344', '020f3531013131000000934401af03', '02 10 35 31 01 31 31 00 00 00 93 44 5a 02 0a 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8677, '2021-01-24 16:35:50', '2021-01-24 16:35:55', NULL, '37', '31', '147c', '020e37313031000000147c016703', '02 3f 37 31 30 31 00 00 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 00 00 14 7c 5a 0d 72 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8678, '2021-01-24 16:36:10', '2021-01-24 16:36:15', NULL, '37', '31', '283f', '020e37313131010000283f014003', '02 3f 37 31 31 31 02 00 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 00 80 01 00 00 28 3f 5a 0d 4d 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8679, '2021-01-24 16:36:17', '2021-01-24 16:36:17', NULL, '35', '31', '4b9c', '020f35310131300000004b9c01be03', '02 10 35 31 01 31 30 00 00 00 4b 9c 5a 02 19 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8680, '2021-10-02 16:22:57', '2021-10-02 16:22:57', NULL, '34', '31', '0761', '021234330131e8030000000000076101fe03', '02 13 34 33 01 31 e8 03 00 00 00 00 00 07 61 5a 02 59 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8681, '2021-10-02 16:22:58', '2021-10-02 16:22:58', NULL, '35', '31', '8be7', '020f35330131300000008be7024b03', '02 10 35 33 01 31 30 00 00 00 8b e7 5a 02 a6 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8682, '2021-10-02 16:23:00', '2021-10-02 16:23:00', NULL, '35', '31', '5080', '020f3533013131000000508001aa03', '02 10 35 33 01 31 31 00 00 00 50 80 5a 02 05 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8683, '2021-10-02 16:23:20', '2021-10-02 16:23:20', NULL, '32', '31', 'f25f', '020e32330131010100f25f01f803', '02 13 32 33 01 31 81 01 00 00 01 01 00 f2 5f 5a 02 d9 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8684, '2021-10-02 16:23:20', '2021-10-02 16:23:20', NULL, '36', '31', 'e62f', '021b36330131310080c0430000000064000000000000e62f03e303', '02 1c 36 33 01 31 31 00 80 c0 43 00 00 00 00 64 00 00 00 00 00 00 e6 2f 5a 04 3e 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8685, '2021-10-02 16:23:20', '2021-10-02 16:23:21', NULL, '35', '31', 'a34d', '020f3533013130000000a34d01c903', '02 10 35 33 01 31 30 00 00 00 a3 4d 5a 02 24 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8686, '2021-10-02 16:23:21', '2021-10-02 16:23:21', NULL, '35', '31', '9bba', '020f35330131300000009bba022e03', '02 10 35 33 01 31 30 00 00 00 9b ba 5a 02 89 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8687, '2021-10-02 16:23:22', '2021-10-02 16:23:23', NULL, '35', '31', 'c5e7', '020f3533013132000000c5e7028703', '02 10 35 33 01 31 32 00 00 00 c5 e7 5a 02 e2 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8688, '2021-10-02 16:23:23', '2021-10-02 16:23:23', NULL, '35', '31', 'd1b1', '020f3533013131000000d1b1025c03', '02 10 35 33 01 31 31 00 00 00 d1 b1 5a 02 b7 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8689, '2021-10-02 16:23:49', '2021-10-02 16:23:50', NULL, '37', '31', '23a5', '020e3733303100000023a501a103', '02 3f 37 33 30 31 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 00 00 00 23 a5 5a 03 ac 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8690, '2021-10-02 16:23:51', '2021-10-02 16:23:51', NULL, '35', '31', 'd9f6', '020f3533013130000000d9f602a803', '02 10 35 33 01 31 30 00 00 00 d9 f6 5a 03 03 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8691, '2021-10-02 16:23:53', '2021-10-02 16:23:53', NULL, '35', '31', 'ef66', '020f3533013131000000ef66022f03', '02 10 35 33 01 31 31 00 00 00 ef 66 5a 02 8a 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8692, '2021-10-02 16:24:01', '2021-10-02 16:24:03', NULL, '37', '31', 'e5c7', '020e37333131010000e5c7028703', '02 3f 37 33 31 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 01 00 00 e5 c7 5a 04 94 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8693, '2021-10-02 16:24:03', '2021-10-02 16:24:03', NULL, '35', '31', 'f045', '020f3533013130000000f045020e03', '02 10 35 33 01 31 30 00 00 00 f0 45 5a 02 69 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8694, '2021-10-02 16:24:05', '2021-10-02 16:24:05', NULL, '35', '31', 'd225', '020f3533013130000000d22501d003', '02 10 35 33 01 31 30 00 00 00 d2 25 5a 02 2b 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8695, '2021-10-02 16:24:05', '2021-10-02 16:24:05', NULL, '35', '31', 'beb9', '020f3533013132000000beb9025203', '02 10 35 33 01 31 32 00 00 00 be b9 5a 02 ad 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8696, '2021-10-02 18:16:58', '2021-10-02 18:16:59', NULL, '37', '31', '90ac', '020e3733303102000090ac021703', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 90 ac 5a 04 24 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8697, '2021-10-02 18:16:59', '2021-10-02 18:17:00', NULL, '35', '31', 'af3a', '020f3533013130000000af3a01c203', '02 10 35 33 01 31 30 00 00 00 af 3a 5a 02 1d 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8698, '2021-10-02 18:17:02', '2021-10-02 18:17:02', NULL, '35', '31', '6561', '020f3533013132000000656101a103', '02 10 35 33 01 31 32 00 00 00 65 61 5a 01 fc 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8699, '2021-10-02 18:22:29', '2021-10-02 18:22:31', NULL, '37', '31', '1392', '020e373330310200001392018003', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 13 92 31 03 64 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8700, '2021-10-02 18:22:34', '2021-10-02 18:22:34', NULL, '37', '31', '7238', '020e373330310200007238018503', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 72 38 31 03 69 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8701, '2021-10-02 18:22:34', '2021-10-02 18:22:34', NULL, '35', '31', '9673', '020f3533013130000000967301e203', '02 10 35 33 01 31 30 00 00 00 96 73 5a 02 3d 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8702, '2021-10-02 18:22:36', '2021-10-02 18:22:36', NULL, '35', '31', 'dea9', '020f3533013132000000dea9026203', '02 10 35 33 01 31 32 00 00 00 de a9 5a 02 bd 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8703, '2021-10-05 10:54:40', '2021-10-05 10:54:41', NULL, '37', '31', 'a017', '020e37333031020000a017019203', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 a0 17 5a 03 9f 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8704, '2021-10-05 10:54:41', '2021-10-05 10:54:42', NULL, '35', '31', 'eb0f', '020f3533013130000000eb0f01d303', '02 10 35 33 01 31 30 00 00 00 eb 0f 5a 02 2e 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8705, '2021-10-05 10:54:43', '2021-10-05 10:54:44', NULL, '35', '31', '81b5', '020f353301313200000081b5021103', '02 10 35 33 01 31 32 00 00 00 81 b5 5a 02 6c 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8706, '2021-10-05 11:01:27', '2021-10-05 11:01:27', NULL, '37', '31', 'c484', '020e37333031020000c484022303', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 c4 84 31 04 07 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8707, '2021-10-05 11:02:00', '2021-10-05 11:02:00', NULL, '35', '31', '39db', '020f353301313000000039db01ed03', '02 10 35 33 01 31 30 00 00 00 39 db 5a 02 48 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8708, '2021-10-05 11:02:02', '2021-10-05 11:02:08', NULL, '35', '31', '5a84', '020f35330131320000005a8401b903', '02 10 35 33 01 31 32 00 00 00 5a 84 5a 02 14 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8709, '2021-10-05 11:10:21', '2021-10-05 11:10:21', NULL, '37', '31', '6225', '020e373330310200006225016203', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 62 25 31 03 46 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8710, '2021-10-05 11:10:27', '2021-10-05 11:10:27', NULL, '35', '31', 'f93d', '020f3533013130000000f93d020f03', '02 10 35 33 01 31 30 00 00 00 f9 3d 5a 02 6a 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8711, '2021-10-05 11:10:29', '2021-10-05 11:10:36', NULL, '35', '31', 'f5eb', '020f3533013132000000f5eb02bb03', '02 10 35 33 01 31 32 00 00 00 f5 eb 5a 03 16 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8712, '2021-10-05 11:13:25', '2021-10-05 11:13:25', NULL, '37', '31', '6878', '020e37333031020000687801bb03', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 68 78 31 03 9f 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8713, '2021-10-05 11:13:28', '2021-10-05 11:13:28', NULL, '35', '31', '84d0', '020f353301313000000084d0022d03', '02 10 35 33 01 31 30 00 00 00 84 d0 5a 02 88 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8714, '2021-10-05 11:13:30', '2021-10-05 11:13:59', NULL, '35', '31', 'b82f', '020f3533013132000000b82f01c203', '02 10 35 33 01 31 32 00 00 00 b8 2f 5a 02 1d 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8715, '2021-10-05 11:15:49', '2021-10-05 11:15:49', NULL, '37', '31', 'fa4e', '020e37333031020000fa4e022303', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 fa 4e 31 04 07 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8716, '2021-10-05 11:16:01', '2021-10-05 11:16:01', NULL, '35', '31', '8bdd', '020f35330131300000008bdd024103', '02 10 35 33 01 31 30 00 00 00 8b dd 5a 02 9c 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8717, '2021-10-05 11:16:03', '2021-10-05 11:16:25', NULL, '35', '31', 'adf5', '020f3533013132000000adf5027d03', '02 10 35 33 01 31 32 00 00 00 ad f5 5a 02 d8 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8718, '2021-10-05 11:18:38', '2021-10-05 11:18:38', NULL, '37', '31', 'e351', '020e37333031020000e351020f03', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 e3 51 31 03 f3 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8719, '2021-10-05 11:18:44', '2021-10-05 11:18:44', NULL, '35', '31', 'e00b', '020f3533013130000000e00b01c403', '02 10 35 33 01 31 30 00 00 00 e0 0b 5a 02 1f 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8720, '2021-10-05 11:18:46', '2021-10-05 11:18:48', NULL, '35', '31', 'ae7a', '020f3533013132000000ae7a020303', '02 10 35 33 01 31 32 00 00 00 ae 7a 5a 02 5e 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8721, '2021-10-05 11:40:49', '2021-10-05 11:40:49', NULL, '37', '31', 'fb29', '020e37333031020000fb2901ff03', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 80 00 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 fb 29 31 03 e3 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8722, '2021-10-05 11:40:52', '2021-10-05 11:40:52', NULL, '35', '31', 'a3a9', '020f3533013130000000a3a9022503', '02 10 35 33 01 31 30 00 00 00 a3 a9 5a 02 80 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8723, '2021-10-05 11:41:01', '2021-10-05 11:41:07', NULL, '35', '31', '1aa6', '020f35330131320000001aa6019b03', '02 10 35 33 01 31 32 00 00 00 1a a6 5a 01 f6 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8724, '2021-10-05 11:42:09', '2021-10-05 11:42:10', NULL, '37', '31', '443a', '020e37333131030000443a015b03', '02 3f 37 33 31 31 03 00 00 00 00 00 00 00 00 00 00 00 08 00 00 00 00 00 00 00 00 00 17 00 00 00 15 00 00 00 00 00 00 80 1d 00 00 00 bc 00 00 00 00 00 00 80 00 80 03 00 00 44 3a 5a 04 76 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8725, '2021-10-05 11:42:10', '2021-10-05 11:42:12', NULL, '37', '31', '285c', '020e37333031020000285c015f03', '02 3f 37 33 30 31 03 00 00 00 00 00 00 00 00 00 00 00 08 00 00 00 00 00 00 00 00 00 17 00 00 00 15 00 00 00 00 00 00 80 1d 00 00 00 bc 00 00 00 00 00 00 80 00 80 02 00 00 28 5c 5a 04 7a 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8726, '2021-10-05 11:49:29', '2021-10-05 11:49:29', NULL, '33', '31', '5fc6', '020e333301310000005fc601cb03', '02 13 33 33 01 31 01 00 00 00 00 00 00 5f c6 5a 02 2b 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8727, '2021-10-05 11:49:29', '2021-10-05 11:49:29', NULL, '35', '31', '051d', '020f3533013130000000051d00fb03', '02 10 35 33 01 31 30 00 00 00 05 1d 5a 01 56 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8728, '2021-10-05 11:49:30', '2021-10-05 11:49:30', NULL, '35', '31', 'e768', '020f3533013130000000e768022803', '02 10 35 33 01 31 30 00 00 00 e7 68 5a 02 83 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8729, '2021-10-05 11:49:31', '2021-10-05 11:49:31', NULL, '35', '31', 'cbdf', '020f3533013132000000cbdf028503', '02 10 35 33 01 31 32 00 00 00 cb df 5a 02 e0 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8730, '2021-10-05 11:49:32', '2021-10-05 11:49:32', NULL, '35', '31', 'f6ea', '020f3533013131000000f6ea02ba03', '02 10 35 33 01 31 31 00 00 00 f6 ea 5a 03 15 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8731, '2021-10-05 11:49:42', '2021-10-05 11:49:43', NULL, '34', '31', '599c', '021234330131e8030000000000599c028b03', '02 13 34 33 01 31 e8 03 00 00 00 00 00 59 9c 5a 02 e6 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8732, '2021-10-05 11:49:44', '2021-10-05 11:49:44', NULL, '35', '31', 'dd0e', '020f3533013130000000dd0e01c403', '02 10 35 33 01 31 30 00 00 00 dd 0e 5a 02 1f 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8733, '2021-10-05 11:49:46', '2021-10-05 11:49:46', NULL, '35', '31', 'f933', '020f3533013131000000f933020603', '02 10 35 33 01 31 31 00 00 00 f9 33 5a 02 61 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8734, '2021-10-05 11:50:03', '2021-10-05 11:50:03', NULL, '37', '31', '85a3', '020e3733303100000085a3020103', '02 3f 37 33 30 31 00 00 00 00 00 00 00 00 00 00 00 00 08 00 00 00 00 00 00 00 00 00 17 00 00 00 15 00 00 00 00 00 00 80 1d 00 00 00 bc 00 00 00 00 00 00 80 00 80 00 00 00 85 a3 31 04 f0 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8735, '2021-10-05 11:50:04', '2021-10-05 11:50:04', NULL, '35', '31', 'c057', '020f3533013130000000c05701f003', '02 10 35 33 01 31 30 00 00 00 c0 57 5a 02 4b 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8736, '2021-10-05 11:50:06', '2021-10-05 11:50:06', NULL, '35', '31', 'c448', '020f3533013131000000c44801e603', '02 10 35 33 01 31 31 00 00 00 c4 48 5a 02 41 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8737, '2021-10-05 11:53:21', '2021-10-05 11:53:21', NULL, '37', '31', '2570', '020e373330310000002570016e03', '02 3f 37 33 30 31 00 00 00 00 00 00 00 00 00 00 00 00 08 00 00 00 00 00 00 00 00 00 17 00 00 00 15 00 00 00 00 00 00 80 1d 00 00 00 bc 00 00 00 00 00 00 80 00 80 00 00 00 25 70 31 04 5d 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8738, '2021-10-05 11:53:22', '2021-10-05 11:53:23', NULL, '35', '31', 'b858', '020f3533013130000000b85801e903', '02 10 35 33 01 31 30 00 00 00 b8 58 5a 02 44 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8739, '2021-10-05 11:53:25', '2021-10-05 11:53:25', NULL, '35', '31', '85d6', '020f353301313100000085d6023503', '02 10 35 33 01 31 31 00 00 00 85 d6 5a 02 90 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8740, '2021-10-05 11:53:35', '2021-10-05 11:53:37', NULL, '37', '31', '4103', '020e373331310100004103011f03', '02 3f 37 33 31 31 01 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 00 00 00 00 00 00 00 80 1d 00 00 00 00 00 00 00 00 00 00 80 00 80 01 00 00 41 03 5a 03 ce 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8741, '2021-10-05 11:53:37', '2021-10-05 11:53:38', NULL, '35', '31', 'a135', '020f3533013130000000a13501af03', '02 10 35 33 01 31 30 00 00 00 a1 35 5a 02 0a 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8742, '2021-10-05 11:53:39', '2021-10-05 11:53:39', NULL, '35', '31', '351a', '020f3533013130000000351a012803', '02 10 35 33 01 31 30 00 00 00 35 1a 5a 01 83 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8743, '2021-10-05 11:53:40', '2021-10-05 11:53:40', NULL, '35', '31', '5652', '020f35330131320000005652018303', '02 10 35 33 01 31 32 00 00 00 56 52 5a 01 de 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8744, '2021-10-05 11:54:09', '2021-10-05 11:54:09', NULL, '33', '31', '70f1', '020e3333013100000070f1020703', '02 13 33 33 01 31 00 00 00 00 00 00 00 70 f1 5a 02 66 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8745, '2021-10-05 11:54:09', '2021-10-05 11:54:10', NULL, '35', '31', '9942', '020f3533013130000000994201b403', '02 10 35 33 01 31 30 00 00 00 99 42 5a 02 0f 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8746, '2021-10-05 11:54:10', '2021-10-05 11:54:10', NULL, '35', '31', 'fabd', '020f3533013130000000fabd029003', '02 10 35 33 01 31 30 00 00 00 fa bd 5a 02 eb 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8747, '2021-10-05 11:54:11', '2021-10-05 11:54:12', NULL, '35', '31', '1e11', '020f35330131320000001e11010a03', '02 10 35 33 01 31 32 00 00 00 1e 11 5a 01 65 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8748, '2021-10-05 11:54:12', '2021-10-05 11:54:12', NULL, '35', '31', 'a1fd', '020f3533013131000000a1fd027803', '02 10 35 33 01 31 31 00 00 00 a1 fd 5a 02 d3 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8749, '2021-10-05 11:54:26', '2021-10-05 11:54:26', NULL, '34', '31', '7a09', '021234330131e80300000000007a09021903', '02 13 34 33 01 31 e8 03 00 00 00 00 00 7a 09 5a 02 74 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8750, '2021-10-05 11:54:27', '2021-10-05 11:54:27', NULL, '35', '31', 'f283', '020f3533013130000000f283024e03', '02 10 35 33 01 31 30 00 00 00 f2 83 5a 02 a9 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8751, '2021-10-05 11:54:29', '2021-10-05 11:54:29', NULL, '35', '31', '654d', '020f3533013131000000654d018c03', '02 10 35 33 01 31 31 00 00 00 65 4d 5a 01 e7 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8752, '2021-10-05 11:54:49', '2021-10-05 11:54:49', NULL, '32', '31', '029e', '020e32330131010100029e014703', '02 13 32 33 01 31 82 01 00 00 01 01 00 02 9e 5a 02 29 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8753, '2021-10-05 11:54:49', '2021-10-05 11:54:49', NULL, '36', '31', '9bf2', '021b36330131310000c14300000000640000000000009bf203dc03', '02 1c 36 33 01 31 31 00 00 c1 43 00 00 00 00 64 00 00 00 00 00 00 9b f2 5a 04 37 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8754, '2021-10-05 11:54:49', '2021-10-05 11:54:49', NULL, '35', '31', 'ef08', '020f3533013130000000ef0801d003', '02 10 35 33 01 31 30 00 00 00 ef 08 5a 02 2b 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8755, '2021-10-05 11:54:50', '2021-10-05 11:54:50', NULL, '35', '31', 'b154', '020f3533013130000000b15401de03', '02 10 35 33 01 31 30 00 00 00 b1 54 5a 02 39 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8756, '2021-10-05 11:54:51', '2021-10-05 11:54:51', NULL, '35', '31', 'eedf', '020f3533013132000000eedf02a803', '02 10 35 33 01 31 32 00 00 00 ee df 5a 03 03 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8757, '2021-10-05 11:54:52', '2021-10-05 11:54:52', NULL, '35', '31', 'fc9f', '020f3533013131000000fc9f027503', '02 10 35 33 01 31 31 00 00 00 fc 9f 5a 02 d0 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8758, '2021-10-05 11:55:04', '2021-10-05 11:55:06', NULL, '37', '31', 'd239', '020e37333031000000d23901e403', '02 3f 37 33 30 31 00 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 00 00 00 00 00 00 00 80 1d 00 00 00 00 00 00 00 00 00 00 80 00 80 00 00 00 d2 39 5a 04 92 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8759, '2021-10-05 11:55:06', '2021-10-05 11:55:06', NULL, '35', '31', 'f362', '020f3533013130000000f362022e03', '02 10 35 33 01 31 30 00 00 00 f3 62 5a 02 89 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8760, '2021-10-05 11:55:08', '2021-10-05 11:55:08', NULL, '35', '31', 'd955', '020f3533013131000000d955020803', '02 10 35 33 01 31 31 00 00 00 d9 55 5a 02 63 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8761, '2021-10-05 11:55:17', '2021-10-05 11:55:18', NULL, '37', '31', '2bbf', '020e373331310100002bbf01c503', '02 3f 37 33 31 31 02 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 62 00 00 00 09 00 00 80 1d 00 00 00 00 00 00 00 00 00 00 80 00 80 01 00 00 2b bf 5a 04 e0 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8762, '2021-10-05 11:55:19', '2021-10-05 11:55:19', NULL, '35', '31', '7caf', '020f35330131300000007caf020403', '02 10 35 33 01 31 30 00 00 00 7c af 5a 02 5f 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8763, '2021-10-05 11:55:20', '2021-10-05 11:55:20', NULL, '35', '31', '7074', '020f3533013130000000707401bd03', '02 10 35 33 01 31 30 00 00 00 70 74 5a 02 18 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8764, '2021-10-05 11:55:21', '2021-10-05 11:55:21', NULL, '35', '31', '3bb9', '020f35330131320000003bb901cf03', '02 10 35 33 01 31 32 00 00 00 3b b9 5a 02 2a 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8765, '2021-10-05 11:56:40', '2021-10-05 11:56:41', NULL, '37', '31', '6760', '020e37333031020000676001a203', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 62 00 00 00 09 00 00 80 1d 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 67 60 5a 04 bd 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8766, '2021-10-05 11:56:41', '2021-10-05 11:56:41', NULL, '35', '31', '8fc9', '020f35330131300000008fc9023103', '02 10 35 33 01 31 30 00 00 00 8f c9 5a 02 8c 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8767, '2021-10-05 11:56:43', '2021-10-05 11:56:43', NULL, '35', '31', '3f6e', '020f35330131320000003f6e018803', '02 10 35 33 01 31 32 00 00 00 3f 6e 5a 01 e3 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8768, '2021-10-05 11:57:15', '2021-10-05 11:57:17', NULL, '37', '31', 'd2af', '020e37333131030000d2af025e03', '02 3f 37 33 31 31 01 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 62 00 09 00 01 00 00 80 1d 00 00 00 00 00 00 00 00 00 00 80 00 80 03 00 00 d2 af 5a 05 79 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8769, '2021-10-05 11:57:35', '2021-10-05 11:57:35', NULL, '35', '31', '641f', '020f3533013130000000641f015c03', '02 10 35 33 01 31 30 00 00 00 64 1f 5a 01 b7 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8770, '2021-10-06 09:16:33', '2021-10-06 09:16:35', NULL, '37', '31', '76e9', '020e3733303100000076e9023803', '02 3f 37 33 30 31 01 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 62 00 09 00 01 00 00 80 1d 00 00 00 00 00 00 00 00 00 00 80 00 80 00 00 00 76 e9 5a 05 53 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8771, '2021-10-06 09:16:35', '2021-10-06 09:16:35', NULL, '35', '31', '1eef', '020f35330131300000001eef01e603', '02 10 35 33 01 31 30 00 00 00 1e ef 5a 02 41 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8772, '2021-10-06 09:16:37', '2021-10-06 09:16:37', NULL, '35', '31', '8ab6', '020f35330131310000008ab6021a03', '02 10 35 33 01 31 31 00 00 00 8a b6 5a 02 75 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8773, '2021-10-06 09:16:49', '2021-10-06 09:16:50', NULL, '37', '31', '5203', '020e373331310100005203013003', '02 3f 37 33 31 31 02 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 2e 00 0c 00 02 00 00 80 1c 00 00 00 00 00 00 00 00 00 00 80 00 80 01 00 00 52 03 5a 04 1b 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8774, '2021-10-06 09:16:51', '2021-10-06 09:16:51', NULL, '35', '31', '8abc', '020f35330131300000008abc021f03', '02 10 35 33 01 31 30 00 00 00 8a bc 5a 02 7a 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8775, '2021-10-06 09:16:52', '2021-10-06 09:16:53', NULL, '35', '31', 'd400', '020f3533013130000000d40001ad03', '02 10 35 33 01 31 30 00 00 00 d4 00 5a 02 08 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8776, '2021-10-06 09:16:53', '2021-10-06 09:16:53', NULL, '35', '31', '8ec7', '020f35330131320000008ec7023003', '02 10 35 33 01 31 32 00 00 00 8e c7 5a 02 8b 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8777, '2021-10-06 09:24:27', '2021-10-06 09:24:29', NULL, '37', '31', 'bfba', '020e37333031020000bfba025403', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 2e 00 0c 00 02 00 00 80 1c 00 00 00 00 00 00 00 00 00 00 80 00 80 02 00 00 bf ba 5a 05 3f 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8778, '2021-10-06 09:24:29', '2021-10-06 09:24:29', NULL, '35', '31', '50d9', '020f353301313000000050d9020203', '02 10 35 33 01 31 30 00 00 00 50 d9 5a 02 5d 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8779, '2021-10-06 09:24:31', '2021-10-06 09:24:31', NULL, '35', '31', '01c0', '020f353301313200000001c0019c03', '02 10 35 33 01 31 32 00 00 00 01 c0 5a 01 f7 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8780, '2021-10-06 09:25:23', '2021-10-06 09:25:25', NULL, '37', '31', 'a381', '020e37333131030000a381020103', '02 3f 37 33 31 31 02 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 2e 00 14 00 02 00 00 80 1b 00 00 00 f9 00 00 00 00 00 00 80 00 80 03 00 00 a3 81 5a 05 ec 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8781, '2021-10-06 09:25:25', '2021-10-06 09:25:26', NULL, '37', '31', 'db59', '020e37333031020000db59020f03', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 2e 00 14 00 02 00 00 80 1b 00 00 00 f9 00 00 00 00 00 00 80 00 80 02 00 00 db 59 5a 05 fa 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8782, '2021-10-06 09:25:39', '2021-10-06 09:25:41', NULL, '37', '31', '7e79', '020e373331310300007e7901d403', '02 3f 37 33 31 31 02 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 2e 00 00 00 00 00 00 80 1d 00 00 00 f6 00 00 00 00 00 00 80 00 80 03 00 00 7e 79 5a 05 a8 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8783, '2021-10-06 09:25:41', '2021-10-06 09:25:42', NULL, '37', '31', '75c8', '020e3733303102000075c8021803', '02 3f 37 33 30 31 02 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 2e 00 00 00 00 00 00 80 1d 00 00 00 f6 00 00 00 00 00 00 80 00 80 02 00 00 75 c8 5a 05 ec 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8784, '2021-10-06 09:26:03', '2021-10-06 09:26:05', NULL, '37', '31', '3ff0', '020e373331310300003ff0020c03', '02 3f 37 33 31 31 01 00 00 00 00 00 00 00 00 00 00 00 6f 00 00 00 00 00 00 00 00 00 17 00 00 00 47 01 00 00 00 00 00 80 1d 00 00 00 01 00 00 00 00 00 00 80 00 80 03 00 00 3f f0 5a 05 04 03 ');
INSERT INTO `smart_storage_com_log` VALUES (8785, '2021-10-06 09:26:23', '2021-10-06 09:26:23', NULL, '35', '31', 'f51c', '020f3533013130000000f51c01ea03', '02 10 35 33 01 31 30 00 00 00 f5 1c 5a 02 45 03 ');
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_current_order
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_current_order`;
CREATE TABLE `smart_storage_current_order` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `user_id` int(10) DEFAULT NULL,
  `product_id` varchar(255) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `cabinet_list` varchar(255) DEFAULT NULL,
  `order_number` int(10) DEFAULT NULL,
  `pick_number` int(10) DEFAULT NULL,
  `order_status` int(10) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_smart_storage_current_order_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_current_order
-- ----------------------------
BEGIN;
INSERT INTO `smart_storage_current_order` VALUES (1, NULL, NULL, NULL, NULL, 1, NULL, NULL, 'com-1,Com-2-3', NULL, NULL, NULL);
INSERT INTO `smart_storage_current_order` VALUES (2, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `smart_storage_current_order` VALUES (3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `smart_storage_current_order` VALUES (4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `smart_storage_current_order` VALUES (5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `smart_storage_current_order` VALUES (6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `smart_storage_current_order` VALUES (7, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `smart_storage_current_order` VALUES (8, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `smart_storage_current_order` VALUES (9, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `smart_storage_current_order` VALUES (10, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `smart_storage_current_order` VALUES (11, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_door
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_door`;
CREATE TABLE `smart_storage_door` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `door_id` int(10) unsigned NOT NULL,
  `door_name` varchar(2000) DEFAULT NULL,
  `door_status` tinyint(4) DEFAULT NULL COMMENT '0:closed\r\n1:open',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `door_id` (`door_id`) USING BTREE,
  KEY `idx_smart_storage_door_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_door
-- ----------------------------
BEGIN;
INSERT INTO `smart_storage_door` VALUES (1, '2020-08-10 17:29:21', '2020-08-10 17:29:21', NULL, 0, '一号门', 0);
INSERT INTO `smart_storage_door` VALUES (2, '2020-08-10 17:33:15', '2020-08-14 15:34:51', '2021-01-02 21:02:42', 1, '二号门', 0);
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_monitor
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_monitor`;
CREATE TABLE `smart_storage_monitor` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `cabinet_id` int(11) DEFAULT NULL,
  `monitor_img` varchar(2000) DEFAULT NULL,
  `item_number` int(11) DEFAULT NULL,
  `product_weight` int(11) DEFAULT NULL,
  `order_status` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `order_id` (`order_id`,`cabinet_id`,`order_status`) USING BTREE,
  KEY `idx_smart_storage_monitor_deleted_at` (`deleted_at`) USING BTREE,
  KEY `cabinet_id` (`cabinet_id`) USING BTREE,
  KEY `order_status` (`order_status`) USING BTREE,
  CONSTRAINT `smart_storage_monitor_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `smart_storage_order` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `smart_storage_monitor_ibfk_2` FOREIGN KEY (`cabinet_id`) REFERENCES `smart_storage_cabinet` (`cabinet_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `smart_storage_monitor_ibfk_3` FOREIGN KEY (`order_status`) REFERENCES `smart_storage_status` (`order_status`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_monitor
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_order
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_order`;
CREATE TABLE `smart_storage_order` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `order_id` varchar(255) NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `product_id` varchar(255) DEFAULT NULL,
  `order_number` int(11) DEFAULT NULL,
  `order_status` int(10) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `product_id` (`product_id`,`order_id`,`user_id`) USING BTREE,
  KEY `idx_smart_storage_order_deleted_at` (`deleted_at`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `order_id` (`order_id`) USING BTREE,
  KEY `order_status` (`order_status`) USING BTREE,
  CONSTRAINT `smart_storage_order_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `smart_storage_product` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `smart_storage_order_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `sys_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `smart_storage_order_ibfk_4` FOREIGN KEY (`order_status`) REFERENCES `smart_storage_status` (`order_status`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_order
-- ----------------------------
BEGIN;
INSERT INTO `smart_storage_order` VALUES (113, '2021-10-06 09:17:46', '2021-10-06 09:26:21', NULL, '1633483066613254000', 1, '123', 1, 10);
INSERT INTO `smart_storage_order` VALUES (114, '2021-10-06 16:52:29', '2021-10-06 17:18:09', NULL, '1633510349145299500', 1, '123', 1, 10);
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_pass_weight
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_pass_weight`;
CREATE TABLE `smart_storage_pass_weight` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `cabinet_id` int(10) DEFAULT NULL,
  `product_number` int(10) DEFAULT NULL,
  `product_num_number` int(10) DEFAULT NULL,
  `pass` int(10) DEFAULT NULL COMMENT '0进1出',
  `product_new_number` int(10) DEFAULT NULL,
  `product_weight` int(10) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_smart_storage_pass_weight_deleted_at` (`deleted_at`) USING BTREE,
  KEY `order_foreigh` (`order_id`) USING BTREE,
  KEY `pass` (`pass`) USING BTREE,
  CONSTRAINT `order_foreigh` FOREIGN KEY (`order_id`) REFERENCES `smart_storage_order` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_pass_weight
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_product
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_product`;
CREATE TABLE `smart_storage_product` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `product_id` varchar(255) NOT NULL,
  `product_name` varchar(1000) DEFAULT NULL,
  `product_weight` int(11) DEFAULT NULL COMMENT '重量单位g',
  `product_description` varchar(1000) DEFAULT NULL,
  `product_img_url` varchar(1000) DEFAULT NULL,
  `product_number` int(11) unsigned DEFAULT NULL,
  `package_weight` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uix_smart_storage_product_product_id` (`product_id`) USING BTREE,
  KEY `idx_smart_storage_product_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_product
-- ----------------------------
BEGIN;
INSERT INTO `smart_storage_product` VALUES (47, '2021-10-02 16:19:11', '2021-10-06 17:18:09', NULL, '123', '矿泉水', 386, '123', '', 1, 0);
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_quota
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_quota`;
CREATE TABLE `smart_storage_quota` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `authority_id` varchar(255) DEFAULT NULL,
  `product_id` varchar(255) DEFAULT NULL,
  `quota_month` int(11) DEFAULT NULL,
  `used_month` int(11) DEFAULT NULL,
  `quota_year` int(11) DEFAULT NULL,
  `used_year` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `authority_id` (`authority_id`,`product_id`) USING BTREE,
  KEY `idx_smart_storage_quota_deleted_at` (`deleted_at`) USING BTREE,
  KEY `product_id` (`product_id`) USING BTREE,
  CONSTRAINT `smart_storage_quota_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `smart_storage_product` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `smart_storage_quota_ibfk_3` FOREIGN KEY (`authority_id`) REFERENCES `sys_authorities` (`authority_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_quota
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_status
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_status`;
CREATE TABLE `smart_storage_status` (
  `order_status` int(10) NOT NULL,
  `status_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`order_status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_status
-- ----------------------------
BEGIN;
INSERT INTO `smart_storage_status` VALUES (-1, '待审核');
INSERT INTO `smart_storage_status` VALUES (0, '审核完成');
INSERT INTO `smart_storage_status` VALUES (10, '订单完成');
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_system_status
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_system_status`;
CREATE TABLE `smart_storage_system_status` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `system_status` int(11) DEFAULT NULL COMMENT '1:正常 2:管理员理货 3:取货中 4:异常状态 5:出门理货中',
  `comments` varchar(2000) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_smart_storage_system_status_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_system_status
-- ----------------------------
BEGIN;
INSERT INTO `smart_storage_system_status` VALUES (1, '2020-11-21 16:57:49', '2021-10-08 22:27:26', NULL, 101, '');
COMMIT;

-- ----------------------------
-- Table structure for smart_storage_system_status_list
-- ----------------------------
DROP TABLE IF EXISTS `smart_storage_system_status_list`;
CREATE TABLE `smart_storage_system_status_list` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `system_status` int(11) DEFAULT NULL,
  `status_name` varchar(2000) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_smart_storage_system_status_deleted_at` (`deleted_at`) USING BTREE,
  KEY `idx_smart_storage_system_status_list_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of smart_storage_system_status_list
-- ----------------------------
BEGIN;
INSERT INTO `smart_storage_system_status_list` VALUES (1, '2021-10-02 22:55:48', '2021-10-02 22:56:26', NULL, 101, '正常');
INSERT INTO `smart_storage_system_status_list` VALUES (2, '2021-10-02 22:55:52', '2021-10-02 22:56:26', NULL, 102, '取货后数量错误');
INSERT INTO `smart_storage_system_status_list` VALUES (3, '2021-10-02 22:55:55', '2021-10-02 22:56:26', NULL, 201, '管理员进场');
INSERT INTO `smart_storage_system_status_list` VALUES (4, '2021-10-02 22:55:59', '2021-10-02 22:56:26', NULL, 202, '托盘归0');
INSERT INTO `smart_storage_system_status_list` VALUES (5, '2021-10-02 22:56:02', '2021-10-02 22:56:26', NULL, 203, '1KG重置');
INSERT INTO `smart_storage_system_status_list` VALUES (6, '2021-10-02 22:56:05', '2021-10-02 22:56:26', NULL, 204, '称重程序1(管)');
INSERT INTO `smart_storage_system_status_list` VALUES (7, '2021-10-02 22:56:11', '2021-10-02 22:56:26', NULL, 205, '称重程序2(管)');
INSERT INTO `smart_storage_system_status_list` VALUES (8, '2021-10-02 22:56:14', '2021-10-02 22:56:26', NULL, 301, '刷脸');
INSERT INTO `smart_storage_system_status_list` VALUES (9, '2021-10-02 22:56:18', '2021-10-02 22:56:26', NULL, 302, '刷脸核验成功');
INSERT INTO `smart_storage_system_status_list` VALUES (10, '2021-10-02 22:56:20', '2021-10-02 22:56:26', NULL, 303, '称重程序1发送');
INSERT INTO `smart_storage_system_status_list` VALUES (11, '2021-10-02 22:56:23', '2021-10-02 22:56:26', NULL, 304, '称重程序1接收');
INSERT INTO `smart_storage_system_status_list` VALUES (12, '2021-10-02 22:56:26', '2021-10-02 22:56:26', NULL, 305, '用户取货');
INSERT INTO `smart_storage_system_status_list` VALUES (13, '2021-10-02 22:56:26', '2021-10-02 22:56:26', NULL, 306, '数量出错');
INSERT INTO `smart_storage_system_status_list` VALUES (14, '2021-10-02 22:56:26', '2021-10-02 22:56:26', NULL, 307, '称重程序2发送');
INSERT INTO `smart_storage_system_status_list` VALUES (15, '2021-10-02 22:56:26', '2021-10-02 22:56:26', NULL, 308, '称重程序2接收');
INSERT INTO `smart_storage_system_status_list` VALUES (16, '2021-10-02 22:56:26', '2021-10-02 22:56:26', NULL, 309, '出错称重1发送');
INSERT INTO `smart_storage_system_status_list` VALUES (17, '2021-10-02 22:56:26', '2021-10-02 22:56:26', NULL, 310, '出错称重1接收');
COMMIT;

-- ----------------------------
-- Table structure for sys_apis
-- ----------------------------
DROP TABLE IF EXISTS `sys_apis`;
CREATE TABLE `sys_apis` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `authority_id` int(10) unsigned DEFAULT NULL COMMENT '角色id',
  `path` varchar(255) DEFAULT NULL COMMENT '路由path',
  `description` varchar(255) DEFAULT NULL COMMENT '路由描述',
  `api_group` varchar(255) DEFAULT NULL COMMENT '路由分组',
  `method` varchar(255) DEFAULT 'POST' COMMENT '请求方法',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_apis_deleted_at` (`deleted_at`) USING BTREE,
  KEY `idx_sys_apis_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=220 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_apis
-- ----------------------------
BEGIN;
INSERT INTO `sys_apis` VALUES (1, '2019-09-28 11:23:49', '2019-09-28 17:06:16', NULL, NULL, '/base/login', '用户登录', 'base', 'POST');
INSERT INTO `sys_apis` VALUES (2, '2019-09-28 11:32:46', '2019-09-28 17:06:11', NULL, NULL, '/base/register', '用户注册', 'base', 'POST');
INSERT INTO `sys_apis` VALUES (3, '2019-09-28 11:33:41', '2020-05-10 16:33:48', NULL, NULL, '/api/createApi', '创建api', 'api', 'POST');
INSERT INTO `sys_apis` VALUES (4, '2019-09-28 14:09:04', '2019-09-28 17:05:59', NULL, NULL, '/api/getApiList', '获取api列表', 'api', 'POST');
INSERT INTO `sys_apis` VALUES (5, '2019-09-28 14:15:50', '2019-09-28 17:05:53', NULL, NULL, '/api/getApiById', '获取api详细信息', 'api', 'POST');
INSERT INTO `sys_apis` VALUES (7, '2019-09-28 14:19:26', '2019-09-28 17:05:44', NULL, NULL, '/api/deleteApi', '删除Api', 'api', 'POST');
INSERT INTO `sys_apis` VALUES (8, '2019-09-28 14:19:48', '2019-09-28 17:05:39', NULL, NULL, '/api/updateApi', '更新Api', 'api', 'POST');
INSERT INTO `sys_apis` VALUES (10, '2019-09-30 15:05:38', '2019-09-30 15:05:38', NULL, NULL, '/api/getAllApis', '获取所有api', 'api', 'POST');
INSERT INTO `sys_apis` VALUES (11, '2019-09-30 15:23:09', '2019-09-30 15:23:09', NULL, NULL, '/authority/createAuthority', '创建角色', 'authority', 'POST');
INSERT INTO `sys_apis` VALUES (12, '2019-09-30 15:23:33', '2019-09-30 15:23:33', NULL, NULL, '/authority/deleteAuthority', '删除角色', 'authority', 'POST');
INSERT INTO `sys_apis` VALUES (13, '2019-09-30 15:23:57', '2019-09-30 15:23:57', NULL, NULL, '/authority/getAuthorityList', '获取角色列表', 'authority', 'POST');
INSERT INTO `sys_apis` VALUES (14, '2019-09-30 15:24:20', '2019-09-30 15:24:20', NULL, NULL, '/menu/getMenu', '获取菜单树', 'menu', 'POST');
INSERT INTO `sys_apis` VALUES (15, '2019-09-30 15:24:50', '2019-09-30 15:24:50', NULL, NULL, '/menu/getMenuList', '分页获取基础menu列表', 'menu', 'POST');
INSERT INTO `sys_apis` VALUES (16, '2019-09-30 15:25:07', '2019-09-30 15:25:07', NULL, NULL, '/menu/addBaseMenu', '新增菜单', 'menu', 'POST');
INSERT INTO `sys_apis` VALUES (17, '2019-09-30 15:25:25', '2019-09-30 15:25:25', NULL, NULL, '/menu/getBaseMenuTree', '获取用户动态路由', 'menu', 'POST');
INSERT INTO `sys_apis` VALUES (18, '2019-09-30 15:25:53', '2019-09-30 15:25:53', NULL, NULL, '/menu/addMenuAuthority', '增加menu和角色关联关系', 'menu', 'POST');
INSERT INTO `sys_apis` VALUES (19, '2019-09-30 15:26:20', '2019-09-30 15:26:20', NULL, NULL, '/menu/getMenuAuthority', '获取指定角色menu', 'menu', 'POST');
INSERT INTO `sys_apis` VALUES (20, '2019-09-30 15:26:43', '2019-09-30 15:26:43', NULL, NULL, '/menu/deleteBaseMenu', '删除菜单', 'menu', 'POST');
INSERT INTO `sys_apis` VALUES (21, '2019-09-30 15:28:05', '2019-09-30 15:28:05', NULL, NULL, '/menu/updateBaseMenu', '更新菜单', 'menu', 'POST');
INSERT INTO `sys_apis` VALUES (22, '2019-09-30 15:28:21', '2019-09-30 15:28:21', NULL, NULL, '/menu/getBaseMenuById', '根据id获取菜单', 'menu', 'POST');
INSERT INTO `sys_apis` VALUES (23, '2019-09-30 15:29:19', '2019-09-30 15:29:19', NULL, NULL, '/user/changePassword', '修改密码', 'user', 'POST');
INSERT INTO `sys_apis` VALUES (24, '2019-09-30 15:29:33', '2019-09-30 15:29:33', NULL, NULL, '/user/uploadHeaderImg', '上传头像', 'user', 'POST');
INSERT INTO `sys_apis` VALUES (25, '2019-09-30 15:30:00', '2019-09-30 15:30:00', NULL, NULL, '/user/getInfoList', '分页获取用户列表', 'user', 'POST');
INSERT INTO `sys_apis` VALUES (28, '2019-10-09 15:15:17', '2019-10-09 15:17:07', NULL, NULL, '/user/getUserList', '获取用户列表', 'user', 'POST');
INSERT INTO `sys_apis` VALUES (29, '2019-10-09 23:01:40', '2019-10-09 23:01:40', NULL, NULL, '/user/setUserAuthority', '修改用户角色', 'user', 'POST');
INSERT INTO `sys_apis` VALUES (30, '2019-10-26 20:14:38', '2019-10-26 20:14:38', NULL, NULL, '/fileUploadAndDownload/upload', '文件上传示例', 'fileUploadAndDownload', 'POST');
INSERT INTO `sys_apis` VALUES (31, '2019-10-26 20:14:59', '2019-10-26 20:14:59', NULL, NULL, '/fileUploadAndDownload/getFileList', '获取上传文件列表', 'fileUploadAndDownload', 'POST');
INSERT INTO `sys_apis` VALUES (32, '2019-12-12 13:28:47', '2019-12-12 13:28:47', NULL, NULL, '/casbin/updateCasbin', '更改角色api权限', 'casbin', 'POST');
INSERT INTO `sys_apis` VALUES (33, '2019-12-12 13:28:59', '2019-12-12 13:28:59', NULL, NULL, '/casbin/getPolicyPathByAuthorityId', '获取权限列表', 'casbin', 'POST');
INSERT INTO `sys_apis` VALUES (34, '2019-12-12 17:02:15', '2019-12-12 17:02:15', NULL, NULL, '/fileUploadAndDownload/deleteFile', '删除文件', 'fileUploadAndDownload', 'POST');
INSERT INTO `sys_apis` VALUES (35, '2019-12-28 18:18:07', '2019-12-28 18:18:07', NULL, NULL, '/jwt/jsonInBlacklist', 'jwt加入黑名单', 'jwt', 'POST');
INSERT INTO `sys_apis` VALUES (36, '2020-01-06 17:56:36', '2020-01-06 17:56:36', NULL, NULL, '/authority/setDataAuthority', '设置角色资源权限', 'authority', 'POST');
INSERT INTO `sys_apis` VALUES (37, '2020-01-13 14:04:05', '2020-01-13 14:04:05', NULL, NULL, '/system/getSystemConfig', '获取配置文件内容', 'system', 'POST');
INSERT INTO `sys_apis` VALUES (38, '2020-01-13 15:02:06', '2020-01-13 15:02:06', NULL, NULL, '/system/setSystemConfig', '设置配置文件内容', 'system', 'POST');
INSERT INTO `sys_apis` VALUES (39, '2020-02-25 15:32:39', '2020-02-25 15:32:39', NULL, NULL, '/customer/customer', '创建客户', 'customer', 'POST');
INSERT INTO `sys_apis` VALUES (40, '2020-02-25 15:32:51', '2020-02-25 15:34:56', NULL, NULL, '/customer/customer', '更新客户', 'customer', 'PUT');
INSERT INTO `sys_apis` VALUES (41, '2020-02-25 15:33:57', '2020-02-25 15:33:57', NULL, NULL, '/customer/customer', '删除客户', 'customer', 'DELETE');
INSERT INTO `sys_apis` VALUES (42, '2020-02-25 15:36:48', '2020-02-25 15:37:16', NULL, NULL, '/customer/customer', '获取单一客户', 'customer', 'GET');
INSERT INTO `sys_apis` VALUES (43, '2020-02-25 15:37:06', '2020-02-25 15:37:06', NULL, NULL, '/customer/customerList', '获取客户列表', 'customer', 'GET');
INSERT INTO `sys_apis` VALUES (44, '2020-03-12 14:36:54', '2020-03-12 14:56:50', NULL, NULL, '/casbin/casbinTest/:pathParam', 'RESTFUL模式测试', 'casbin', 'GET');
INSERT INTO `sys_apis` VALUES (45, '2020-03-29 23:01:28', '2020-03-29 23:01:28', NULL, NULL, '/autoCode/createTemp', '自动化代码', 'autoCode', 'POST');
INSERT INTO `sys_apis` VALUES (46, '2020-04-15 12:46:58', '2020-04-15 12:46:58', NULL, NULL, '/authority/updateAuthority', '更新角色信息', 'authority', 'PUT');
INSERT INTO `sys_apis` VALUES (47, '2020-04-20 15:14:25', '2020-04-20 15:14:25', NULL, NULL, '/authority/copyAuthority', '拷贝角色', 'authority', 'POST');
INSERT INTO `sys_apis` VALUES (64, '2020-05-10 16:44:25', '2020-05-10 16:44:25', NULL, NULL, '/user/deleteUser', '删除用户', 'user', 'DELETE');
INSERT INTO `sys_apis` VALUES (81, '2020-06-23 18:40:50', '2020-06-23 18:40:50', NULL, NULL, '/sysDictionaryDetail/createSysDictionaryDetail', '新增字典内容', 'sysDictionaryDetail', 'POST');
INSERT INTO `sys_apis` VALUES (82, '2020-06-23 18:40:50', '2020-06-23 18:40:50', NULL, NULL, '/sysDictionaryDetail/deleteSysDictionaryDetail', '删除字典内容', 'sysDictionaryDetail', 'DELETE');
INSERT INTO `sys_apis` VALUES (83, '2020-06-23 18:40:50', '2020-06-23 18:40:50', NULL, NULL, '/sysDictionaryDetail/updateSysDictionaryDetail', '更新字典内容', 'sysDictionaryDetail', 'PUT');
INSERT INTO `sys_apis` VALUES (84, '2020-06-23 18:40:50', '2020-06-23 18:40:50', NULL, NULL, '/sysDictionaryDetail/findSysDictionaryDetail', '根据ID获取字典内容', 'sysDictionaryDetail', 'GET');
INSERT INTO `sys_apis` VALUES (85, '2020-06-23 18:40:50', '2020-06-23 18:40:50', NULL, NULL, '/sysDictionaryDetail/getSysDictionaryDetailList', '获取字典内容列表', 'sysDictionaryDetail', 'GET');
INSERT INTO `sys_apis` VALUES (86, '2020-06-23 18:48:13', '2020-06-23 18:48:13', NULL, NULL, '/sysDictionary/createSysDictionary', '新增字典', 'sysDictionary', 'POST');
INSERT INTO `sys_apis` VALUES (87, '2020-06-23 18:48:13', '2020-06-23 18:48:13', NULL, NULL, '/sysDictionary/deleteSysDictionary', '删除字典', 'sysDictionary', 'DELETE');
INSERT INTO `sys_apis` VALUES (88, '2020-06-23 18:48:13', '2020-06-23 18:48:13', NULL, NULL, '/sysDictionary/updateSysDictionary', '更新字典', 'sysDictionary', 'PUT');
INSERT INTO `sys_apis` VALUES (89, '2020-06-23 18:48:13', '2020-06-23 18:48:13', NULL, NULL, '/sysDictionary/findSysDictionary', '根据ID获取字典', 'sysDictionary', 'GET');
INSERT INTO `sys_apis` VALUES (90, '2020-06-23 18:48:13', '2020-06-23 18:48:13', NULL, NULL, '/sysDictionary/getSysDictionaryList', '获取字典列表', 'sysDictionary', 'GET');
INSERT INTO `sys_apis` VALUES (91, '2020-06-29 13:21:35', '2020-06-29 13:21:35', NULL, NULL, '/sysOperationRecord/createSysOperationRecord', '新增操作记录', 'sysOperationRecord', 'POST');
INSERT INTO `sys_apis` VALUES (92, '2020-06-29 13:21:35', '2020-06-29 13:21:35', NULL, NULL, '/sysOperationRecord/deleteSysOperationRecord', '删除操作记录', 'sysOperationRecord', 'DELETE');
INSERT INTO `sys_apis` VALUES (93, '2020-06-29 13:21:35', '2020-06-29 13:21:35', NULL, NULL, '/sysOperationRecord/updateSysOperationRecord', '更新操作记录', 'sysOperationRecord', 'PUT');
INSERT INTO `sys_apis` VALUES (94, '2020-06-29 13:21:35', '2020-06-29 13:21:35', NULL, NULL, '/sysOperationRecord/findSysOperationRecord', '根据ID获取操作记录', 'sysOperationRecord', 'GET');
INSERT INTO `sys_apis` VALUES (95, '2020-06-29 13:21:35', '2020-06-29 13:21:35', NULL, NULL, '/sysOperationRecord/getSysOperationRecordList', '获取操作记录列表', 'sysOperationRecord', 'GET');
INSERT INTO `sys_apis` VALUES (96, '2020-07-05 14:34:20', '2020-07-05 14:34:20', NULL, NULL, '/autoCode/getTables', '获取数据库表', 'autoCode', 'GET');
INSERT INTO `sys_apis` VALUES (97, '2020-07-05 15:02:07', '2020-07-05 15:02:07', NULL, NULL, '/autoCode/getDB', '获取所有数据库', 'autoCode', 'GET');
INSERT INTO `sys_apis` VALUES (98, '2020-07-05 16:32:08', '2020-07-05 16:32:08', NULL, NULL, '/autoCode/getColume', '获取所选table的所有字段', 'autoCode', 'GET');
INSERT INTO `sys_apis` VALUES (99, '2020-07-07 15:59:53', '2020-07-07 15:59:53', NULL, NULL, '/sysOperationRecord/deleteSysOperationRecordByIds', '批量删除操作历史', 'sysOperationRecord', 'DELETE');
INSERT INTO `sys_apis` VALUES (106, '2020-07-15 10:38:09', '2020-07-15 10:44:02', '2020-07-15 11:04:22', NULL, '/t/getTesttestList', '获取测试列表', '测试', 'GET');
INSERT INTO `sys_apis` VALUES (107, '2020-07-15 10:45:21', '2020-07-15 10:46:26', '2020-07-15 11:04:20', NULL, '/t/createTesttest', '创建列表', '测试', 'POST');
INSERT INTO `sys_apis` VALUES (108, '2020-07-15 11:04:50', '2020-07-15 11:04:50', '2020-07-16 17:13:38', NULL, '/t/createTesttest', '创建列表', '测试', 'POST');
INSERT INTO `sys_apis` VALUES (109, '2020-07-15 11:49:56', '2020-07-15 11:49:56', '2020-07-15 12:23:08', NULL, '/smartStorageCabinet/createSmartStorageCabinet', '新增货柜产品库', 'smartStorageCabinet', 'POST');
INSERT INTO `sys_apis` VALUES (110, '2020-07-15 11:49:56', '2020-07-15 11:49:56', '2020-07-15 12:23:10', NULL, '/smartStorageCabinet/deleteSmartStorageCabinet', '删除货柜产品库', 'smartStorageCabinet', 'DELETE');
INSERT INTO `sys_apis` VALUES (111, '2020-07-15 11:49:56', '2020-07-15 11:49:56', '2020-07-15 12:23:12', NULL, '/smartStorageCabinet/deleteSmartStorageCabinetByIds', '批量删除货柜产品库', 'smartStorageCabinet', 'DELETE');
INSERT INTO `sys_apis` VALUES (112, '2020-07-15 11:49:56', '2020-07-15 11:49:56', '2020-07-15 12:23:14', NULL, '/smartStorageCabinet/updateSmartStorageCabinet', '更新货柜产品库', 'smartStorageCabinet', 'PUT');
INSERT INTO `sys_apis` VALUES (113, '2020-07-15 11:49:56', '2020-07-15 11:49:56', '2020-07-15 12:23:16', NULL, '/smartStorageCabinet/findSmartStorageCabinet', '根据ID获取货柜产品库', 'smartStorageCabinet', 'GET');
INSERT INTO `sys_apis` VALUES (114, '2020-07-15 11:49:56', '2020-07-15 11:49:56', '2020-07-15 12:23:18', NULL, '/smartStorageCabinet/getSmartStorageCabinetList', '获取货柜产品库列表', 'smartStorageCabinet', 'GET');
INSERT INTO `sys_apis` VALUES (115, '2020-07-15 12:25:54', '2020-07-15 12:25:54', NULL, NULL, '/sscp/createCabinetProduct', '新增货柜产品', 'sscp', 'POST');
INSERT INTO `sys_apis` VALUES (116, '2020-07-15 12:25:54', '2020-07-15 12:25:54', NULL, NULL, '/sscp/deleteCabinetProduct', '删除货柜产品', 'sscp', 'DELETE');
INSERT INTO `sys_apis` VALUES (117, '2020-07-15 12:25:54', '2020-07-15 12:25:54', NULL, NULL, '/sscp/deleteCabinetProductByIds', '批量删除货柜产品', 'sscp', 'DELETE');
INSERT INTO `sys_apis` VALUES (118, '2020-07-15 12:25:54', '2020-07-15 12:25:54', NULL, NULL, '/sscp/updateCabinetProduct', '更新货柜产品', 'sscp', 'PUT');
INSERT INTO `sys_apis` VALUES (119, '2020-07-15 12:25:54', '2020-07-15 12:25:54', NULL, NULL, '/sscp/findCabinetProduct', '根据ID获取货柜产品', 'sscp', 'GET');
INSERT INTO `sys_apis` VALUES (120, '2020-07-15 12:25:54', '2020-07-15 12:25:54', NULL, NULL, '/sscp/getCabinetProductList', '获取货柜产品列表', 'sscp', 'GET');
INSERT INTO `sys_apis` VALUES (121, '2020-07-16 17:15:24', '2020-07-16 17:15:24', NULL, NULL, '/smartStorageCabinet/createSmartStorageCabinet', '新增智能仓储-货柜', 'smartStorageCabinet', 'POST');
INSERT INTO `sys_apis` VALUES (122, '2020-07-16 17:15:24', '2020-07-16 17:15:24', NULL, NULL, '/smartStorageCabinet/deleteSmartStorageCabinet', '删除智能仓储-货柜', 'smartStorageCabinet', 'DELETE');
INSERT INTO `sys_apis` VALUES (123, '2020-07-16 17:15:24', '2020-07-16 17:15:24', NULL, NULL, '/smartStorageCabinet/deleteSmartStorageCabinetByIds', '批量删除智能仓储-货柜', 'smartStorageCabinet', 'DELETE');
INSERT INTO `sys_apis` VALUES (124, '2020-07-16 17:15:24', '2020-07-16 17:15:24', NULL, NULL, '/smartStorageCabinet/updateSmartStorageCabinet', '更新智能仓储-货柜', 'smartStorageCabinet', 'PUT');
INSERT INTO `sys_apis` VALUES (125, '2020-07-16 17:15:24', '2020-07-16 17:15:24', NULL, NULL, '/smartStorageCabinet/findSmartStorageCabinet', '根据ID获取智能仓储-货柜', 'smartStorageCabinet', 'GET');
INSERT INTO `sys_apis` VALUES (126, '2020-07-16 17:15:24', '2020-07-16 17:15:24', NULL, NULL, '/smartStorageCabinet/getSmartStorageCabinetList', '获取智能仓储-货柜列表', 'smartStorageCabinet', 'GET');
INSERT INTO `sys_apis` VALUES (127, '2020-07-16 17:20:06', '2020-07-16 17:20:06', NULL, NULL, '/smartStorageDoor/createSmartStorageDoor', '新增smartStorageDoor表', 'smartStorageDoor', 'POST');
INSERT INTO `sys_apis` VALUES (128, '2020-07-16 17:20:06', '2020-07-16 17:20:06', NULL, NULL, '/smartStorageDoor/deleteSmartStorageDoor', '删除smartStorageDoor表', 'smartStorageDoor', 'DELETE');
INSERT INTO `sys_apis` VALUES (129, '2020-07-16 17:20:06', '2020-07-16 17:20:06', NULL, NULL, '/smartStorageDoor/deleteSmartStorageDoorByIds', '批量删除smartStorageDoor表', 'smartStorageDoor', 'DELETE');
INSERT INTO `sys_apis` VALUES (130, '2020-07-16 17:20:06', '2020-07-16 17:20:06', NULL, NULL, '/smartStorageDoor/updateSmartStorageDoor', '更新smartStorageDoor表', 'smartStorageDoor', 'PUT');
INSERT INTO `sys_apis` VALUES (131, '2020-07-16 17:20:06', '2020-07-16 17:20:06', NULL, NULL, '/smartStorageDoor/findSmartStorageDoor', '根据ID获取smartStorageDoor表', 'smartStorageDoor', 'GET');
INSERT INTO `sys_apis` VALUES (132, '2020-07-16 17:20:06', '2020-07-16 17:20:06', NULL, NULL, '/smartStorageDoor/getSmartStorageDoorList', '获取smartStorageDoor表列表', 'smartStorageDoor', 'GET');
INSERT INTO `sys_apis` VALUES (133, '2020-07-16 17:21:03', '2020-07-16 17:21:03', NULL, NULL, '/smartStorageMonitor/createSmartStorageMonitor', '新增smartStorageMonitor表', 'smartStorageMonitor', 'POST');
INSERT INTO `sys_apis` VALUES (134, '2020-07-16 17:21:03', '2020-07-16 17:21:03', NULL, NULL, '/smartStorageMonitor/deleteSmartStorageMonitor', '删除smartStorageMonitor表', 'smartStorageMonitor', 'DELETE');
INSERT INTO `sys_apis` VALUES (135, '2020-07-16 17:21:03', '2020-07-16 17:21:03', NULL, NULL, '/smartStorageMonitor/deleteSmartStorageMonitorByIds', '批量删除smartStorageMonitor表', 'smartStorageMonitor', 'DELETE');
INSERT INTO `sys_apis` VALUES (136, '2020-07-16 17:21:03', '2020-07-16 17:21:03', NULL, NULL, '/smartStorageMonitor/updateSmartStorageMonitor', '更新smartStorageMonitor表', 'smartStorageMonitor', 'PUT');
INSERT INTO `sys_apis` VALUES (137, '2020-07-16 17:21:03', '2020-07-16 17:21:03', NULL, NULL, '/smartStorageMonitor/findSmartStorageMonitor', '根据ID获取smartStorageMonitor表', 'smartStorageMonitor', 'GET');
INSERT INTO `sys_apis` VALUES (138, '2020-07-16 17:21:03', '2020-07-16 17:21:03', NULL, NULL, '/smartStorageMonitor/getSmartStorageMonitorList', '获取smartStorageMonitor表列表', 'smartStorageMonitor', 'GET');
INSERT INTO `sys_apis` VALUES (139, '2020-07-16 17:21:29', '2020-07-16 17:21:29', NULL, NULL, '/smartStorageOrder/createSmartStorageOrder', '新增smartStorageOrder表', 'smartStorageOrder', 'POST');
INSERT INTO `sys_apis` VALUES (140, '2020-07-16 17:21:29', '2020-07-16 17:21:29', NULL, NULL, '/smartStorageOrder/deleteSmartStorageOrder', '删除smartStorageOrder表', 'smartStorageOrder', 'DELETE');
INSERT INTO `sys_apis` VALUES (141, '2020-07-16 17:21:29', '2020-07-16 17:21:29', NULL, NULL, '/smartStorageOrder/deleteSmartStorageOrderByIds', '批量删除smartStorageOrder表', 'smartStorageOrder', 'DELETE');
INSERT INTO `sys_apis` VALUES (142, '2020-07-16 17:21:29', '2020-07-16 17:21:29', NULL, NULL, '/smartStorageOrder/updateSmartStorageOrder', '更新smartStorageOrder表', 'smartStorageOrder', 'PUT');
INSERT INTO `sys_apis` VALUES (143, '2020-07-16 17:21:29', '2020-07-16 17:21:29', NULL, NULL, '/smartStorageOrder/findSmartStorageOrder', '根据ID获取smartStorageOrder表', 'smartStorageOrder', 'GET');
INSERT INTO `sys_apis` VALUES (144, '2020-07-16 17:21:29', '2020-08-05 15:45:22', NULL, NULL, '/smartStorageOrder/GetSmartStorageOrderInfoById', '获取smartStorageOrder表列表', 'smartStorageOrder', 'GET');
INSERT INTO `sys_apis` VALUES (145, '2020-07-16 17:21:53', '2020-07-16 17:21:53', NULL, NULL, '/smartStorageProduct/createSmartStorageProduct', '新增smartStorageProduct表', 'smartStorageProduct', 'POST');
INSERT INTO `sys_apis` VALUES (146, '2020-07-16 17:21:53', '2020-07-16 17:21:53', NULL, NULL, '/smartStorageProduct/deleteSmartStorageProduct', '删除smartStorageProduct表', 'smartStorageProduct', 'DELETE');
INSERT INTO `sys_apis` VALUES (147, '2020-07-16 17:21:53', '2020-07-16 17:21:53', NULL, NULL, '/smartStorageProduct/deleteSmartStorageProductByIds', '批量删除smartStorageProduct表', 'smartStorageProduct', 'DELETE');
INSERT INTO `sys_apis` VALUES (148, '2020-07-16 17:21:53', '2020-07-16 17:21:53', NULL, NULL, '/smartStorageProduct/updateSmartStorageProduct', '更新smartStorageProduct表', 'smartStorageProduct', 'PUT');
INSERT INTO `sys_apis` VALUES (149, '2020-07-16 17:21:53', '2020-07-16 17:21:53', NULL, NULL, '/smartStorageProduct/findSmartStorageProduct', '根据ID获取smartStorageProduct表', 'smartStorageProduct', 'GET');
INSERT INTO `sys_apis` VALUES (150, '2020-07-16 17:21:53', '2020-07-16 17:21:53', NULL, NULL, '/smartStorageProduct/getSmartStorageProductList', '获取smartStorageProduct表列表', 'smartStorageProduct', 'GET');
INSERT INTO `sys_apis` VALUES (151, '2020-08-05 15:30:45', '2020-08-05 15:30:45', NULL, NULL, '/smartStorageOrder/getAllOrderList', '抓取所有订单', 'smartStorageOrder', 'GET');
INSERT INTO `sys_apis` VALUES (152, '2020-08-06 11:24:01', '2020-08-06 11:24:01', NULL, NULL, '/smartStorageOrder/updateSmartStorageOrderStatus', 'smartStorageOrderStatus', 'smartStorageOrder', 'PUT');
INSERT INTO `sys_apis` VALUES (153, '2020-08-16 10:01:19', '2020-08-16 10:01:19', NULL, NULL, '/ssq/createSmartStorageQuota', '新增配额表', 'ssq', 'POST');
INSERT INTO `sys_apis` VALUES (154, '2020-08-16 10:01:19', '2020-08-16 10:01:19', NULL, NULL, '/ssq/deleteSmartStorageQuota', '删除配额表', 'ssq', 'DELETE');
INSERT INTO `sys_apis` VALUES (155, '2020-08-16 10:01:19', '2020-08-16 10:01:19', NULL, NULL, '/ssq/deleteSmartStorageQuotaByIds', '批量删除配额表', 'ssq', 'DELETE');
INSERT INTO `sys_apis` VALUES (156, '2020-08-16 10:01:19', '2020-08-16 10:01:19', NULL, NULL, '/ssq/updateSmartStorageQuota', '更新配额表', 'ssq', 'PUT');
INSERT INTO `sys_apis` VALUES (157, '2020-08-16 10:01:19', '2020-08-16 10:01:19', NULL, NULL, '/ssq/findSmartStorageQuota', '根据ID获取配额表', 'ssq', 'GET');
INSERT INTO `sys_apis` VALUES (158, '2020-08-16 10:01:19', '2020-08-16 10:01:19', NULL, NULL, '/ssq/getSmartStorageQuotaList', '获取配额表列表', 'ssq', 'GET');
INSERT INTO `sys_apis` VALUES (159, '2020-10-09 09:44:39', '2020-10-09 09:44:39', '2021-01-02 21:11:14', NULL, '/smartStorageWeightLog/createSmartStorageWeightLog', '新增smartStorageWeightLog表', 'smartStorageWeightLog', 'POST');
INSERT INTO `sys_apis` VALUES (160, '2020-10-09 09:44:39', '2020-10-09 09:44:39', '2021-01-02 21:11:16', NULL, '/smartStorageWeightLog/deleteSmartStorageWeightLog', '删除smartStorageWeightLog表', 'smartStorageWeightLog', 'DELETE');
INSERT INTO `sys_apis` VALUES (161, '2020-10-09 09:44:39', '2020-10-09 09:44:39', '2021-01-02 21:11:22', NULL, '/smartStorageWeightLog/deleteSmartStorageWeightLogByIds', '批量删除smartStorageWeightLog表', 'smartStorageWeightLog', 'DELETE');
INSERT INTO `sys_apis` VALUES (162, '2020-10-09 09:44:39', '2020-10-09 09:44:39', '2021-01-02 21:11:25', NULL, '/smartStorageWeightLog/updateSmartStorageWeightLog', '更新smartStorageWeightLog表', 'smartStorageWeightLog', 'PUT');
INSERT INTO `sys_apis` VALUES (163, '2020-10-09 09:44:39', '2020-10-09 09:44:39', '2021-01-02 21:11:27', NULL, '/smartStorageWeightLog/findSmartStorageWeightLog', '根据ID获取smartStorageWeightLog表', 'smartStorageWeightLog', 'GET');
INSERT INTO `sys_apis` VALUES (164, '2020-10-09 09:44:39', '2020-10-09 09:44:39', '2021-01-02 21:11:29', NULL, '/smartStorageWeightLog/getSmartStorageWeightLogList', '获取smartStorageWeightLog表列表', 'smartStorageWeightLog', 'GET');
INSERT INTO `sys_apis` VALUES (165, '2020-10-09 15:44:01', '2020-10-09 15:44:01', '2020-10-09 15:45:21', NULL, '/smartStoragePassWeight/createSmartStoragePassWeight', '新增smartStoragePassWeight表', 'smartStoragePassWeight', 'POST');
INSERT INTO `sys_apis` VALUES (166, '2020-10-09 15:44:01', '2020-10-09 15:44:01', '2020-10-09 15:45:24', NULL, '/smartStoragePassWeight/deleteSmartStoragePassWeight', '删除smartStoragePassWeight表', 'smartStoragePassWeight', 'DELETE');
INSERT INTO `sys_apis` VALUES (167, '2020-10-09 15:44:01', '2020-10-09 15:44:01', '2020-10-09 15:45:27', NULL, '/smartStoragePassWeight/deleteSmartStoragePassWeightByIds', '批量删除smartStoragePassWeight表', 'smartStoragePassWeight', 'DELETE');
INSERT INTO `sys_apis` VALUES (168, '2020-10-09 15:44:01', '2020-10-09 15:44:01', '2020-10-09 15:45:29', NULL, '/smartStoragePassWeight/updateSmartStoragePassWeight', '更新smartStoragePassWeight表', 'smartStoragePassWeight', 'PUT');
INSERT INTO `sys_apis` VALUES (169, '2020-10-09 15:44:01', '2020-10-09 15:44:01', '2020-10-09 15:45:35', NULL, '/smartStoragePassWeight/findSmartStoragePassWeight', '根据ID获取smartStoragePassWeight表', 'smartStoragePassWeight', 'GET');
INSERT INTO `sys_apis` VALUES (170, '2020-10-09 15:44:01', '2020-10-09 15:44:01', '2020-10-09 15:45:36', NULL, '/smartStoragePassWeight/getSmartStoragePassWeightList', '获取smartStoragePassWeight表列表', 'smartStoragePassWeight', 'GET');
INSERT INTO `sys_apis` VALUES (171, '2020-10-09 15:45:41', '2020-10-09 15:45:41', NULL, NULL, '/smartStoragePassWeight/createSmartStoragePassWeight', '新增smartStoragePassWeight表', 'smartStoragePassWeight', 'POST');
INSERT INTO `sys_apis` VALUES (172, '2020-10-09 15:45:41', '2020-10-09 15:45:41', NULL, NULL, '/smartStoragePassWeight/deleteSmartStoragePassWeight', '删除smartStoragePassWeight表', 'smartStoragePassWeight', 'DELETE');
INSERT INTO `sys_apis` VALUES (173, '2020-10-09 15:45:41', '2020-10-09 15:45:41', NULL, NULL, '/smartStoragePassWeight/deleteSmartStoragePassWeightByIds', '批量删除smartStoragePassWeight表', 'smartStoragePassWeight', 'DELETE');
INSERT INTO `sys_apis` VALUES (174, '2020-10-09 15:45:41', '2020-10-09 15:45:41', NULL, NULL, '/smartStoragePassWeight/updateSmartStoragePassWeight', '更新smartStoragePassWeight表', 'smartStoragePassWeight', 'PUT');
INSERT INTO `sys_apis` VALUES (175, '2020-10-09 15:45:41', '2020-10-09 15:45:41', NULL, NULL, '/smartStoragePassWeight/findSmartStoragePassWeight', '根据ID获取smartStoragePassWeight表', 'smartStoragePassWeight', 'GET');
INSERT INTO `sys_apis` VALUES (176, '2020-10-09 15:45:41', '2020-10-09 15:45:41', NULL, NULL, '/smartStoragePassWeight/getSmartStoragePassWeightList', '获取smartStoragePassWeight表列表', 'smartStoragePassWeight', 'GET');
INSERT INTO `sys_apis` VALUES (177, '2020-10-16 17:12:44', '2020-10-16 17:12:44', '2021-01-02 21:04:09', NULL, '/smartStorageComReceive/createSmartStorageComReceive', '新增smartStorageComReceive表', 'smartStorageComReceive', 'POST');
INSERT INTO `sys_apis` VALUES (178, '2020-10-16 17:12:44', '2020-10-16 17:12:44', '2021-01-02 21:04:14', NULL, '/smartStorageComReceive/deleteSmartStorageComReceive', '删除smartStorageComReceive表', 'smartStorageComReceive', 'DELETE');
INSERT INTO `sys_apis` VALUES (179, '2020-10-16 17:12:44', '2020-10-16 17:12:44', '2021-01-02 21:04:17', NULL, '/smartStorageComReceive/deleteSmartStorageComReceiveByIds', '批量删除smartStorageComReceive表', 'smartStorageComReceive', 'DELETE');
INSERT INTO `sys_apis` VALUES (180, '2020-10-16 17:12:44', '2020-10-16 17:12:44', '2021-01-02 21:04:19', NULL, '/smartStorageComReceive/updateSmartStorageComReceive', '更新smartStorageComReceive表', 'smartStorageComReceive', 'PUT');
INSERT INTO `sys_apis` VALUES (181, '2020-10-16 17:12:44', '2020-10-16 17:12:44', '2021-01-02 21:04:22', NULL, '/smartStorageComReceive/findSmartStorageComReceive', '根据ID获取smartStorageComReceive表', 'smartStorageComReceive', 'GET');
INSERT INTO `sys_apis` VALUES (182, '2020-10-16 17:12:44', '2020-10-16 17:12:44', '2021-01-02 21:04:24', NULL, '/smartStorageComReceive/getSmartStorageComReceiveList', '获取smartStorageComReceive表列表', 'smartStorageComReceive', 'GET');
INSERT INTO `sys_apis` VALUES (183, '2020-11-05 16:52:54', '2020-11-05 16:52:54', NULL, NULL, '/smartStorageCurrentOrder/createSmartStorageCurrentOrder', '新增smartStorageCurrentOrder表', 'smartStorageCurrentOrder', 'POST');
INSERT INTO `sys_apis` VALUES (184, '2020-11-05 16:52:54', '2020-11-05 16:52:54', NULL, NULL, '/smartStorageCurrentOrder/deleteSmartStorageCurrentOrder', '删除smartStorageCurrentOrder表', 'smartStorageCurrentOrder', 'DELETE');
INSERT INTO `sys_apis` VALUES (185, '2020-11-05 16:52:54', '2020-11-05 16:52:54', NULL, NULL, '/smartStorageCurrentOrder/deleteSmartStorageCurrentOrderByIds', '批量删除smartStorageCurrentOrder表', 'smartStorageCurrentOrder', 'DELETE');
INSERT INTO `sys_apis` VALUES (186, '2020-11-05 16:52:54', '2020-11-05 16:52:54', NULL, NULL, '/smartStorageCurrentOrder/updateSmartStorageCurrentOrder', '更新smartStorageCurrentOrder表', 'smartStorageCurrentOrder', 'PUT');
INSERT INTO `sys_apis` VALUES (187, '2020-11-05 16:52:54', '2020-11-05 16:52:54', NULL, NULL, '/smartStorageCurrentOrder/findSmartStorageCurrentOrder', '根据ID获取smartStorageCurrentOrder表', 'smartStorageCurrentOrder', 'GET');
INSERT INTO `sys_apis` VALUES (188, '2020-11-05 16:52:54', '2020-11-05 16:52:54', NULL, NULL, '/smartStorageCurrentOrder/getSmartStorageCurrentOrderList', '获取smartStorageCurrentOrder表列表', 'smartStorageCurrentOrder', 'GET');
INSERT INTO `sys_apis` VALUES (189, '2020-11-08 19:36:59', '2020-11-08 19:36:59', NULL, NULL, '/smartStorageProduct/getSmartStorageProductValidList', '查询可用产品', 'smartStorageProduct', 'GET');
INSERT INTO `sys_apis` VALUES (190, '2020-11-21 16:51:11', '2020-11-21 16:51:11', NULL, NULL, '/ssss/createSmartStorageSystemStatus', '新增smartStorageSystemStatus表', 'ssss', 'POST');
INSERT INTO `sys_apis` VALUES (191, '2020-11-21 16:51:11', '2020-11-21 16:51:11', NULL, NULL, '/ssss/deleteSmartStorageSystemStatus', '删除smartStorageSystemStatus表', 'ssss', 'DELETE');
INSERT INTO `sys_apis` VALUES (192, '2020-11-21 16:51:11', '2020-11-21 16:51:11', NULL, NULL, '/ssss/deleteSmartStorageSystemStatusByIds', '批量删除smartStorageSystemStatus表', 'ssss', 'DELETE');
INSERT INTO `sys_apis` VALUES (193, '2020-11-21 16:51:11', '2020-11-21 16:51:11', NULL, NULL, '/ssss/updateSmartStorageSystemStatus', '更新smartStorageSystemStatus表', 'ssss', 'PUT');
INSERT INTO `sys_apis` VALUES (194, '2020-11-21 16:51:11', '2020-11-21 16:51:11', NULL, NULL, '/ssss/findSmartStorageSystemStatus', '根据ID获取smartStorageSystemStatus表', 'ssss', 'GET');
INSERT INTO `sys_apis` VALUES (195, '2020-11-21 16:51:11', '2020-11-21 16:51:11', NULL, NULL, '/ssss/getSmartStorageSystemStatusList', '获取smartStorageSystemStatus表列表', 'ssss', 'GET');
INSERT INTO `sys_apis` VALUES (196, '2020-12-09 22:12:07', '2020-12-09 22:12:07', NULL, NULL, '/sscp/updateShelf', '更新货架', 'sscp', 'POST');
INSERT INTO `sys_apis` VALUES (197, '2020-12-09 22:12:26', '2020-12-09 22:12:26', NULL, NULL, '/sscp/prepareShelf', '准备更新货架', 'sscp', 'POST');
INSERT INTO `sys_apis` VALUES (198, '2020-12-26 11:48:18', '2020-12-26 11:48:18', NULL, NULL, '/smartStorageComLog/createSmartStorageComLog', '新增smartStorageComLog表', 'smartStorageComLog', 'POST');
INSERT INTO `sys_apis` VALUES (199, '2020-12-26 11:48:18', '2020-12-26 11:48:18', NULL, NULL, '/smartStorageComLog/deleteSmartStorageComLog', '删除smartStorageComLog表', 'smartStorageComLog', 'DELETE');
INSERT INTO `sys_apis` VALUES (200, '2020-12-26 11:48:18', '2020-12-26 11:48:18', NULL, NULL, '/smartStorageComLog/deleteSmartStorageComLogByIds', '批量删除smartStorageComLog表', 'smartStorageComLog', 'DELETE');
INSERT INTO `sys_apis` VALUES (201, '2020-12-26 11:48:18', '2020-12-26 11:48:18', NULL, NULL, '/smartStorageComLog/updateSmartStorageComLog', '更新smartStorageComLog表', 'smartStorageComLog', 'PUT');
INSERT INTO `sys_apis` VALUES (202, '2020-12-26 11:48:18', '2020-12-26 11:48:18', NULL, NULL, '/smartStorageComLog/findSmartStorageComLog', '根据ID获取smartStorageComLog表', 'smartStorageComLog', 'GET');
INSERT INTO `sys_apis` VALUES (203, '2020-12-26 11:48:18', '2020-12-26 11:48:18', NULL, NULL, '/smartStorageComLog/getSmartStorageComLogList', '获取smartStorageComLog表列表', 'smartStorageComLog', 'GET');
INSERT INTO `sys_apis` VALUES (204, '2021-01-03 17:25:34', '2021-01-03 17:25:34', NULL, NULL, '/user/updateUser', '更新用户', 'user', 'PUT');
INSERT INTO `sys_apis` VALUES (205, '2021-01-03 23:23:52', '2021-01-03 23:23:52', NULL, NULL, '/smartStorageOrder/getMyOrderList', '获取我的订单', 'smartStorageOrder', 'GET');
INSERT INTO `sys_apis` VALUES (206, '2021-01-06 22:45:36', '2021-01-06 22:45:36', NULL, NULL, '/hkScan/createHkScan', '新增海康门禁摄像', 'hkScan', 'POST');
INSERT INTO `sys_apis` VALUES (207, '2021-01-06 22:45:36', '2021-01-06 22:45:36', NULL, NULL, '/hkScan/deleteHkScan', '删除海康门禁摄像', 'hkScan', 'DELETE');
INSERT INTO `sys_apis` VALUES (208, '2021-01-06 22:45:36', '2021-01-06 22:45:36', NULL, NULL, '/hkScan/deleteHkScanByIds', '批量删除海康门禁摄像', 'hkScan', 'DELETE');
INSERT INTO `sys_apis` VALUES (209, '2021-01-06 22:45:36', '2021-01-06 22:45:36', NULL, NULL, '/hkScan/updateHkScan', '更新海康门禁摄像', 'hkScan', 'PUT');
INSERT INTO `sys_apis` VALUES (210, '2021-01-06 22:45:36', '2021-01-06 22:45:36', NULL, NULL, '/hkScan/findHkScan', '根据ID获取海康门禁摄像', 'hkScan', 'GET');
INSERT INTO `sys_apis` VALUES (211, '2021-01-06 22:45:36', '2021-01-06 22:45:36', NULL, NULL, '/hkScan/getHkScanList', '获取海康门禁摄像列表', 'hkScan', 'GET');
INSERT INTO `sys_apis` VALUES (212, '2021-01-08 22:44:17', '2021-01-08 22:44:17', NULL, NULL, '/smartStorageProduct/getLowNumberProductList', '获取低数量报警', 'smartStorageProduct', 'GET');
INSERT INTO `sys_apis` VALUES (213, '2021-10-02 22:25:14', '2021-10-02 22:25:14', NULL, NULL, '/ssssl/createSmartStorageSystemStatusList', '新增smartStorageSystemStatusList表', 'ssssl', 'POST');
INSERT INTO `sys_apis` VALUES (214, '2021-10-02 22:25:14', '2021-10-02 22:25:14', NULL, NULL, '/ssssl/deleteSmartStorageSystemStatusList', '删除smartStorageSystemStatusList表', 'ssssl', 'DELETE');
INSERT INTO `sys_apis` VALUES (215, '2021-10-02 22:25:14', '2021-10-02 22:25:14', NULL, NULL, '/ssssl/deleteSmartStorageSystemStatusListByIds', '批量删除smartStorageSystemStatusList表', 'ssssl', 'DELETE');
INSERT INTO `sys_apis` VALUES (216, '2021-10-02 22:25:14', '2021-10-02 22:25:14', NULL, NULL, '/ssssl/updateSmartStorageSystemStatusList', '更新smartStorageSystemStatusList表', 'ssssl', 'PUT');
INSERT INTO `sys_apis` VALUES (217, '2021-10-02 22:25:14', '2021-10-02 22:25:14', NULL, NULL, '/ssssl/findSmartStorageSystemStatusList', '根据ID获取smartStorageSystemStatusList表', 'ssssl', 'GET');
INSERT INTO `sys_apis` VALUES (218, '2021-10-02 22:25:14', '2021-10-02 22:25:14', NULL, NULL, '/ssssl/getSmartStorageSystemStatusListList', '获取smartStorageSystemStatusList表列表', 'ssssl', 'GET');
INSERT INTO `sys_apis` VALUES (219, '2021-10-02 23:29:23', '2021-10-02 23:29:23', NULL, NULL, '/ssssl/findSmartStorageSystemStatusListBysId', '查看系统状态码', 'ssssl', 'GET');
COMMIT;

-- ----------------------------
-- Table structure for sys_authorities
-- ----------------------------
DROP TABLE IF EXISTS `sys_authorities`;
CREATE TABLE `sys_authorities` (
  `authority_id` varchar(255) NOT NULL COMMENT '角色id',
  `authority_name` varchar(255) DEFAULT NULL COMMENT '角色名',
  `parent_id` varchar(255) DEFAULT NULL COMMENT '父角色',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`authority_id`) USING BTREE,
  UNIQUE KEY `authority_id` (`authority_id`) USING BTREE,
  KEY `idx_sys_authorities_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_authorities
-- ----------------------------
BEGIN;
INSERT INTO `sys_authorities` VALUES ('1', '超级管理员', '0', '2021-01-02 20:58:07', '2021-01-02 20:58:07', NULL);
INSERT INTO `sys_authorities` VALUES ('777', '系统管理员', '0', '2021-10-19 17:43:47', '2021-10-19 17:43:47', NULL);
INSERT INTO `sys_authorities` VALUES ('888', '库房管理员', '0', '2020-04-04 11:44:56', '2021-10-19 17:43:29', NULL);
INSERT INTO `sys_authorities` VALUES ('999', '普通用户', '0', '2021-01-02 20:58:26', '2021-01-02 20:58:26', NULL);
COMMIT;

-- ----------------------------
-- Table structure for sys_authority_menus
-- ----------------------------
DROP TABLE IF EXISTS `sys_authority_menus`;
CREATE TABLE `sys_authority_menus` (
  `sys_authority_authority_id` varchar(255) NOT NULL COMMENT '角色id',
  `sys_base_menu_id` int(10) unsigned NOT NULL DEFAULT 0 COMMENT '菜单id',
  PRIMARY KEY (`sys_authority_authority_id`,`sys_base_menu_id`) USING BTREE,
  KEY `sys_authority_authority_id` (`sys_authority_authority_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_authority_menus
-- ----------------------------
BEGIN;
INSERT INTO `sys_authority_menus` VALUES ('1', 1);
INSERT INTO `sys_authority_menus` VALUES ('1', 3);
INSERT INTO `sys_authority_menus` VALUES ('1', 4);
INSERT INTO `sys_authority_menus` VALUES ('1', 5);
INSERT INTO `sys_authority_menus` VALUES ('1', 6);
INSERT INTO `sys_authority_menus` VALUES ('1', 17);
INSERT INTO `sys_authority_menus` VALUES ('1', 18);
INSERT INTO `sys_authority_menus` VALUES ('1', 38);
INSERT INTO `sys_authority_menus` VALUES ('1', 40);
INSERT INTO `sys_authority_menus` VALUES ('1', 41);
INSERT INTO `sys_authority_menus` VALUES ('1', 42);
INSERT INTO `sys_authority_menus` VALUES ('1', 45);
INSERT INTO `sys_authority_menus` VALUES ('1', 50);
INSERT INTO `sys_authority_menus` VALUES ('1', 51);
INSERT INTO `sys_authority_menus` VALUES ('1', 52);
INSERT INTO `sys_authority_menus` VALUES ('1', 56);
INSERT INTO `sys_authority_menus` VALUES ('1', 57);
INSERT INTO `sys_authority_menus` VALUES ('1', 58);
INSERT INTO `sys_authority_menus` VALUES ('1', 59);
INSERT INTO `sys_authority_menus` VALUES ('1', 60);
INSERT INTO `sys_authority_menus` VALUES ('1', 62);
INSERT INTO `sys_authority_menus` VALUES ('1', 63);
INSERT INTO `sys_authority_menus` VALUES ('1', 64);
INSERT INTO `sys_authority_menus` VALUES ('1', 66);
INSERT INTO `sys_authority_menus` VALUES ('1', 67);
INSERT INTO `sys_authority_menus` VALUES ('1', 69);
INSERT INTO `sys_authority_menus` VALUES ('1', 70);
INSERT INTO `sys_authority_menus` VALUES ('777', 1);
INSERT INTO `sys_authority_menus` VALUES ('777', 3);
INSERT INTO `sys_authority_menus` VALUES ('777', 4);
INSERT INTO `sys_authority_menus` VALUES ('777', 17);
INSERT INTO `sys_authority_menus` VALUES ('777', 18);
INSERT INTO `sys_authority_menus` VALUES ('777', 56);
INSERT INTO `sys_authority_menus` VALUES ('777', 57);
INSERT INTO `sys_authority_menus` VALUES ('777', 58);
INSERT INTO `sys_authority_menus` VALUES ('777', 62);
INSERT INTO `sys_authority_menus` VALUES ('777', 63);
INSERT INTO `sys_authority_menus` VALUES ('777', 66);
INSERT INTO `sys_authority_menus` VALUES ('888', 1);
INSERT INTO `sys_authority_menus` VALUES ('888', 18);
INSERT INTO `sys_authority_menus` VALUES ('888', 56);
INSERT INTO `sys_authority_menus` VALUES ('888', 57);
INSERT INTO `sys_authority_menus` VALUES ('888', 58);
INSERT INTO `sys_authority_menus` VALUES ('888', 62);
INSERT INTO `sys_authority_menus` VALUES ('888', 63);
INSERT INTO `sys_authority_menus` VALUES ('888', 66);
INSERT INTO `sys_authority_menus` VALUES ('999', 1);
INSERT INTO `sys_authority_menus` VALUES ('999', 18);
INSERT INTO `sys_authority_menus` VALUES ('999', 56);
INSERT INTO `sys_authority_menus` VALUES ('999', 66);
COMMIT;

-- ----------------------------
-- Table structure for sys_base_menu_parameters
-- ----------------------------
DROP TABLE IF EXISTS `sys_base_menu_parameters`;
CREATE TABLE `sys_base_menu_parameters` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `sys_base_menu_id` bigint(20) unsigned DEFAULT NULL,
  `type` varchar(191) DEFAULT NULL COMMENT '地址栏携带参数为params还是query',
  `key` varchar(191) DEFAULT NULL COMMENT '地址栏携带参数的key',
  `value` varchar(191) DEFAULT NULL COMMENT '地址栏携带参数的值',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_sys_base_menu_parameters_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_base_menu_parameters
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sys_base_menus
-- ----------------------------
DROP TABLE IF EXISTS `sys_base_menus`;
CREATE TABLE `sys_base_menus` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `menu_level` int(10) unsigned DEFAULT NULL COMMENT '菜单等级（暂未使用）',
  `parent_id` int(10) unsigned DEFAULT NULL COMMENT '父菜单id',
  `path` varchar(255) DEFAULT NULL COMMENT '菜单path（路由path）',
  `name` varchar(255) DEFAULT NULL COMMENT '菜单name（路由name）',
  `hidden` tinyint(1) DEFAULT NULL COMMENT '是否在列表隐藏',
  `component` varchar(255) DEFAULT NULL COMMENT '组件位置',
  `title` varchar(255) DEFAULT NULL COMMENT '显示名字',
  `icon` varchar(255) DEFAULT NULL COMMENT '显示图标',
  `nick_name` varchar(255) DEFAULT NULL COMMENT '菜单别名',
  `sort` int(255) DEFAULT NULL COMMENT '排序',
  `keep_alive` tinyint(1) DEFAULT NULL COMMENT '是否缓存菜单内容',
  `default_menu` tinyint(1) DEFAULT NULL COMMENT '默认菜单（暂未使用）',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_base_menus_deleted_at` (`deleted_at`) USING BTREE,
  KEY `idx_sys_base_menus_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_base_menus
-- ----------------------------
BEGIN;
INSERT INTO `sys_base_menus` VALUES (1, '2019-09-19 22:05:18', '2021-01-03 23:04:16', NULL, 0, 0, 'dashboard', 'dashboard', 0, 'view/smartStorage/order/myOrder.vue', '我的订单', 'setting', '仪表盘', 1, 0, 0);
INSERT INTO `sys_base_menus` VALUES (2, '2019-09-19 22:06:17', '2020-05-10 21:31:50', '2020-11-13 11:26:26', 0, 0, 'about', 'about', 0, 'view/about/index.vue', '关于我们', 'info', '测试菜单', 7, 0, 0);
INSERT INTO `sys_base_menus` VALUES (3, '2019-09-19 22:06:38', '2020-04-24 10:16:43', NULL, 0, 0, 'admin', 'superAdmin', 0, 'view/superAdmin/index.vue', '超级管理员', 'user-solid', '超级管理员', 3, 0, 0);
INSERT INTO `sys_base_menus` VALUES (4, '2019-09-19 22:11:53', '2020-05-30 15:43:25', NULL, 0, 3, 'authority', 'authority', 0, 'view/superAdmin/authority/authority.vue', '角色管理', 's-custom', '角色管理', 1, 0, 0);
INSERT INTO `sys_base_menus` VALUES (5, '2019-09-19 22:13:18', '2020-04-30 17:45:27', NULL, 0, 3, 'menu', 'menu', 0, 'view/superAdmin/menu/menu.vue', '菜单管理', 's-order', '菜单管理', 2, 1, 0);
INSERT INTO `sys_base_menus` VALUES (6, '2019-09-19 22:13:36', '2020-04-24 10:16:43', NULL, 0, 3, 'api', 'api', 0, 'view/superAdmin/api/api.vue', 'api管理', 's-platform', 'api管理', 3, 1, 0);
INSERT INTO `sys_base_menus` VALUES (17, '2019-10-09 15:12:29', '2020-04-24 10:16:43', NULL, 0, 3, 'user', 'user', 0, 'view/superAdmin/user/user.vue', '用户管理', 'coordinate', '用户管理', 4, 0, 0);
INSERT INTO `sys_base_menus` VALUES (18, '2019-10-15 22:27:22', '2020-05-10 21:31:36', NULL, 0, 0, 'person', 'person', 1, 'view/person/person.vue', '个人信息', 'message-solid', '个人信息', 4, 0, 0);
INSERT INTO `sys_base_menus` VALUES (19, '2019-10-20 11:14:42', '2020-04-24 10:16:43', '2020-11-13 11:27:20', 0, 0, 'example', 'example', 0, 'view/example/index.vue', '示例文件', 's-management', '示例文件', 6, 0, 0);
INSERT INTO `sys_base_menus` VALUES (20, '2019-10-20 11:18:11', '2020-04-24 10:16:42', '2020-11-13 11:26:59', 0, 19, 'table', 'table', 0, 'view/example/table/table.vue', '表格示例', 's-order', '表格示例', 1, 0, 0);
INSERT INTO `sys_base_menus` VALUES (21, '2019-10-20 11:19:52', '2020-04-24 10:16:43', '2020-11-13 11:27:03', 0, 19, 'form', 'form', 0, 'view/example/form/form.vue', '表单示例', 'document', '表单示例', 2, 0, 0);
INSERT INTO `sys_base_menus` VALUES (22, '2019-10-20 11:22:19', '2020-04-24 10:16:43', '2020-11-13 11:27:07', 0, 19, 'rte', 'rte', 0, 'view/example/rte/rte.vue', '富文本编辑器', 'reading', '富文本编辑器', 3, 0, 0);
INSERT INTO `sys_base_menus` VALUES (23, '2019-10-20 11:23:39', '2020-04-24 10:16:43', '2020-11-13 11:27:10', 0, 19, 'excel', 'excel', 0, 'view/example/excel/excel.vue', 'excel导入导出', 's-marketing', 'excel导入导出', 4, 0, 0);
INSERT INTO `sys_base_menus` VALUES (26, '2019-10-20 11:27:02', '2020-04-24 10:16:43', '2020-11-13 11:27:12', 0, 19, 'upload', 'upload', 0, 'view/example/upload/upload.vue', '上传下载', 'upload', '上传下载', 5, 0, 0);
INSERT INTO `sys_base_menus` VALUES (33, '2020-02-17 16:20:47', '2020-04-24 10:16:43', '2020-11-13 11:27:15', 0, 19, 'breakpoint', 'breakpoint', 0, 'view/example/breakpoint/breakpoint.vue', '断点续传', 'upload', '断点续传', 6, 0, 0);
INSERT INTO `sys_base_menus` VALUES (34, '2020-02-24 19:48:37', '2020-04-24 10:16:43', '2020-11-13 11:27:17', 0, 19, 'customer', 'customer', 0, 'view/example/customer/customer.vue', '客户列表（资源示例）', 's-custom', '客户列表（资源示例）', 7, 0, 0);
INSERT INTO `sys_base_menus` VALUES (38, '2020-03-29 21:31:03', '2020-04-24 10:16:43', NULL, 0, 0, 'systemTools', 'systemTools', 0, 'view/systemTools/index.vue', '系统工具', 's-cooperation', '系统工具', 5, 0, 0);
INSERT INTO `sys_base_menus` VALUES (40, '2020-03-29 21:35:10', '2020-05-03 21:38:49', NULL, 0, 38, 'autoCode', 'autoCode', 0, 'view/systemTools/autoCode/index.vue', '代码生成器', 'cpu', '代码生成器', 1, 1, 0);
INSERT INTO `sys_base_menus` VALUES (41, '2020-03-29 21:36:26', '2020-05-03 21:38:43', NULL, 0, 38, 'formCreate', 'formCreate', 0, 'view/systemTools/formCreate/index.vue', '表单生成器', 'magic-stick', '表单生成器', 2, 1, 0);
INSERT INTO `sys_base_menus` VALUES (42, '2020-04-02 14:19:36', '2020-04-24 10:16:43', NULL, 0, 38, 'system', 'system', 0, 'view/systemTools/system/system.vue', '系统配置', 's-operation', '系统配置', 3, 0, 0);
INSERT INTO `sys_base_menus` VALUES (45, '2020-04-29 17:19:34', '2020-07-04 18:27:22', NULL, 0, 0, 'iconList', 'iconList', 0, 'view/iconList/index.vue', '图标集合', 'star-on', NULL, 2, 0, 0);
INSERT INTO `sys_base_menus` VALUES (50, '2020-06-24 19:49:54', '2020-06-28 20:34:47', NULL, 0, 3, 'dictionary', 'dictionary', 0, 'view/superAdmin/dictionary/sysDictionary.vue', '字典管理', 'notebook-2', NULL, 5, 0, 0);
INSERT INTO `sys_base_menus` VALUES (51, '2020-06-24 19:51:33', '2020-06-28 20:35:04', NULL, 0, 3, 'dictionaryDetail/:id', 'dictionaryDetail', 1, 'view/superAdmin/dictionary/sysDictionaryDetail.vue', '字典详情', 's-order', NULL, 1, 0, 0);
INSERT INTO `sys_base_menus` VALUES (52, '2020-06-29 13:31:17', '2020-07-07 16:05:34', NULL, 0, 3, 'operation', 'operation', 0, 'view/superAdmin/operation/sysOperationRecord.vue', '操作历史', 'time', NULL, 6, 0, 0);
INSERT INTO `sys_base_menus` VALUES (54, '2020-07-15 10:36:19', '2020-07-15 10:36:19', '2020-07-15 11:03:41', 0, 19, 'testtest', 'testtest', 0, 'view/example/testtest/index.vue', '测试列表', 's-goods', NULL, 0, 0, 0);
INSERT INTO `sys_base_menus` VALUES (55, '2020-07-15 11:06:04', '2020-07-15 11:06:04', '2020-07-15 12:06:29', 0, 19, 'testtest', 'testtest', 0, 'view\\example\\testtest\\index.vue', '测试列表', '', NULL, 0, 0, 0);
INSERT INTO `sys_base_menus` VALUES (56, '2020-07-15 12:06:04', '2020-07-15 12:35:49', NULL, 0, 0, 'smartStorage', 'smartStorage', 0, 'view/smartStorage/index.vue', '智能仓储管理', 's-platform', NULL, 0, 0, 0);
INSERT INTO `sys_base_menus` VALUES (57, '2020-07-15 12:08:39', '2021-01-06 22:57:36', NULL, 0, 56, 'cabinetProduct', 'cabinetProduct', 0, 'view/smartStorage/cabinetProduct/cabinetProduct.vue', '货柜产品管理', 's-ticket', NULL, 1, 0, 0);
INSERT INTO `sys_base_menus` VALUES (58, '2020-07-16 17:56:30', '2021-01-06 22:57:42', NULL, 0, 56, 'cabinet', 'cabinet', 0, 'view/smartStorage/cabinet/smartStorageCabinet.vue', '货柜管理', 's-goods', NULL, 2, 0, 0);
INSERT INTO `sys_base_menus` VALUES (59, '2020-07-16 17:58:13', '2021-01-06 22:57:46', NULL, 0, 56, 'door', 'door', 0, 'view/smartStorage/door/smartStorageDoor.vue', '门禁管理', 's-management', NULL, 3, 0, 0);
INSERT INTO `sys_base_menus` VALUES (60, '2020-07-16 17:58:54', '2021-01-06 22:57:53', NULL, 0, 56, 'monitor', 'monitor', 0, 'view/smartStorage/monitor/smartStorageMonitor.vue', '监控管理', 'monitor', NULL, 4, 1, 0);
INSERT INTO `sys_base_menus` VALUES (61, '2020-07-16 17:59:33', '2020-10-09 10:29:15', '2020-11-13 11:37:12', 0, 56, 'order', 'order', 0, 'view/smartStorage/index.vue', '订单相关', 's-order', NULL, 0, 0, 0);
INSERT INTO `sys_base_menus` VALUES (62, '2020-07-16 18:00:35', '2021-01-06 22:57:57', NULL, 0, 56, 'product', 'product', 0, 'view/smartStorage/product/smartStorageProduct.vue', '货品管理', 'info', NULL, 5, 0, 0);
INSERT INTO `sys_base_menus` VALUES (63, '2020-08-05 12:14:15', '2021-01-06 22:58:00', NULL, 0, 56, 'getFullOrderList', 'getFullOrderList', 0, 'view/smartStorage/order/orderManage.vue', '后台管理订单', 's-tools', NULL, 6, 0, 0);
INSERT INTO `sys_base_menus` VALUES (64, '2020-08-16 10:16:29', '2021-01-06 22:58:04', NULL, 0, 56, 'quota', 'quota', 0, 'view/smartStorage/quota/smartStorageQuota.vue', '配额管理', 'set-up', NULL, 7, 0, 0);
INSERT INTO `sys_base_menus` VALUES (65, '2020-10-09 10:19:11', '2020-10-09 10:26:36', '2020-11-13 11:34:05', 0, 61, 'weightLog', 'weightLog', 0, 'view/smartStorage/order/smartStorageWeightLog.vue', '货柜重量记录', 's-opportunity', NULL, 0, 0, 0);
INSERT INTO `sys_base_menus` VALUES (66, '2020-10-09 10:22:49', '2021-01-06 22:58:08', NULL, 0, 56, 'orderManagement', 'orderManagement', 0, 'view/smartStorage/order/smartStorageOrder.vue', '预定货物', 'goods', NULL, 8, 0, 0);
INSERT INTO `sys_base_menus` VALUES (67, '2020-10-09 15:56:59', '2021-01-06 22:58:11', NULL, 0, 56, 'smartStoragePassWeight', 'smartStoragePassWeight', 0, 'view/smartStorage/order/smartStoragePassWeight.vue', '订单监控', 'info', NULL, 9, 0, 0);
INSERT INTO `sys_base_menus` VALUES (68, '2020-10-17 14:36:55', '2020-10-17 14:36:55', '2021-01-02 21:12:03', 0, 56, 'smartStorageComReceive', 'smartStorageComReceive', 0, 'view/smartStorage/smartStorageComReceive.vue', 'com口命令', 'check', NULL, 0, 0, 0);
INSERT INTO `sys_base_menus` VALUES (69, '2021-01-06 22:59:20', '2021-01-06 22:59:29', NULL, 0, 56, 'hkscan', 'hkscan', 0, 'view/smartStorage/hkscan/hkScan.vue', '门禁摄像管理', 'camera-solid', NULL, 10, 0, 0);
INSERT INTO `sys_base_menus` VALUES (70, '2021-10-02 22:35:43', '2021-10-02 22:49:50', NULL, 0, 56, 'smartStorageSystemStatusList', 'smartStorageSystemStatusList', 0, 'view/smartStorage/smartStorageSystemStatusList/smartStorageSystemStatusList.vue', '系统状态', 'setting', NULL, 0, 0, 0);
COMMIT;

-- ----------------------------
-- Table structure for sys_data_authority_id
-- ----------------------------
DROP TABLE IF EXISTS `sys_data_authority_id`;
CREATE TABLE `sys_data_authority_id` (
  `sys_authority_authority_id` varchar(255) NOT NULL COMMENT '角色id',
  `data_authority_id` varchar(255) NOT NULL COMMENT '拥有的资源角色id',
  `data_authority_id_authority_id` varchar(90) NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`sys_authority_authority_id`,`data_authority_id`) USING BTREE,
  KEY `sys_authority_authority_id` (`sys_authority_authority_id`) USING BTREE,
  KEY `data_authority_id` (`data_authority_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_data_authority_id
-- ----------------------------
BEGIN;
INSERT INTO `sys_data_authority_id` VALUES ('1', '1', '');
INSERT INTO `sys_data_authority_id` VALUES ('1', '888', '');
INSERT INTO `sys_data_authority_id` VALUES ('1', '999', '');
INSERT INTO `sys_data_authority_id` VALUES ('888', '888', '');
INSERT INTO `sys_data_authority_id` VALUES ('888', '8881', '');
INSERT INTO `sys_data_authority_id` VALUES ('888', '9528', '');
INSERT INTO `sys_data_authority_id` VALUES ('888222', '888', '');
INSERT INTO `sys_data_authority_id` VALUES ('888222', '8881', '');
INSERT INTO `sys_data_authority_id` VALUES ('888222', '9528', '');
INSERT INTO `sys_data_authority_id` VALUES ('8883', '888', '');
INSERT INTO `sys_data_authority_id` VALUES ('8883', '8881', '');
INSERT INTO `sys_data_authority_id` VALUES ('8883', '9528', '');
INSERT INTO `sys_data_authority_id` VALUES ('9528', '8881', '');
INSERT INTO `sys_data_authority_id` VALUES ('9528', '9528', '');
COMMIT;

-- ----------------------------
-- Table structure for sys_dictionaries
-- ----------------------------
DROP TABLE IF EXISTS `sys_dictionaries`;
CREATE TABLE `sys_dictionaries` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL COMMENT '字典名（中）',
  `type` varchar(255) DEFAULT NULL COMMENT '字典名（英）',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `desc` varchar(255) DEFAULT NULL COMMENT '描述',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_sys_dictionaries_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_dictionaries
-- ----------------------------
BEGIN;
INSERT INTO `sys_dictionaries` VALUES (2, '2020-06-24 20:44:00', '2020-06-24 20:44:00', NULL, '性别', 'sex', 1, '性别字典');
INSERT INTO `sys_dictionaries` VALUES (3, '2020-07-05 15:27:31', '2020-07-05 15:27:31', NULL, '数据库int类型', 'int', 1, 'int类型对应的数据库类型');
INSERT INTO `sys_dictionaries` VALUES (4, '2020-07-05 15:33:07', '2020-07-05 16:07:18', NULL, '数据库时间日期类型', 'time.Time', 1, '数据库时间日期类型');
INSERT INTO `sys_dictionaries` VALUES (5, '2020-07-05 15:34:23', '2020-07-05 15:52:45', NULL, '数据库浮点型', 'float64', 1, '数据库浮点型');
INSERT INTO `sys_dictionaries` VALUES (6, '2020-07-05 15:35:05', '2020-07-05 15:35:05', NULL, '数据库字符串', 'string', 1, '数据库字符串');
INSERT INTO `sys_dictionaries` VALUES (7, '2020-07-05 15:36:48', '2020-07-05 15:36:48', NULL, '数据库bool类型', 'bool', 1, '数据库bool类型');
COMMIT;

-- ----------------------------
-- Table structure for sys_dictionary_details
-- ----------------------------
DROP TABLE IF EXISTS `sys_dictionary_details`;
CREATE TABLE `sys_dictionary_details` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `label` varchar(255) DEFAULT NULL COMMENT '展示值',
  `value` int(11) DEFAULT NULL COMMENT '字典值',
  `status` tinyint(1) DEFAULT NULL COMMENT '启用状态',
  `sort` int(11) DEFAULT NULL COMMENT '排序标记',
  `sys_dictionary_id` int(11) DEFAULT NULL COMMENT '关联标记',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_sys_dictionary_details_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_dictionary_details
-- ----------------------------
BEGIN;
INSERT INTO `sys_dictionary_details` VALUES (12, '2020-07-05 15:31:41', '2020-07-05 15:31:41', NULL, 'smallint', 1, 1, 1, 3);
INSERT INTO `sys_dictionary_details` VALUES (13, '2020-07-05 15:31:52', '2020-07-05 15:31:52', NULL, 'mediumint', 2, 1, 2, 3);
INSERT INTO `sys_dictionary_details` VALUES (14, '2020-07-05 15:32:04', '2020-07-05 15:32:04', NULL, 'int', 3, 1, 3, 3);
INSERT INTO `sys_dictionary_details` VALUES (15, '2020-07-05 15:32:11', '2020-07-05 15:32:11', NULL, 'bigint', 4, 1, 4, 3);
INSERT INTO `sys_dictionary_details` VALUES (19, '2020-07-05 15:33:16', '2020-07-05 15:33:16', NULL, 'data', 0, 1, 0, 4);
INSERT INTO `sys_dictionary_details` VALUES (20, '2020-07-05 15:33:21', '2020-07-05 15:33:21', NULL, 'time', 1, 1, 1, 4);
INSERT INTO `sys_dictionary_details` VALUES (21, '2020-07-05 15:33:25', '2020-07-05 15:33:25', NULL, 'year', 2, 1, 2, 4);
INSERT INTO `sys_dictionary_details` VALUES (22, '2020-07-05 15:33:35', '2020-07-05 15:33:35', NULL, 'datetime', 3, 1, 3, 4);
INSERT INTO `sys_dictionary_details` VALUES (23, '2020-07-05 15:33:42', '2020-07-05 15:33:42', NULL, 'timestamp', 5, 1, 5, 4);
INSERT INTO `sys_dictionary_details` VALUES (24, '2020-07-05 15:34:30', '2020-07-05 15:34:30', NULL, 'float', 0, 1, 0, 5);
INSERT INTO `sys_dictionary_details` VALUES (25, '2020-07-05 15:34:35', '2020-07-05 15:34:35', NULL, 'double', 1, 1, 1, 5);
INSERT INTO `sys_dictionary_details` VALUES (26, '2020-07-05 15:34:41', '2020-07-05 15:34:41', NULL, 'decimal', 2, 1, 2, 5);
INSERT INTO `sys_dictionary_details` VALUES (27, '2020-07-05 15:37:45', '2020-07-05 15:37:45', NULL, 'tinyint', 0, 1, 0, 7);
INSERT INTO `sys_dictionary_details` VALUES (28, '2020-07-05 15:53:25', '2020-07-05 15:53:25', NULL, 'char', 0, 1, 0, 6);
INSERT INTO `sys_dictionary_details` VALUES (29, '2020-07-05 15:53:29', '2020-07-05 15:53:29', NULL, 'varchar', 1, 1, 1, 6);
INSERT INTO `sys_dictionary_details` VALUES (30, '2020-07-05 15:53:35', '2020-07-05 15:53:35', NULL, 'tinyblob', 2, 1, 2, 6);
INSERT INTO `sys_dictionary_details` VALUES (31, '2020-07-05 15:53:40', '2020-07-05 15:53:40', NULL, 'tinytext', 3, 1, 3, 6);
INSERT INTO `sys_dictionary_details` VALUES (32, '2020-07-05 15:53:48', '2020-07-05 15:53:48', NULL, 'text', 4, 1, 4, 6);
INSERT INTO `sys_dictionary_details` VALUES (33, '2020-07-05 15:53:55', '2020-07-05 15:53:55', NULL, 'blob', 5, 1, 5, 6);
INSERT INTO `sys_dictionary_details` VALUES (34, '2020-07-05 15:54:02', '2020-07-05 15:54:02', NULL, 'mediumblob', 6, 1, 6, 6);
INSERT INTO `sys_dictionary_details` VALUES (35, '2020-07-05 15:54:09', '2020-07-05 15:54:09', NULL, 'mediumtext', 7, 1, 7, 6);
INSERT INTO `sys_dictionary_details` VALUES (36, '2020-07-05 15:54:16', '2020-07-05 15:54:16', NULL, 'longblob', 8, 1, 8, 6);
INSERT INTO `sys_dictionary_details` VALUES (37, '2020-07-05 15:54:24', '2020-07-05 15:54:24', NULL, 'longtext', 9, 1, 9, 6);
COMMIT;

-- ----------------------------
-- Table structure for sys_operation_records
-- ----------------------------
DROP TABLE IF EXISTS `sys_operation_records`;
CREATE TABLE `sys_operation_records` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `ip` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '请求ip',
  `method` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '请求方法',
  `path` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '请求路由',
  `status` int(11) DEFAULT NULL COMMENT '状态',
  `latency` bigint(20) DEFAULT NULL,
  `agent` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `error_message` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `body` text COLLATE utf8mb4_bin DEFAULT NULL COMMENT '请求Body',
  `user_id` int(11) DEFAULT NULL COMMENT '用户id',
  `resp` text COLLATE utf8mb4_bin DEFAULT NULL COMMENT '响应Body',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_sys_operation_records_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_operation_records
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sys_users
-- ----------------------------
DROP TABLE IF EXISTS `sys_users`;
CREATE TABLE `sys_users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `uuid` varbinary(255) DEFAULT NULL COMMENT 'uuid',
  `nick_name` varchar(255) DEFAULT 'QMPlusUser' COMMENT '用户昵称',
  `header_img` varchar(255) DEFAULT NULL COMMENT '用户头像',
  `authority_id` varchar(255) DEFAULT '888' COMMENT '用户角色',
  `username` varchar(255) DEFAULT NULL COMMENT '登录用户名',
  `password` varchar(255) DEFAULT NULL COMMENT '登录密码',
  `scan_id` varchar(255) DEFAULT NULL COMMENT '扫描码',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_users_deleted_at` (`deleted_at`) USING BTREE,
  KEY `idx_sys_users_deleted_at` (`deleted_at`) USING BTREE,
  KEY `authority_id` (`authority_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_users
-- ----------------------------
BEGIN;
INSERT INTO `sys_users` VALUES (1, '2019-09-13 17:23:46', '2021-01-24 16:52:38', NULL, 0x63653064363638352D633135662D343132362D613562342D383930626339643233353664, '超级管理员', '', '1', 'admin', 'e10adc3949ba59abbe56e057f20f883e', '1');
INSERT INTO `sys_users` VALUES (32, '2021-10-07 11:27:41', '2021-10-19 17:46:06', NULL, 0x63626565646634372D663832652D343835632D383135322D643635373263343839366163, '管理员1', 'http://localhost/gofile/fileDir/software/1633577247_1.jpg', '888', 'guanliyuan1', 'b887edb25be68bc89dc381959189436c', '3');
INSERT INTO `sys_users` VALUES (33, '2021-10-07 11:29:34', '2021-10-19 17:42:56', NULL, 0x31396630623638382D353732382D343432382D613062302D633964323266636539653934, '用户1', 'http://localhost/gofile/fileDir/software/1633577366_1.jpg', '999', 'test1', '5a105e8b9d40e1329780d62ea2265d8a', '4');
INSERT INTO `sys_users` VALUES (34, '2021-10-19 17:46:53', '2021-10-19 17:46:53', NULL, 0x36633930613765392D393864372D346361652D613830382D373030353735393866613939, '系统管理员1', 'http://www.henrongyi.top/avatar/lufu.jpg', '777', 'xtgly', '4eba7c96eb1b8f4dfefa90492f3da5cd', '5');
COMMIT;

-- ----------------------------
-- Table structure for sys_workflow_step_infos
-- ----------------------------
DROP TABLE IF EXISTS `sys_workflow_step_infos`;
CREATE TABLE `sys_workflow_step_infos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `workflow_id` int(10) unsigned DEFAULT NULL COMMENT '节点id',
  `is_strat` tinyint(1) DEFAULT NULL COMMENT '是否是开始节点',
  `step_name` varchar(255) DEFAULT NULL COMMENT '步骤name',
  `step_no` double DEFAULT NULL COMMENT '第几步',
  `step_authority_id` varchar(255) DEFAULT NULL COMMENT '可操作者角色',
  `is_end` tinyint(1) DEFAULT NULL COMMENT '是否是结尾',
  `sys_workflow_id` int(10) unsigned DEFAULT NULL COMMENT '关联工作流id',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_workflow_step_infos_deleted_at` (`deleted_at`) USING BTREE,
  KEY `idx_sys_workflow_step_infos_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_workflow_step_infos
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sys_workflows
-- ----------------------------
DROP TABLE IF EXISTS `sys_workflows`;
CREATE TABLE `sys_workflows` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `workflow_nick_name` varchar(255) DEFAULT NULL COMMENT '工作流中文名称',
  `workflow_name` varchar(255) DEFAULT NULL COMMENT '工作流英文名称',
  `workflow_description` varchar(255) DEFAULT NULL COMMENT '工作流描述',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_sys_workflows_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of sys_workflows
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for workflow_edges
-- ----------------------------
DROP TABLE IF EXISTS `workflow_edges`;
CREATE TABLE `workflow_edges` (
  `id` varchar(191) NOT NULL COMMENT '唯一标识',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `workflow_process_id` varchar(191) DEFAULT NULL COMMENT '流程标识',
  `clazz` varchar(191) DEFAULT NULL COMMENT '类型（线）',
  `source` varchar(191) DEFAULT NULL COMMENT '起点节点',
  `target` varchar(191) DEFAULT NULL COMMENT '目标节点',
  `source_anchor` bigint(20) DEFAULT NULL COMMENT '起点',
  `target_anchor` bigint(20) DEFAULT NULL COMMENT '目标点',
  `description` varchar(191) DEFAULT NULL COMMENT '详细介绍',
  `shape` varchar(191) DEFAULT NULL COMMENT '形状',
  `label` varchar(191) DEFAULT NULL COMMENT '标题',
  `hide_icon` tinyint(1) DEFAULT NULL COMMENT '隐藏图标',
  `condition_expression` varchar(191) DEFAULT NULL COMMENT '条件标识',
  `seq` varchar(191) DEFAULT NULL COMMENT '序号',
  `reverse` tinyint(1) DEFAULT NULL COMMENT '是否反向',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `id` (`id`) USING BTREE,
  KEY `idx_workflow_edges_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of workflow_edges
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for workflow_end_points
-- ----------------------------
DROP TABLE IF EXISTS `workflow_end_points`;
CREATE TABLE `workflow_end_points` (
  `workflow_edge_id` varchar(191) DEFAULT NULL,
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `x` double DEFAULT NULL,
  `y` double DEFAULT NULL,
  `index` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_workflow_end_points_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of workflow_end_points
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for workflow_moves
-- ----------------------------
DROP TABLE IF EXISTS `workflow_moves`;
CREATE TABLE `workflow_moves` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `workflow_process_id` varchar(191) DEFAULT NULL COMMENT '工作流模板ID',
  `workflow_node_id` varchar(191) DEFAULT NULL COMMENT '工作流节点ID',
  `business_type` varchar(191) DEFAULT NULL COMMENT '业务标记',
  `business_id` bigint(20) unsigned DEFAULT NULL COMMENT '业务ID',
  `promoter_id` bigint(20) unsigned DEFAULT NULL COMMENT '当前流转发起人',
  `operator_id` bigint(20) unsigned DEFAULT NULL COMMENT '当前流转操作人',
  `action` varchar(191) DEFAULT NULL COMMENT '工作流驱动事件',
  `param` varchar(191) DEFAULT NULL COMMENT '工作流驱动参数',
  `is_active` tinyint(1) DEFAULT NULL COMMENT '是否是活跃节点 ',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_workflow_moves_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of workflow_moves
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for workflow_nodes
-- ----------------------------
DROP TABLE IF EXISTS `workflow_nodes`;
CREATE TABLE `workflow_nodes` (
  `id` varchar(191) NOT NULL COMMENT '节点id',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `workflow_process_id` varchar(191) DEFAULT NULL COMMENT '流程标识',
  `clazz` varchar(191) DEFAULT NULL COMMENT '节点类型',
  `label` varchar(191) DEFAULT NULL COMMENT '节点名称',
  `type` varchar(191) DEFAULT NULL COMMENT '图标类型',
  `shape` varchar(191) DEFAULT NULL COMMENT '形状',
  `description` varchar(191) DEFAULT NULL COMMENT '详细介绍',
  `view` varchar(191) DEFAULT NULL COMMENT '前端视图文件',
  `x` double DEFAULT NULL COMMENT 'x位置',
  `y` double DEFAULT NULL COMMENT 'y位置',
  `wait_state` varchar(191) DEFAULT NULL COMMENT '等待属性',
  `state_value` varchar(191) DEFAULT NULL COMMENT '等待值',
  `to` varchar(191) DEFAULT NULL COMMENT '收件人',
  `subject` varchar(191) DEFAULT NULL COMMENT '标题',
  `content` varchar(191) DEFAULT NULL COMMENT '内容',
  `cycle` varchar(191) DEFAULT NULL COMMENT '循环时间',
  `duration` varchar(191) DEFAULT NULL COMMENT '持续时间',
  `hide_icon` tinyint(1) DEFAULT NULL COMMENT '是否隐藏图标',
  `due_date` datetime DEFAULT NULL COMMENT '到期时间',
  `assign_type` varchar(191) DEFAULT NULL COMMENT '审批类型',
  `assign_value` varchar(191) DEFAULT NULL COMMENT '审批类型值',
  `success` tinyint(1) DEFAULT NULL COMMENT '是否成功',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `id` (`id`) USING BTREE,
  KEY `idx_workflow_nodes_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of workflow_nodes
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for workflow_processes
-- ----------------------------
DROP TABLE IF EXISTS `workflow_processes`;
CREATE TABLE `workflow_processes` (
  `id` varchar(191) NOT NULL COMMENT '流程标识',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL COMMENT '流程名称',
  `category` varchar(191) DEFAULT NULL COMMENT '分类',
  `clazz` varchar(191) DEFAULT NULL COMMENT '类型',
  `label` varchar(191) DEFAULT NULL COMMENT '流程标题',
  `hide_icon` tinyint(1) DEFAULT NULL COMMENT '是否隐藏图标',
  `description` varchar(191) DEFAULT NULL COMMENT '详细介绍',
  `view` varchar(191) DEFAULT NULL COMMENT '前端视图文件',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `id` (`id`) USING BTREE,
  KEY `idx_workflow_processes_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of workflow_processes
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for workflow_start_points
-- ----------------------------
DROP TABLE IF EXISTS `workflow_start_points`;
CREATE TABLE `workflow_start_points` (
  `workflow_edge_id` varchar(191) DEFAULT NULL,
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `x` double DEFAULT NULL,
  `y` double DEFAULT NULL,
  `index` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_workflow_start_points_deleted_at` (`deleted_at`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of workflow_start_points
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- View structure for authority_menu
-- ----------------------------
DROP VIEW IF EXISTS `authority_menu`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `authority_menu` AS select `sys_base_menus`.`id` AS `id`,`sys_base_menus`.`created_at` AS `created_at`,`sys_base_menus`.`updated_at` AS `updated_at`,`sys_base_menus`.`deleted_at` AS `deleted_at`,`sys_base_menus`.`menu_level` AS `menu_level`,`sys_base_menus`.`parent_id` AS `parent_id`,`sys_base_menus`.`path` AS `path`,`sys_base_menus`.`name` AS `name`,`sys_base_menus`.`hidden` AS `hidden`,`sys_base_menus`.`component` AS `component`,`sys_base_menus`.`title` AS `title`,`sys_base_menus`.`icon` AS `icon`,`sys_base_menus`.`nick_name` AS `nick_name`,`sys_base_menus`.`sort` AS `sort`,`sys_authority_menus`.`sys_authority_authority_id` AS `authority_id`,`sys_authority_menus`.`sys_base_menu_id` AS `menu_id`,`sys_base_menus`.`keep_alive` AS `keep_alive`,`sys_base_menus`.`default_menu` AS `default_menu` from (`sys_authority_menus` join `sys_base_menus` on(`sys_authority_menus`.`sys_base_menu_id` = `sys_base_menus`.`id`));

-- ----------------------------
-- Triggers structure for table smart_storage_cabinet_product
-- ----------------------------
DROP TRIGGER IF EXISTS `insert_weight`;
delimiter ;;
CREATE TRIGGER `insert_weight` AFTER INSERT ON `smart_storage_cabinet_product` FOR EACH ROW UPDATE smart_storage_product p SET product_number=(SELECT sum(product_number) FROM smart_storage_cabinet_product   WHERE product_id=NEW.product_id AND deleted_at is null) WHERE p.product_id=NEW.product_id
;
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table smart_storage_cabinet_product
-- ----------------------------
DROP TRIGGER IF EXISTS `update_weight`;
delimiter ;;
CREATE TRIGGER `update_weight` AFTER UPDATE ON `smart_storage_cabinet_product` FOR EACH ROW UPDATE smart_storage_product p SET product_number=(SELECT sum(product_number) FROM smart_storage_cabinet_product   WHERE product_id=NEW.product_id AND deleted_at is null) WHERE p.product_id=NEW.product_id
;
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table smart_storage_cabinet_product
-- ----------------------------
DROP TRIGGER IF EXISTS `delete_weight`;
delimiter ;;
CREATE TRIGGER `delete_weight` AFTER DELETE ON `smart_storage_cabinet_product` FOR EACH ROW UPDATE smart_storage_product p SET product_number=(SELECT sum(product_number) FROM smart_storage_cabinet_product   WHERE product_id=OLD.product_id AND deleted_at is null) WHERE p.product_id=OLD.product_id
;
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
