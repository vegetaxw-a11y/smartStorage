package router

import (
	v1 "gin-vue-admin/api/v1"
	"gin-vue-admin/middleware"

	"github.com/gin-gonic/gin"
)

func InitSmartStorageSystemStatusListRouter(Router *gin.RouterGroup) {
	SmartStorageSystemStatusListRouter := Router.Group("ssssl").Use(middleware.JWTAuth()).Use(middleware.CasbinHandler()).Use(middleware.OperationRecord())
	{
		SmartStorageSystemStatusListRouter.POST("createSmartStorageSystemStatusList", v1.CreateSmartStorageSystemStatusList)             // 新建SmartStorageSystemStatusList
		SmartStorageSystemStatusListRouter.DELETE("deleteSmartStorageSystemStatusList", v1.DeleteSmartStorageSystemStatusList)           // 删除SmartStorageSystemStatusList
		SmartStorageSystemStatusListRouter.DELETE("deleteSmartStorageSystemStatusListByIds", v1.DeleteSmartStorageSystemStatusListByIds) // 批量删除SmartStorageSystemStatusList
		SmartStorageSystemStatusListRouter.PUT("updateSmartStorageSystemStatusList", v1.UpdateSmartStorageSystemStatusList)              // 更新SmartStorageSystemStatusList
		SmartStorageSystemStatusListRouter.GET("findSmartStorageSystemStatusList", v1.FindSmartStorageSystemStatusList)                  // 根据ID获取SmartStorageSystemStatusList
		SmartStorageSystemStatusListRouter.GET("findSmartStorageSystemStatusListBysId", v1.FindSmartStorageSystemStatusListBysId)        // 根据ID获取
		SmartStorageSystemStatusListRouter.GET("getSmartStorageSystemStatusListList", v1.GetSmartStorageSystemStatusListList)            // 获取SmartStorageSystemStatusList列表
	}
}
