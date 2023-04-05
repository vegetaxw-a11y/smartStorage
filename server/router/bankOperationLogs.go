package router

import (
	"gin-vue-admin/api/v1"
	"gin-vue-admin/middleware"
	"github.com/gin-gonic/gin"
)

func InitBankOperationLogsRouter(Router *gin.RouterGroup) {
	BankOperationLogsRouter := Router.Group("bankOperationLogs").Use(middleware.JWTAuth()).Use(middleware.CasbinHandler()).Use(middleware.OperationRecord())
	{
		BankOperationLogsRouter.POST("createBankOperationLogs", v1.CreateBankOperationLogs)   // 新建BankOperationLogs
		BankOperationLogsRouter.DELETE("deleteBankOperationLogs", v1.DeleteBankOperationLogs) // 删除BankOperationLogs
		BankOperationLogsRouter.DELETE("deleteBankOperationLogsByIds", v1.DeleteBankOperationLogsByIds) // 批量删除BankOperationLogs
		BankOperationLogsRouter.PUT("updateBankOperationLogs", v1.UpdateBankOperationLogs)    // 更新BankOperationLogs
		BankOperationLogsRouter.GET("findBankOperationLogs", v1.FindBankOperationLogs)        // 根据ID获取BankOperationLogs
		BankOperationLogsRouter.GET("getBankOperationLogsList", v1.GetBankOperationLogsList)  // 获取BankOperationLogs列表
	}
}
