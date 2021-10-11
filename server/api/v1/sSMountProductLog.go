package v1

import (
	"fmt"
	"gin-vue-admin/global/response"
	"gin-vue-admin/model"
	"gin-vue-admin/model/request"
	resp "gin-vue-admin/model/response"
	"gin-vue-admin/service"
	"github.com/gin-gonic/gin"
)

// @Tags SSMountProductLog
// @Summary 创建SSMountProductLog
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SSMountProductLog true "创建SSMountProductLog"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /sSMountProductLog/createSSMountProductLog [post]
func CreateSSMountProductLog(c *gin.Context) {
	var sSMountProductLog model.SSMountProductLog
	_ = c.ShouldBindJSON(&sSMountProductLog)
	err := service.CreateSSMountProductLog(sSMountProductLog)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("创建失败，%v", err), c)
	} else {
		response.OkWithMessage("创建成功", c)
	}
}

// @Tags SSMountProductLog
// @Summary 删除SSMountProductLog
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SSMountProductLog true "删除SSMountProductLog"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /sSMountProductLog/deleteSSMountProductLog [delete]
func DeleteSSMountProductLog(c *gin.Context) {
	var sSMountProductLog model.SSMountProductLog
	_ = c.ShouldBindJSON(&sSMountProductLog)
	err := service.DeleteSSMountProductLog(sSMountProductLog)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("删除失败，%v", err), c)
	} else {
		response.OkWithMessage("删除成功", c)
	}
}

// @Tags SSMountProductLog
// @Summary 批量删除SSMountProductLog
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.IdsReq true "批量删除SSMountProductLog"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /sSMountProductLog/deleteSSMountProductLogByIds [delete]
func DeleteSSMountProductLogByIds(c *gin.Context) {
	var IDS request.IdsReq
    _ = c.ShouldBindJSON(&IDS)
	err := service.DeleteSSMountProductLogByIds(IDS)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("删除失败，%v", err), c)
	} else {
		response.OkWithMessage("删除成功", c)
	}
}

// @Tags SSMountProductLog
// @Summary 更新SSMountProductLog
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SSMountProductLog true "更新SSMountProductLog"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"更新成功"}"
// @Router /sSMountProductLog/updateSSMountProductLog [put]
func UpdateSSMountProductLog(c *gin.Context) {
	var sSMountProductLog model.SSMountProductLog
	_ = c.ShouldBindJSON(&sSMountProductLog)
	err := service.UpdateSSMountProductLog(&sSMountProductLog)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("更新失败，%v", err), c)
	} else {
		response.OkWithMessage("更新成功", c)
	}
}

// @Tags SSMountProductLog
// @Summary 用id查询SSMountProductLog
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SSMountProductLog true "用id查询SSMountProductLog"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"查询成功"}"
// @Router /sSMountProductLog/findSSMountProductLog [get]
func FindSSMountProductLog(c *gin.Context) {
	var sSMountProductLog model.SSMountProductLog
	_ = c.ShouldBindQuery(&sSMountProductLog)
	err, resSMountProductLog := service.GetSSMountProductLog(sSMountProductLog.ID)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("查询失败，%v", err), c)
	} else {
		response.OkWithData(gin.H{"resSMountProductLog": resSMountProductLog}, c)
	}
}

// @Tags SSMountProductLog
// @Summary 分页获取SSMountProductLog列表
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.SSMountProductLogSearch true "分页获取SSMountProductLog列表"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /sSMountProductLog/getSSMountProductLogList [get]
func GetSSMountProductLogList(c *gin.Context) {
	var pageInfo request.SSMountProductLogSearch
	_ = c.ShouldBindQuery(&pageInfo)
	err, list, total := service.GetSSMountProductLogInfoList(pageInfo)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("获取数据失败，%v", err), c)
	} else {
		response.OkWithData(resp.PageResult{
			List:     list,
			Total:    total,
			Page:     pageInfo.Page,
			PageSize: pageInfo.PageSize,
		}, c)
	}
}
