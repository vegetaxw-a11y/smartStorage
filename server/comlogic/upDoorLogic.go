package comlogic

import (
	"gin-vue-admin/model"
	"gin-vue-admin/service"
	"strconv"
	"strings"
	"time"
)

//EnterScanFaceID 进门扫脸
func EnterScanFaceID(scanID string) {

	err, user := service.GetUserByScanID(scanID)
	//管理员刷脸
	if user.AuthorityId == "555" || user.AuthorityId == "1" {
		//debug
		service.SetSystemStatus(service.GetSystemStatus())
		OpenDoor(0)
		time.Sleep(time.Second * 6)
		CloseDoor(0)
		return

	}
	sysStatus := service.GetSystemStatus()
	if sysStatus == 101 {
		service.SetSystemStatus(301)
		sysStatus = 301
		//没有该用户
		if err != nil {
			service.SetSystemStatus(101)
			return
		}
		//该用户没批准订单
		err, _ = service.GetPermitSmartStorageOrderByUserId(user.ID)
		if err != nil {
			service.SetSystemStatus(101)
			return
		}
		//其他用户取货中
		err, _ = service.GetSmartStorageCurrentOrderByNotUserID(user.ID)
		if err == nil {
			return
		}

		if sysStatus == 301 {
			service.SetSystemStatus(302)
			_, ssos := service.GetSmartStorageOrderListByUserIdStatus(user.ID, 0)

			//创建CurrentOrder
			for _, ssoEach := range ssos {
				_, ssp := service.GetSmartStorageProductByProductId(ssoEach.ProductId)
				_, sscps := service.GetCabinetProductListByProductId(ssoEach.ProductId)

				cabinetNameListStr := ""
				for _, sscp := range sscps {
					_, ssc := service.GetSmartStorageCabinetByCabinetID(sscp.CabinetId)
					SetLight(ssc.CabinetName, "31")
					cabinetNameListStr += ssc.CabinetName + ","
				}
				cabinetNameListStr = strings.Trim(cabinetNameListStr, ",")
				ssco := model.SmartStorageCurrentOrder{OrderId: ssoEach.OrderId, UserId: user.ID, ProductId: ssoEach.ProductId, ProductName: ssp.ProductName, CabinetList: cabinetNameListStr, OrderNumber: ssoEach.OrderNumber, PickNumber: 0}
				service.CreateSmartStorageCurrentOrder(ssco)
			}
			//创建PassWeight
			_, sscps, _ := service.GetAllCabinetProductList()

			for _, sscp := range sscps {

				sspw := model.SmartStoragePassWeight{OrderId: ssos[0].OrderId, CabinetId: sscp.CabinetId, ProductNumber: sscp.ProductNumber, ProductNewNumber: 0, Pass: 0}
				service.CreateSmartStoragePassWeight(sspw)

			}
			//执行步骤1
			service.SetSystemStatus(303)
			InitCabinetProcessOne()
		}
	} else if sysStatus == 304 {
		err, _ = service.GetSmartStorageCurrentOrderByNotUserID(user.ID)
		if err == nil {
			return
		}
		//开关门
		OpenDoor(0)
		time.Sleep(time.Second * 3)
		CloseDoor(0)
	}

}
func InitCabinetProcessOne() {
	_, sscps, _ := service.GetAllCabinetProductList()
	shelflist := make(map[string]bool)
	for _, sscp := range sscps {

		_, ssc := service.GetSmartStorageCabinetByCabinetID(sscp.CabinetId)
		shelf := strings.Split(ssc.CabinetName, "-")[1]
		if _, ok := shelflist[shelf]; !ok {
			shelflist[shelf] = true
			shelfNum, _ := strconv.Atoi(shelf)
			UpdateAllProd("02", shelfNum)
			time.Sleep(time.Millisecond * 50)
		}

	}
}

//OutDoorReboot 门外超时重启
func OutDoorReboot() {
	setAllLight("30")
	service.TruncateSmartStorageCurrentOrder()
	service.TruncateSmartStoragePassWeight()
	service.SetSystemStatus(101)

	service.SetSystemComments("")
	service.InsertLog("门外超时重启")

}
func allShelfSendInit() {

	_, sscps, _ := service.GetAllCabinetProductList()
	shelflist := make(map[string]bool)
	for _, sscp := range sscps {
		_, ssc := service.GetSmartStorageCabinetByCabinetID(sscp.CabinetId)
		shelf := strings.Split(ssc.CabinetName, "-")[1]
		if _, ok := shelflist[shelf]; !ok {
			shelflist[shelf] = true
			shelfNum, _ := strconv.Atoi(shelf)
			UpdateAllProd("03", shelfNum)
			time.Sleep(time.Millisecond * 50)
		}

	}
}

//UpExitDoor 出门指令
func UpExitDoor() {
	status := service.GetSystemStatus()
	if status == 304 {
		service.SetSystemStatus(307)
		allShelfSendInit()
	} else if status == 201 || status == 101 { //防贼把101去掉

		OpenDoor(0)
		time.Sleep(time.Second * 6)
		CloseDoor(0)
	}

}
