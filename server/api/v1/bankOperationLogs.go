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

// @Tags BankOperationLogs
// @Summary 创建BankOperationLogs
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.BankOperationLogs true "创建BankOperationLogs"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /bankOperationLogs/createBankOperationLogs [post]
func CreateBankOperationLogs(c *gin.Context) {
	var bankOperationLogs model.BankOperationLogs
	_ = c.ShouldBindJSON(&bankOperationLogs)
	// bankOperationLogs.Comments = "11"
	err := service.CreateBankOperationLogs(bankOperationLogs)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("创建失败，%v", err), c)
	} else {
		response.OkWithMessage("创建成功", c)
	}
}

// @Tags BankOperationLogs
// @Summary 删除BankOperationLogs
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.BankOperationLogs true "删除BankOperationLogs"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /bankOperationLogs/deleteBankOperationLogs [delete]
func DeleteBankOperationLogs(c *gin.Context) {
	var bankOperationLogs model.BankOperationLogs
	_ = c.ShouldBindJSON(&bankOperationLogs)
	err := service.DeleteBankOperationLogs(bankOperationLogs)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("删除失败，%v", err), c)
	} else {
		response.OkWithMessage("删除成功", c)
	}
}

// @Tags BankOperationLogs
// @Summary 批量删除BankOperationLogs
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.IdsReq true "批量删除BankOperationLogs"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /bankOperationLogs/deleteBankOperationLogsByIds [delete]
func DeleteBankOperationLogsByIds(c *gin.Context) {
	var IDS request.IdsReq
	_ = c.ShouldBindJSON(&IDS)
	err := service.DeleteBankOperationLogsByIds(IDS)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("删除失败，%v", err), c)
	} else {
		response.OkWithMessage("删除成功", c)
	}
}

// @Tags BankOperationLogs
// @Summary 更新BankOperationLogs
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.BankOperationLogs true "更新BankOperationLogs"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"更新成功"}"
// @Router /bankOperationLogs/updateBankOperationLogs [put]
func UpdateBankOperationLogs(c *gin.Context) {
	var bankOperationLogs model.BankOperationLogs
	_ = c.ShouldBindJSON(&bankOperationLogs)
	err := service.UpdateBankOperationLogs(&bankOperationLogs)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("更新失败，%v", err), c)
	} else {
		response.OkWithMessage("更新成功", c)
	}
}

// @Tags BankOperationLogs
// @Summary 用id查询BankOperationLogs
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.BankOperationLogs true "用id查询BankOperationLogs"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"查询成功"}"
// @Router /bankOperationLogs/findBankOperationLogs [get]
func FindBankOperationLogs(c *gin.Context) {
	var bankOperationLogs model.BankOperationLogs
	_ = c.ShouldBindQuery(&bankOperationLogs)
	err, rebankOperationLogs := service.GetBankOperationLogs(bankOperationLogs.ID)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("查询失败，%v", err), c)
	} else {
		response.OkWithData(gin.H{"rebankOperationLogs": rebankOperationLogs}, c)
	}
}

// @Tags BankOperationLogs
// @Summary 分页获取BankOperationLogs列表
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.BankOperationLogsSearch true "分页获取BankOperationLogs列表"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /bankOperationLogs/getBankOperationLogsList [get]
func GetBankOperationLogsList(c *gin.Context) {
	var pageInfo request.BankOperationLogsSearch
	_ = c.ShouldBindQuery(&pageInfo)
	err, list, total := service.GetBankOperationLogsInfoList(pageInfo)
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
