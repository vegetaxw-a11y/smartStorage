package request

import "gin-vue-admin/model"

type SmartStorageOrderSearch struct {
	model.SmartStorageOrder
	PageInfo
}

type SmartStorageOrderListReq struct {
	UserId                int                       `json:"userId" form:"UserId"`
	SmartStorageOrderList []model.SmartStorageOrder `json:"fdata" form:"fdata"`
}
