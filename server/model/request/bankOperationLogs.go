package request

import "gin-vue-admin/model"

type BankOperationLogsSearch struct{
    model.BankOperationLogs
    PageInfo
}