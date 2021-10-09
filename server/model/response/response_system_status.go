package response

import "gin-vue-admin/model"

type SmartStorageSystemStatusRes struct {
	model.SmartStorageSystemStatus
	Comments2     string `json:"comments2" form:"comments2" `
}