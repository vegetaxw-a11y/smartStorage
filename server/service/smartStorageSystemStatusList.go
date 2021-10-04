package service

import (
	"gin-vue-admin/global"
	"gin-vue-admin/model"
	"gin-vue-admin/model/request"
)

// @title    CreateSmartStorageSystemStatusList
// @description   create a SmartStorageSystemStatusList
// @param     ssssl               model.SmartStorageSystemStatusList
// @auth                     （2020/04/05  20:22）
// @return    err             error

func CreateSmartStorageSystemStatusList(ssssl model.SmartStorageSystemStatusList) (err error) {
	err = global.GVA_DB.Create(&ssssl).Error
	return err
}

// @title    DeleteSmartStorageSystemStatusList
// @description   delete a SmartStorageSystemStatusList
// @auth                     （2020/04/05  20:22）
// @param     ssssl               model.SmartStorageSystemStatusList
// @return                    error

func DeleteSmartStorageSystemStatusList(ssssl model.SmartStorageSystemStatusList) (err error) {
	err = global.GVA_DB.Delete(ssssl).Error
	return err
}

// @title    DeleteSmartStorageSystemStatusListByIds
// @description   delete SmartStorageSystemStatusLists
// @auth                     （2020/04/05  20:22）
// @param     ssssl               model.SmartStorageSystemStatusList
// @return                    error

func DeleteSmartStorageSystemStatusListByIds(ids request.IdsReq) (err error) {
	err = global.GVA_DB.Delete(&[]model.SmartStorageSystemStatusList{}, "id in (?)", ids.Ids).Error
	return err
}

// @title    UpdateSmartStorageSystemStatusList
// @description   update a SmartStorageSystemStatusList
// @param     ssssl          *model.SmartStorageSystemStatusList
// @auth                     （2020/04/05  20:22）
// @return                    error

func UpdateSmartStorageSystemStatusList(ssssl *model.SmartStorageSystemStatusList) (err error) {
	err = global.GVA_DB.Save(ssssl).Error
	return err
}

// @title    GetSmartStorageSystemStatusList
// @description   get the info of a SmartStorageSystemStatusList
// @auth                     （2020/04/05  20:22）
// @param     id              uint
// @return                    error
// @return    SmartStorageSystemStatusList        SmartStorageSystemStatusList

func GetSmartStorageSystemStatusList(id uint) (err error, ssssl model.SmartStorageSystemStatusList) {
	err = global.GVA_DB.Where("id = ?", id).First(&ssssl).Error
	return
}
func GetSmartStorageSystemStatusListBysId(sId uint) (err error, ssssl model.SmartStorageSystemStatusList) {
	err = global.GVA_DB.Where("system_status = ?", sId).First(&ssssl).Error
	return
}

// @title    GetSmartStorageSystemStatusListInfoList
// @description   get SmartStorageSystemStatusList list by pagination, 分页获取用户列表
// @auth                     （2020/04/05  20:22）
// @param     info            PageInfo
// @return                    error

func GetSmartStorageSystemStatusListInfoList(info request.SmartStorageSystemStatusListSearch) (err error, list interface{}, total int) {
	limit := info.PageSize
	offset := info.PageSize * (info.Page - 1)
	// 创建db
	db := global.GVA_DB.Model(&model.SmartStorageSystemStatusList{})
	var ssssls []model.SmartStorageSystemStatusList
	// 如果有条件搜索 下方会自动创建搜索语句
	err = db.Count(&total).Error
	err = db.Limit(limit).Offset(offset).Find(&ssssls).Error
	return err, ssssls, total
}
