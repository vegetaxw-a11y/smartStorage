package service

import (
	"errors"
	"gin-vue-admin/global"
	"gin-vue-admin/model"
	"gin-vue-admin/model/request"
	"strconv"
	"time"

	"github.com/jinzhu/gorm"
)

// @title    CreateSmartStorageOrder
// @description   create a SmartStorageOrder
// @param     smartStorageOrder               model.SmartStorageOrder
// @auth                     （2020/04/05  20:22）
// @return    err             error

func CreateSmartStorageOrder(smartStorageOrderListReq request.SmartStorageOrderListReq, userId int) (err error) {

	var smartStorageOrder model.SmartStorageOrder
	//errcheck := global.GVA_DB.Where("user_id = ?", userId).Not("order_status", "10").First(&smartStorageOrder).Error
	timeUnixNano := strconv.FormatInt(time.Now().UnixNano(), 10) //单位纳秒
	if global.GVA_DB.Where("user_id = ?", userId).Not("order_status", "10").First(&smartStorageOrder).RecordNotFound() {
		canOrder := true
		for _, sso := range smartStorageOrderListReq.SmartStorageOrderList {

			_, ssp := GetSmartStorageProductByProductId(sso.ProductId)
			_, bssps := GetBookedSmartStorageOrderByProductId(sso.ProductId)
			total_bssp := 0
			for _, bssp := range bssps {
				total_bssp += bssp.OrderNumber
			}
			if sso.OrderNumber+total_bssp > ssp.ProductNumber {
				canOrder = false
				break
			}
		}
		if canOrder {
			for _, sso := range smartStorageOrderListReq.SmartStorageOrderList {
				sso.UserId = userId
				sso.OrderId = timeUnixNano
				sso.OrderStatus = -1
				err = global.GVA_DB.Create(&sso).Error
				if err != nil {
					break
				}
			}
		} else {
			return errors.New("库存货物不足，请联系管理员补货")
		}

	} else {

		return errors.New("还有未完成的订单")
	}

	return err
}

// @title    DeleteSmartStorageOrder
// @description   delete a SmartStorageOrder
// @auth                     （2020/04/05  20:22）
// @param     smartStorageOrder               model.SmartStorageOrder
// @return                    error

func DeleteSmartStorageOrder(smartStorageOrder model.SmartStorageOrder) (err error) {
	if smartStorageOrder.OrderStatus == 888 {
		err = global.GVA_DB.Unscoped().Delete(&[]model.SmartStorageOrder{}, "order_id = ?", smartStorageOrder.OrderId).Error
	} else {
		err = global.GVA_DB.Unscoped().Delete(smartStorageOrder).Error
	}
	return err
}

// @title    DeleteSmartStorageOrderByIds
// @description   delete SmartStorageOrders
// @auth                     （2020/04/05  20:22）
// @param     smartStorageOrder               model.SmartStorageOrder
// @return                    error

func DeleteSmartStorageOrderByIds(ids request.IdsReq) (err error) {
	err = global.GVA_DB.Unscoped().Delete(&[]model.SmartStorageOrder{}, "id in (?)", ids.Ids).Error
	return err
}

// @title    UpdateSmartStorageOrder
// @description   update a SmartStorageOrder
// @param     smartStorageOrder          *model.SmartStorageOrder
// @auth                     （2020/04/05  20:22）
// @return                    error

func UpdateSmartStorageOrder(smartStorageOrder *model.SmartStorageOrder) (err error) {
	err = global.GVA_DB.Save(smartStorageOrder).Error
	return err
}
func UpdateSmartStorageOrderStatus(smartStorageOrder *model.SmartStorageOrder, userId int) (err error) {
	var parent_id string
	var authority_id string
	var order_status int
	global.GVA_DB.Raw("SELECT authority_id FROM sys_users WHERE id=?", userId).Row().Scan(&authority_id)
	global.GVA_DB.Raw("SELECT parent_id FROM sys_authorities WHERE authority_id=?", authority_id).Row().Scan(&parent_id)
	global.GVA_DB.Raw("SELECT order_status FROM smart_storage_order WHERE id=?", smartStorageOrder.ID).Row().Scan(&order_status)

	if parent_id != "0" {
		smartStorageOrder.OrderStatus = 1
		global.GVA_DB.Raw("SELECT order_status FROM smart_storage_order WHERE id=?", smartStorageOrder.ID).Row().Scan(&order_status)
		if order_status == 1 {
			err = errors.New("不是您的审批步骤")
			return err
		}
	} else {
		global.GVA_DB.Raw("SELECT order_status FROM smart_storage_order WHERE id=?", smartStorageOrder.ID).Row().Scan(&order_status)
		if order_status == -1 {
			err = errors.New("不是您的审批步骤")
			return err
		}
	}
	err = global.GVA_DB.Model(smartStorageOrder).Exec("UPDATE `smart_storage_order` SET `order_status` = ?, `updated_at` = ? WHERE `smart_storage_order`.`deleted_at` IS NULL AND `smart_storage_order`.`id` = ?", smartStorageOrder.OrderStatus, time.Now(), smartStorageOrder.ID).Error
	return err
}
func UpdateSmartStorageOrderNumber(smartStorageOrder *model.SmartStorageOrder) (err error) {
	err = global.GVA_DB.Model(smartStorageOrder).Exec("UPDATE `smart_storage_order` SET `order_number`=?, `updated_at` = ? WHERE `smart_storage_order`.`deleted_at` IS NULL AND `smart_storage_order`.`id` = ?", smartStorageOrder.OrderNumber, time.Now(), smartStorageOrder.ID).Error
	return err
}

// @title    GetSmartStorageOrder
// @description   get the info of a SmartStorageOrder
// @auth                     （2020/04/05  20:22）
// @param     id              uint
// @return                    error
// @return    SmartStorageOrder        SmartStorageOrder

func GetSmartStorageOrder(id uint) (err error, smartStorageOrder model.SmartStorageOrder) {
	err = global.GVA_DB.Where("id = ?", id).First(&smartStorageOrder).Error
	return
}
func GetGroupUsers(userId int) (err error, userList []model.SysUser) {
	var authority_id string
	global.GVA_DB.Raw("SELECT authority_id FROM sys_users WHERE id=?", userId).Row().Scan(&authority_id)
	err = global.GVA_DB.Where("authority_id = ?", authority_id).Find(&userList).Error
	return
}
func GetPermitSmartStorageOrderByUserId(userId uint) (err error, smartStorageOrder model.SmartStorageOrder) {
	err = global.GVA_DB.Where("user_id = ? AND order_status = 0", userId).First(&smartStorageOrder).Error
	return
}
func GetSmartStorageOrderList(id uint) (err error, smartStorageOrders []model.SmartStorageOrder) {
	err = global.GVA_DB.Where("id = ?", id).Find(&smartStorageOrders).Error
	return
}
func GetSmartStorageOrderListByUserIdStatus(userId uint, status int) (err error, smartStorageOrders []model.SmartStorageOrder) {
	err = global.GVA_DB.Where("user_id = ? AND order_status= ? ", userId, status).Find(&smartStorageOrders).Error
	return
}
func GetSmartStoragesOrderByOrderID(orderId string) (err error, smartStorageOrders []model.SmartStorageOrder) {
	err = global.GVA_DB.Where("order_id = ? ", orderId).Find(&smartStorageOrders).Error
	return
}
func GetSmartStorageOrderByOrderIDProductId(orderId string, productID string) (err error, smartStorageOrder model.SmartStorageOrder) {
	err = global.GVA_DB.Where("order_id = ? AND product_id = ?", orderId, productID).Find(&smartStorageOrder).Error
	return
}
func GetBookedSmartStorageOrderByProductId(productID string) (err error, smartStorageOrder []model.SmartStorageOrder) {
	err = global.GVA_DB.Where("order_status != 10 AND product_id = ?", productID).Find(&smartStorageOrder).Error
	return
}

// @title    GetSmartStorageOrderInfoList
// @description   get SmartStorageOrder list by pagination, 分页获取用户列表
// @auth                     （2020/04/05  20:22）
// @param     info            PageInfo
// @return                    error

func GetSmartStorageOrderInfoById(info request.SmartStorageOrderSearch, userid int) (err error, list interface{}, total int) {
	var authority_id string

	type User_list struct {
		ID int
	}
	var user_list []User_list
	limit := info.PageSize
	offset := info.PageSize * (info.Page - 1)
	var smartStorageOrders []model.SmartStorageOrder
	global.GVA_DB.Raw("SELECT authority_id FROM sys_users WHERE id=?", userid).Row().Scan(&authority_id)
	global.GVA_DB.Raw("SELECT id FROM sys_users WHERE authority_id=?", authority_id).Scan(&user_list)
	var u_list []int
	for _, v := range user_list {
		u_list = append(u_list, v.ID)
	}
	db := global.GVA_DB.Where("user_id IN (?) AND order_status != ?", u_list, "10").Order("id desc, order_status").Model(&model.SmartStorageOrder{})
	// 创建db
	//db = global.GVA_DB.Model(&smartStorageOrders).Related(&SmartStorageOrder.SmartStorageProduct, "SmartStorageProduct")

	// 如果有条件搜索 下方会自动创建搜索语句
	err = db.Count(&total).Error
	err = db.Limit(limit).Offset(offset).Find(&smartStorageOrders).Error
	for index, _ := range smartStorageOrders {
		global.GVA_DB.Model(&smartStorageOrders[index]).Related(&smartStorageOrders[index].SmartStorageProduct, "SmartStorageProduct")
		global.GVA_DB.Model(&smartStorageOrders[index]).Select("nick_name").Related(&smartStorageOrders[index].SysUser, "SysUser")
	}
	return err, smartStorageOrders, total
}
func GetAllOrderList(info request.SmartStorageOrderSearch, userId int) (err error, list interface{}, total int) {
	var authority_id string
	var parent_id string
	type User_list struct {
		ID int
	}
	var user_list []User_list

	global.GVA_DB.Raw("SELECT authority_id FROM sys_users WHERE id=?", userId).Row().Scan(&authority_id)
	global.GVA_DB.Raw("SELECT parent_id FROM sys_authorities WHERE authority_id=?", authority_id).Row().Scan(&parent_id)
	limit := info.PageSize
	offset := info.PageSize * (info.Page - 1)
	var smartStorageOrders []model.SmartStorageOrder
	var db *gorm.DB
	if parent_id != "0" {
		global.GVA_DB.Raw("SELECT id FROM sys_users WHERE authority_id=?", parent_id).Scan(&user_list)
		var u_list []int
		for _, v := range user_list {
			u_list = append(u_list, v.ID)
		}
		db = global.GVA_DB.Where("user_id in (?) ", u_list).Order(" order_status,order_id desc,id").Model(&model.SmartStorageOrder{})
	} else if userId != 1 {

		db = global.GVA_DB.Order(" locate(order_status,'1,-1,0,10'),order_id desc,id").Model(&model.SmartStorageOrder{})
	} else {

		db = global.GVA_DB.Order(" order_status,order_id desc,id").Model(&model.SmartStorageOrder{})
	}
	// 创建db
	// db = global.GVA_DB.Model(&smartStorageOrders).Related(&SmartStorageOrder.SmartStorageProduct, "SmartStorageProduct")

	// 如果有条件搜索 下方会自动创建搜索语句
	err = db.Count(&total).Error
	err = db.Limit(limit).Offset(offset).Find(&smartStorageOrders).Error

	for index, _ := range smartStorageOrders {
		global.GVA_DB.Model(&smartStorageOrders[index]).Related(&smartStorageOrders[index].SmartStorageProduct, "SmartStorageProduct")
		global.GVA_DB.Model(&smartStorageOrders[index]).Select("nick_name").Related(&smartStorageOrders[index].SysUser, "SysUser")
	}
	return err, smartStorageOrders, total
}
func GetAllPermitOrder() (err error, smartStorageOrders []model.SmartStorageOrder) {
	db := global.GVA_DB.Where("order_status = 0").Order(" order_id desc,id").Model(&model.SmartStorageOrder{})
	for index, _ := range smartStorageOrders {
		global.GVA_DB.Model(&smartStorageOrders[index]).Related(&smartStorageOrders[index].SmartStorageProduct, "SmartStorageProduct")
		global.GVA_DB.Model(&smartStorageOrders[index]).Select("nick_name").Related(&smartStorageOrders[index].SysUser, "SysUser")
	}
	err = db.Find(&smartStorageOrders).Error
	return err, smartStorageOrders
}
func GetMyOrderList(info request.SmartStorageOrderSearch, userid int) (err error, list interface{}, total int) {
	limit := info.PageSize
	offset := info.PageSize * (info.Page - 1)
	var smartStorageOrders []model.SmartStorageOrder
	db := global.GVA_DB.Where("user_id = ?", userid).Order(" order_status,order_id desc,id").Model(&model.SmartStorageOrder{})
	// 创建db
	//db = global.GVA_DB.Model(&smartStorageOrders).Related(&SmartStorageOrder.SmartStorageProduct, "SmartStorageProduct")

	// 如果有条件搜索 下方会自动创建搜索语句
	err = db.Count(&total).Error
	err = db.Limit(limit).Offset(offset).Find(&smartStorageOrders).Error

	for index, _ := range smartStorageOrders {
		global.GVA_DB.Model(&smartStorageOrders[index]).Related(&smartStorageOrders[index].SmartStorageProduct, "SmartStorageProduct")
		global.GVA_DB.Model(&smartStorageOrders[index]).Select("nick_name").Related(&smartStorageOrders[index].SysUser, "SysUser")
	}
	return err, smartStorageOrders, total
}
