import service from '@/utils/request'

// @Tags BankOperationLogs
// @Summary 创建BankOperationLogs
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.BankOperationLogs true "创建BankOperationLogs"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /bankOperationLogs/createBankOperationLogs [post]
export const createBankOperationLogs = (data) => {
     return service({
         url: "/bankOperationLogs/createBankOperationLogs",
         method: 'post',
         data
     })
 }


// @Tags BankOperationLogs
// @Summary 删除BankOperationLogs
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.BankOperationLogs true "删除BankOperationLogs"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /bankOperationLogs/deleteBankOperationLogs [delete]
 export const deleteBankOperationLogs = (data) => {
     return service({
         url: "/bankOperationLogs/deleteBankOperationLogs",
         method: 'delete',
         data
     })
 }

// @Tags BankOperationLogs
// @Summary 删除BankOperationLogs
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.IdsReq true "批量删除BankOperationLogs"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /bankOperationLogs/deleteBankOperationLogs [delete]
 export const deleteBankOperationLogsByIds = (data) => {
     return service({
         url: "/bankOperationLogs/deleteBankOperationLogsByIds",
         method: 'delete',
         data
     })
 }

// @Tags BankOperationLogs
// @Summary 更新BankOperationLogs
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.BankOperationLogs true "更新BankOperationLogs"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"更新成功"}"
// @Router /bankOperationLogs/updateBankOperationLogs [put]
 export const updateBankOperationLogs = (data) => {
     return service({
         url: "/bankOperationLogs/updateBankOperationLogs",
         method: 'put',
         data
     })
 }


// @Tags BankOperationLogs
// @Summary 用id查询BankOperationLogs
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.BankOperationLogs true "用id查询BankOperationLogs"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"查询成功"}"
// @Router /bankOperationLogs/findBankOperationLogs [get]
 export const findBankOperationLogs = (params) => {
     return service({
         url: "/bankOperationLogs/findBankOperationLogs",
         method: 'get',
         params
     })
 }


// @Tags BankOperationLogs
// @Summary 分页获取BankOperationLogs列表
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.PageInfo true "分页获取BankOperationLogs列表"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /bankOperationLogs/getBankOperationLogsList [get]
 export const getBankOperationLogsList = (params) => {
     return service({
         url: "/bankOperationLogs/getBankOperationLogsList",
         method: 'get',
         params
     })
 }