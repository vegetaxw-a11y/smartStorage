package initialize

import (
	_ "gin-vue-admin/docs"
	"gin-vue-admin/global"
	"gin-vue-admin/router"
	"time"

	"github.com/gin-contrib/cors"
	"github.com/gin-gonic/gin"
)

// 初始化总路由

func Routers() *gin.Engine {
	gin.SetMode(gin.ReleaseMode)
	var Router = gin.Default()
	// Router.Use(middleware.LoadTls())  // 打开就能玩https了
	global.GVA_LOG.Debug("use middleware logger")
	// 跨域
	Router.Use(cors.New(cors.Config{
		AllowOrigins:     []string{"http://192.168.1.88", "http://192.168.31.139", "http://23.47.41.30", "http://localhost:8080", "http://127.0.0.1:8080"},
		AllowMethods:     []string{"*"},
		AllowHeaders:     []string{"*", "x-requested-with", "Content-Type", "XFILENAME", "XFILECATEGORY", "XFILESIZE"},
		ExposeHeaders:    []string{"*"},
		AllowCredentials: true,

		MaxAge: 12 * time.Hour,
	}))

	global.GVA_LOG.Debug("use middleware cors")
	// Router.GET("/swagger/*any", ginSwagger.WrapHandler(swaggerFiles.Handler))
	// global.GVA_LOG.Debug("register swagger handler")
	// 方便统一添加路由组前缀 多服务器上线使用
	ApiGroup := Router.Group("")

	router.InitUserRouter(ApiGroup)                     // 注册用户路由
	router.InitBaseRouter(ApiGroup)                     // 注册基础功能路由 不做鉴权
	router.InitMenuRouter(ApiGroup)                     // 注册menu路由
	router.InitAuthorityRouter(ApiGroup)                // 注册角色路由
	router.InitApiRouter(ApiGroup)                      // 注册功能api路由
	router.InitFileUploadAndDownloadRouter(ApiGroup)    // 文件上传下载功能路由
	router.InitWorkflowRouter(ApiGroup)                 // 工作流相关路由
	router.InitCasbinRouter(ApiGroup)                   // 权限相关路由
	router.InitJwtRouter(ApiGroup)                      // jwt相关路由
	router.InitSystemRouter(ApiGroup)                   // system相关路由
	router.InitCustomerRouter(ApiGroup)                 // 客户路由
	router.InitAutoCodeRouter(ApiGroup)                 // 创建自动化代码
	router.InitSysDictionaryDetailRouter(ApiGroup)      // 字典详情管理
	router.InitSysDictionaryRouter(ApiGroup)            // 字典管理
	router.InitSysOperationRecordRouter(ApiGroup)       // 操作记录
	router.InitCabinetProductRouter(ApiGroup)           //产品货柜表表
	router.InitSmartStorageCabinetRouter(ApiGroup)      //货品表
	router.InitSmartStorageProductRouter(ApiGroup)      //产品表
	router.InitSmartStorageDoorRouter(ApiGroup)         //门禁表
	router.InitSmartStorageMonitorRouter(ApiGroup)      //摄像头表
	router.InitSmartStorageOrderRouter(ApiGroup)        //订单表
	router.InitSmartStorageQuotaRouter(ApiGroup)        //配额表
	router.InitSmartStoragePassWeightRouter(ApiGroup)   //进门重量记录
	router.InitSmartStorageCurrentOrderRouter(ApiGroup) //用户查看当前订单入口
	router.InitSmartStorageSystemStatusRouter(ApiGroup) //系统状态
	router.InitSmartStorageComLogRouter(ApiGroup)       //com记录
	router.InitHkScanRouter(ApiGroup)                   //海康
	router.InitSmartStorageSystemStatusListRouter(ApiGroup)
	router.InitSSMountProductLogRouter(ApiGroup)
	global.GVA_LOG.Info("router register success")
	return Router
}
