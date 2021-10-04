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

// @Tags SmartStorageSystemStatusList
// @Summary 创建SmartStorageSystemStatusList
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SmartStorageSystemStatusList true "创建SmartStorageSystemStatusList"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /ssssl/createSmartStorageSystemStatusList [post]
func CreateSmartStorageSystemStatusList(c *gin.Context) {
	var ssssl model.SmartStorageSystemStatusList
	_ = c.ShouldBindJSON(&ssssl)
	err := service.CreateSmartStorageSystemStatusList(ssssl)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("创建失败，%v", err), c)
	} else {
		response.OkWithMessage("创建成功", c)
	}
}

// @Tags SmartStorageSystemStatusList
// @Summary 删除SmartStorageSystemStatusList
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SmartStorageSystemStatusList true "删除SmartStorageSystemStatusList"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /ssssl/deleteSmartStorageSystemStatusList [delete]
func DeleteSmartStorageSystemStatusList(c *gin.Context) {
	var ssssl model.SmartStorageSystemStatusList
	_ = c.ShouldBindJSON(&ssssl)
	err := service.DeleteSmartStorageSystemStatusList(ssssl)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("删除失败，%v", err), c)
	} else {
		response.OkWithMessage("删除成功", c)
	}
}

// @Tags SmartStorageSystemStatusList
// @Summary 批量删除SmartStorageSystemStatusList
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.IdsReq true "批量删除SmartStorageSystemStatusList"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /ssssl/deleteSmartStorageSystemStatusListByIds [delete]
func DeleteSmartStorageSystemStatusListByIds(c *gin.Context) {
	var IDS request.IdsReq
	_ = c.ShouldBindJSON(&IDS)
	err := service.DeleteSmartStorageSystemStatusListByIds(IDS)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("删除失败，%v", err), c)
	} else {
		response.OkWithMessage("删除成功", c)
	}
}

// @Tags SmartStorageSystemStatusList
// @Summary 更新SmartStorageSystemStatusList
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SmartStorageSystemStatusList true "更新SmartStorageSystemStatusList"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"更新成功"}"
// @Router /ssssl/updateSmartStorageSystemStatusList [put]
func UpdateSmartStorageSystemStatusList(c *gin.Context) {
	var ssssl model.SmartStorageSystemStatusList
	_ = c.ShouldBindJSON(&ssssl)
	err := service.UpdateSmartStorageSystemStatusList(&ssssl)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("更新失败，%v", err), c)
	} else {
		response.OkWithMessage("更新成功", c)
	}
}

// @Tags SmartStorageSystemStatusList
// @Summary 用id查询SmartStorageSystemStatusList
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SmartStorageSystemStatusList true "用id查询SmartStorageSystemStatusList"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"查询成功"}"
// @Router /ssssl/findSmartStorageSystemStatusList [get]
func FindSmartStorageSystemStatusList(c *gin.Context) {
	var ssssl model.SmartStorageSystemStatusList
	_ = c.ShouldBindQuery(&ssssl)
	err, ressssl := service.GetSmartStorageSystemStatusList(ssssl.ID)
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("查询失败，%v", err), c)
	} else {
		response.OkWithData(gin.H{"ressssl": ressssl}, c)
	}
}
func FindSmartStorageSystemStatusListBysId(c *gin.Context) {
	var ssssl model.SmartStorageSystemStatusList
	_ = c.ShouldBindQuery(&ssssl)
	err, ressssl := service.GetSmartStorageSystemStatusListBysId(uint(ssssl.SystemStatus))
	if err != nil {
		response.FailWithMessage(fmt.Sprintf("查询失败，%v", err), c)
	} else {
		response.OkWithData(gin.H{"ressssl": ressssl}, c)
	}
}

// @Tags SmartStorageSystemStatusList
// @Summary 分页获取SmartStorageSystemStatusList列表
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.SmartStorageSystemStatusListSearch true "分页获取SmartStorageSystemStatusList列表"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /ssssl/getSmartStorageSystemStatusListList [get]
func GetSmartStorageSystemStatusListList(c *gin.Context) {
	var pageInfo request.SmartStorageSystemStatusListSearch
	_ = c.ShouldBindQuery(&pageInfo)
	err, list, total := service.GetSmartStorageSystemStatusListInfoList(pageInfo)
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
