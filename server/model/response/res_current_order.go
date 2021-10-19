package response

import "gin-vue-admin/model"

type ResCurrentOrder struct {
	model.SmartStorageCurrentOrder
	NickName string `json:"nickName" form:"nickName" gorm:"column:nick_name;"`
}
