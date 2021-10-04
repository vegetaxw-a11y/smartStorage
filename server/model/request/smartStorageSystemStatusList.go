package request

import "gin-vue-admin/model"

type SmartStorageSystemStatusListSearch struct{
    model.SmartStorageSystemStatusList
    PageInfo
}