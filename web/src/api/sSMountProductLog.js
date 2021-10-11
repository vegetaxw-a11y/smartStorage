import service from '@/utils/request'

// @Tags SSMountProductLog
// @Summary 创建SSMountProductLog
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SSMountProductLog true "创建SSMountProductLog"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /sSMountProductLog/createSSMountProductLog [post]
export const createSSMountProductLog = (data) => {
     return service({
         url: "/sSMountProductLog/createSSMountProductLog",
         method: 'post',
         data
     })
 }


// @Tags SSMountProductLog
// @Summary 删除SSMountProductLog
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SSMountProductLog true "删除SSMountProductLog"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /sSMountProductLog/deleteSSMountProductLog [delete]
 export const deleteSSMountProductLog = (data) => {
     return service({
         url: "/sSMountProductLog/deleteSSMountProductLog",
         method: 'delete',
         data
     })
 }

// @Tags SSMountProductLog
// @Summary 删除SSMountProductLog
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.IdsReq true "批量删除SSMountProductLog"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /sSMountProductLog/deleteSSMountProductLog [delete]
 export const deleteSSMountProductLogByIds = (data) => {
     return service({
         url: "/sSMountProductLog/deleteSSMountProductLogByIds",
         method: 'delete',
         data
     })
 }

// @Tags SSMountProductLog
// @Summary 更新SSMountProductLog
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SSMountProductLog true "更新SSMountProductLog"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"更新成功"}"
// @Router /sSMountProductLog/updateSSMountProductLog [put]
 export const updateSSMountProductLog = (data) => {
     return service({
         url: "/sSMountProductLog/updateSSMountProductLog",
         method: 'put',
         data
     })
 }


// @Tags SSMountProductLog
// @Summary 用id查询SSMountProductLog
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SSMountProductLog true "用id查询SSMountProductLog"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"查询成功"}"
// @Router /sSMountProductLog/findSSMountProductLog [get]
 export const findSSMountProductLog = (params) => {
     return service({
         url: "/sSMountProductLog/findSSMountProductLog",
         method: 'get',
         params
     })
 }


// @Tags SSMountProductLog
// @Summary 分页获取SSMountProductLog列表
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.PageInfo true "分页获取SSMountProductLog列表"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /sSMountProductLog/getSSMountProductLogList [get]
 export const getSSMountProductLogList = (params) => {
     return service({
         url: "/sSMountProductLog/getSSMountProductLogList",
         method: 'get',
         params
     })
 }