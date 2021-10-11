package router

import (
	"gin-vue-admin/api/v1"
	"gin-vue-admin/middleware"
	"github.com/gin-gonic/gin"
)

func InitSSMountProductLogRouter(Router *gin.RouterGroup) {
	SSMountProductLogRouter := Router.Group("sSMountProductLog").Use(middleware.JWTAuth()).Use(middleware.CasbinHandler()).Use(middleware.OperationRecord())
	{
		SSMountProductLogRouter.POST("createSSMountProductLog", v1.CreateSSMountProductLog)   // 新建SSMountProductLog
		SSMountProductLogRouter.DELETE("deleteSSMountProductLog", v1.DeleteSSMountProductLog) // 删除SSMountProductLog
		SSMountProductLogRouter.DELETE("deleteSSMountProductLogByIds", v1.DeleteSSMountProductLogByIds) // 批量删除SSMountProductLog
		SSMountProductLogRouter.PUT("updateSSMountProductLog", v1.UpdateSSMountProductLog)    // 更新SSMountProductLog
		SSMountProductLogRouter.GET("findSSMountProductLog", v1.FindSSMountProductLog)        // 根据ID获取SSMountProductLog
		SSMountProductLogRouter.GET("getSSMountProductLogList", v1.GetSSMountProductLogList)  // 获取SSMountProductLog列表
	}
}
