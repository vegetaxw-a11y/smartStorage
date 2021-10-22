package response

import "gin-vue-admin/model"

type SmartStorageProductResponse struct {
	model.SmartStorageProduct
	OrderedNumber string `json:"orderedNumber" form:"orderedNumber" `
}

type Totalnum struct {
	Total int
}
