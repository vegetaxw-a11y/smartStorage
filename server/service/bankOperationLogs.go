package service

import (
	"gin-vue-admin/global"
	"gin-vue-admin/model"
	"gin-vue-admin/model/request"
)

// @title    CreateBankOperationLogs
// @description   create a BankOperationLogs
// @param     bankOperationLogs               model.BankOperationLogs
// @auth                     （2020/04/05  20:22）
// @return    err             error

func CreateBankOperationLogs(bankOperationLogs model.BankOperationLogs) (err error) {
	err = global.GVA_DB.Create(&bankOperationLogs).Error
	return err
}

func InsertLog(comments string) (err error) {
	var bankOperationLogs model.BankOperationLogs
	bankOperationLogs.Comments = comments
	err = CreateBankOperationLogs(bankOperationLogs)
	return err
}

// @title    DeleteBankOperationLogs
// @description   delete a BankOperationLogs
// @auth                     （2020/04/05  20:22）
// @param     bankOperationLogs               model.BankOperationLogs
// @return                    error

func DeleteBankOperationLogs(bankOperationLogs model.BankOperationLogs) (err error) {
	err = global.GVA_DB.Delete(bankOperationLogs).Error
	return err
}

// @title    DeleteBankOperationLogsByIds
// @description   delete BankOperationLogss
// @auth                     （2020/04/05  20:22）
// @param     bankOperationLogs               model.BankOperationLogs
// @return                    error

func DeleteBankOperationLogsByIds(ids request.IdsReq) (err error) {
	err = global.GVA_DB.Delete(&[]model.BankOperationLogs{}, "id in (?)", ids.Ids).Error
	return err
}

// @title    UpdateBankOperationLogs
// @description   update a BankOperationLogs
// @param     bankOperationLogs          *model.BankOperationLogs
// @auth                     （2020/04/05  20:22）
// @return                    error

func UpdateBankOperationLogs(bankOperationLogs *model.BankOperationLogs) (err error) {
	err = global.GVA_DB.Save(bankOperationLogs).Error
	return err
}

// @title    GetBankOperationLogs
// @description   get the info of a BankOperationLogs
// @auth                     （2020/04/05  20:22）
// @param     id              uint
// @return                    error
// @return    BankOperationLogs        BankOperationLogs

func GetBankOperationLogs(id uint) (err error, bankOperationLogs model.BankOperationLogs) {
	err = global.GVA_DB.Where("id = ?", id).First(&bankOperationLogs).Error
	return
}

// @title    GetBankOperationLogsInfoList
// @description   get BankOperationLogs list by pagination, 分页获取用户列表
// @auth                     （2020/04/05  20:22）
// @param     info            PageInfo
// @return                    error

func GetBankOperationLogsInfoList(info request.BankOperationLogsSearch) (err error, list interface{}, total int) {
	limit := info.PageSize
	offset := info.PageSize * (info.Page - 1)
	// 创建db
	db := global.GVA_DB.Model(&model.BankOperationLogs{})
	var bankOperationLogss []model.BankOperationLogs
	// 如果有条件搜索 下方会自动创建搜索语句
	err = db.Count(&total).Error
	err = db.Limit(limit).Offset(offset).Find(&bankOperationLogss).Error
	return err, bankOperationLogss, total
}
