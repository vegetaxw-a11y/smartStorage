package service

import (
	"gin-vue-admin/global"
	"gin-vue-admin/model"
	"gin-vue-admin/model/request"
)

// @title    CreateSSMountProductLog
// @description   create a SSMountProductLog
// @param     sSMountProductLog               model.SSMountProductLog
// @auth                     （2020/04/05  20:22）
// @return    err             error

func CreateSSMountProductLog(sSMountProductLog model.SSMountProductLog) (err error) {
	err = global.GVA_DB.Create(&sSMountProductLog).Error
	return err
}

// @title    DeleteSSMountProductLog
// @description   delete a SSMountProductLog
// @auth                     （2020/04/05  20:22）
// @param     sSMountProductLog               model.SSMountProductLog
// @return                    error

func DeleteSSMountProductLog(sSMountProductLog model.SSMountProductLog) (err error) {
	err = global.GVA_DB.Delete(sSMountProductLog).Error
	return err
}

// @title    DeleteSSMountProductLogByIds
// @description   delete SSMountProductLogs
// @auth                     （2020/04/05  20:22）
// @param     sSMountProductLog               model.SSMountProductLog
// @return                    error

func DeleteSSMountProductLogByIds(ids request.IdsReq) (err error) {
	err = global.GVA_DB.Delete(&[]model.SSMountProductLog{}, "id in (?)", ids.Ids).Error
	return err
}

// @title    UpdateSSMountProductLog
// @description   update a SSMountProductLog
// @param     sSMountProductLog          *model.SSMountProductLog
// @auth                     （2020/04/05  20:22）
// @return                    error

func UpdateSSMountProductLog(sSMountProductLog *model.SSMountProductLog) (err error) {
	err = global.GVA_DB.Save(sSMountProductLog).Error
	return err
}

// @title    GetSSMountProductLog
// @description   get the info of a SSMountProductLog
// @auth                     （2020/04/05  20:22）
// @param     id              uint
// @return                    error
// @return    SSMountProductLog        SSMountProductLog

func GetSSMountProductLog(id uint) (err error, sSMountProductLog model.SSMountProductLog) {
	err = global.GVA_DB.Where("id = ?", id).First(&sSMountProductLog).Error
	return
}

// @title    GetSSMountProductLogInfoList
// @description   get SSMountProductLog list by pagination, 分页获取用户列表
// @auth                     （2020/04/05  20:22）
// @param     info            PageInfo
// @return                    error

func GetSSMountProductLogInfoList(info request.SSMountProductLogSearch) (err error, list interface{}, total int) {
	limit := info.PageSize
	offset := info.PageSize * (info.Page - 1)
	// 创建db
	db := global.GVA_DB.Model(&model.SSMountProductLog{})
	var sSMountProductLogs []model.SSMountProductLog
	// 如果有条件搜索 下方会自动创建搜索语句
	err = db.Count(&total).Error
	err = db.Limit(limit).Offset(offset).Find(&sSMountProductLogs).Error
	return err, sSMountProductLogs, total
}

func GetTaizhang() (err error, sSMountProductLogs []model.SSMountProductLog) {

	db := global.GVA_DB.Model(&model.SSMountProductLog{})

	err = db.Order("created_at").Find(&sSMountProductLogs).Error
	return err, sSMountProductLogs
}
