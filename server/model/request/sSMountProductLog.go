package request

import "gin-vue-admin/model"

type SSMountProductLogSearch struct{
    model.SSMountProductLog
    PageInfo
}