package response

import "gin-vue-admin/model"

type ResCurrentOrder struct {
	model.SmartStorageCurrentOrder
	userName string `json:"userName" form:"userName" `
}
