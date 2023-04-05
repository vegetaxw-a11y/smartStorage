package comlogic

import (
	"gin-vue-admin/model"
	"gin-vue-admin/service"
	"math"
	"strconv"
	"strings"
	"time"
)

//upSetZero 数据库称台清零
func upSetZero(com string, command []string) {
	status := getCmdStatus(command)
	if status != "5a" {
		return
	}

	shelf, box := getCabinetAttr(command)
	errC, sscp := service.GetCabinetProductByCabinetName(com + "-" + shelf + "-" + box)
	if errC != nil {
		return
	}
	sscp.ProductNumber = 0
	sscp.Weight = 0
	service.UpdateCabinetProduct(&sscp)
	SetLight(com+"-"+shelf+"-"+box, "31")

}

//检查货物重量是否匹配
func upCheckCabinetWeight(com string, command []string) {
	status := getCmdStatus(command)
	if status != "5a" {
		return
	}
	shelf, box := getCabinetAttr(command)
	weightString := command[9] + command[8] + command[7] + command[6]

	weight := hexstringToNumber(weightString)
	err, sscp := service.GetCabinetProductByCabinetName(com + "-" + shelf + "-" + box)
	if err != nil {
		return
	}
	if !(sscp.Weight*sscp.ProductNumber < weight+10 && sscp.Weight*sscp.ProductNumber > weight-10) {
		service.SetSystemStatus(102)
		if service.GetSystemComments() == "" {
			service.InsertLog("取货数量错误：开始记录")
		}
		service.SetSystemComments(service.GetSystemComments() + " " + shelf + "-" + box + "货物数量错误\n")
		service.InsertLog(shelf + "-" + box + "货物数量错误")
	}

}

//初始化第一批物品
func upSetFirstProd(com string, command []string) {
	status := getCmdStatus(command)
	if status != "5a" {
		return
	}
	shelf, box := getCabinetAttr(command)
	prodNumString := command[11]
	prodNum := hexstringToNumber(prodNumString)
	weightString := command[9] + command[8] + command[7] + command[6]

	weight := hexstringToNumber(weightString)

	singleWeight := weight / prodNum
	errC, sscp := service.GetCabinetProductByCabinetName(com + "-" + shelf + "-" + box)
	if errC != nil {
		return
	}
	sscp.ProductNumber = 0
	sscp.Weight = singleWeight
	service.UpdateCabinetProduct(&sscp)
	_, ssp := service.GetSmartStorageProductByProductId(sscp.ProductId)
	ssp.ProductWeight = singleWeight
	ssp.PackageWeight = 0
	ssp.ProductNumber = 0
	service.UpdateSmartStorageProduct(&ssp)
	_, ssc := service.GetSmartStorageCabinetByCabinetID(sscp.CabinetId)

	downSetProductInfo(ssc.CabinetName, singleWeight)

}
func getCabinetAttr(command []string) (shelf string, box string) {
	shelf = cabinetMinus30(command[3])
	box = boxSToS(command[4])
	return shelf, box
}

//设置货物参数
func upSetSingWeight(com string, command []string) {
	status := getCmdStatus(command)
	if status != "5a" {
		return
	}
	shelf, box := getCabinetAttr(command)
	// _, sscp := service.GetCabinetProductByCabinetName(com + "-" + shelf + "-" + box)
	// _, ssp := service.GetSmartStorageProductByProductId(sscp.ProductId)

	// if ssp.ProductWeight == hexstringToNumber(command[10]+command[9]+command[8]+command[7]) && ssp.PackageWeight == hexstringToNumber(command[14]+command[13]+command[12]+command[11]) {
	SetLight(com+"-"+shelf+"-"+box, "31")
	// }
	//ssp.ProductNumber = hexstringToNumber(command[10] + command[11])

}

//接收预备更新指令
func upPrepareCabinetPruduct(com string, command []string) {
	status := getCmdStatus(command)
	if status != "5a" && status != "31" {
		return
	}
	shelf, _ := getCabinetAttr(command)
	_, ssclist, _ := service.GetSmartStorageCabinetListByShelf(com, shelf)
	for _, ssc := range ssclist {
		SetLight(ssc.CabinetName, "31")
		time.Sleep(time.Millisecond * 50)
	}
	service.SetSystemStatus(204)
}

//更新整个柜子库存容量
//更新货物库存 保留位01
func upUpdateCabinetProduct(com string, command []string) {
	status := getCmdStatus(command)
	if status != "5a" {
		return
	}
	shelf, _ := getCabinetAttr(command)
	_, ssclist, _ := service.GetSmartStorageCabinetListByShelf(com, shelf)
	for _, ssc := range ssclist {
		errC, sscp := service.GetCabinetProductByCabinetName(ssc.CabinetName)
		if errC != nil {
			continue
		}
		boxNumStr := strings.Split(ssc.CabinetName, "-")[2]
		newNum := getBoxNumFromCommand(boxNumStr, command)
		diffNum := newNum - sscp.ProductNumber
		sscp.ProductNumber = newNum
		var sspl model.SSMountProductLog
		sspl.CabinetId = ssc.CabinetId
		sspl.ProductId = sscp.ProductId
		_, ssp := service.GetSmartStorageProductByProductId(sscp.ProductId)

		sspl.ProductName = ssp.ProductName
		sspl.ProductNumber = diffNum
		sspl.PreNumber = sscp.ProductNumber
		sspl.OrderId = "admin"
		if diffNum != 0 {
			service.CreateSSMountProductLog(sspl)
		}
		service.UpdateCabinetProduct(&sscp)
		product_sum := service.GetCountProdNum(sscp.ProductId)
		ssp.ProductNumber = product_sum
		service.UpdateSmartStorageProduct(&ssp)
		SetLight(ssc.CabinetName, "30")
		time.Sleep(time.Millisecond * 50)

	}
	service.SetSystemStatus(201)

}

//接收预备检查指令05
func upPrepareCheckCabinetPruduct(com string, command []string) {
	status := getCmdStatus(command)
	if status != "5a" && status != "31" {
		return
	}
	// shelf, _ := getCabinetAttr(command)
	// _, ssclist, _ := service.GetSmartStorageCabinetListByShelf(com, shelf)
	// for _, ssc := range ssclist {
	// 	SetLight(ssc.CabinetName, "31")
	// 	time.Sleep(time.Millisecond * 50)
	// }

}

//检查整个柜子库存容量
//检查货物库存 保留位06
func upCheckCabinetProduct(com string, command []string) {
	status := getCmdStatus(command)
	if status != "5a" {
		return
	}
	shelf, _ := getCabinetAttr(command)
	_, ssclist, _ := service.GetSmartStorageCabinetListByShelf(com, shelf)

	for _, ssc := range ssclist {
		errC, sscp := service.GetCabinetProductByCabinetName(ssc.CabinetName)
		if errC != nil {
			continue
		}
		boxNumStr := strings.Split(ssc.CabinetName, "-")[2]
		newNum := getBoxNumFromCommand(boxNumStr, command)
		diffNum := newNum - sscp.ProductNumber

		if diffNum == 0 {
			// SetLight(ssc.CabinetName, "31")
			// time.Sleep(time.Millisecond * 50)
		} else {
			SetLight(ssc.CabinetName, "31")
			time.Sleep(time.Millisecond * 50)
			service.SetSystemStatus(102)
			miaoshu := ""
			if diffNum > 0 {
				miaoshu = "多"
			} else {
				miaoshu = "少"
			}
			if service.GetSystemComments() == "" {
				service.InsertLog("取货完成后错误:开始记录")
			}
			service.SetSystemComments(service.GetSystemComments() + "  " + strings.ReplaceAll(ssc.CabinetName, "COM1-", "") + miaoshu + strconv.Itoa(int(math.Abs(float64(diffNum)))) + "  ")
			service.InsertLog(strings.ReplaceAll(ssc.CabinetName, "COM1-", "") + miaoshu + strconv.Itoa(int(math.Abs(float64(diffNum)))) + "  ")

			sscp.ProductNumber = newNum
			var sspl model.SSMountProductLog
			sspl.CabinetId = ssc.CabinetId
			sspl.ProductId = sscp.ProductId
			_, ssp := service.GetSmartStorageProductByProductId(sscp.ProductId)

			sspl.ProductName = ssp.ProductName
			sspl.ProductNumber = diffNum
			sspl.PreNumber = sscp.ProductNumber
			sspl.OrderId = "error"
			service.CreateSSMountProductLog(sspl)
			//check it tmr
			ssp.ProductNumber += diffNum
			service.UpdateSmartStorageProduct(&ssp)

			service.UpdateCabinetProduct(&sscp)
		}

	}
	targetStatus := 312 + service.GetMaxShelfNumber()
	currentStatus := service.GetSystemStatus()
	if currentStatus >= 312 {
		service.SetSystemStatus(currentStatus + 1)
	}
	if service.GetSystemStatus() == targetStatus {
		service.SetSystemStatus(101)
		service.SetSystemComments("")
		service.InsertLog("全部完成本次取货")
	}

}

//检验盘货步骤1发送结果 保留位02
func updatePassWeightCurrentOrder(com string, command []string) {
	status := getCmdStatus(command)
	if status != "5a" && status != "31" {
		return
	}
	shelf, _ := getCabinetAttr(command)
	_, sspwlist, _ := service.GetSmartStoragePassWeightListByShelf(com, shelf)
	for _, sspw := range sspwlist {
		sspw.Pass = 1
		service.UpdateSmartStoragePassWeight(&sspw)
	}
	_, _, total := service.GetSmartStoragePassWeightStatusList(0)
	if total == 0 {
		if service.GetSystemStatus() == 303 {
			setCurrentOrderLight("31")
			OpenDoor(0)
			service.SetSystemStatus(304)
			time.Sleep(time.Second * 3)
			CloseDoor(0)

		} else if service.GetSystemStatus() == 309 {
			service.SetSystemStatus(304)

		}

	}

}
func setCurrentOrderLight(lightCode string) {
	_, sscos, _ := service.GetSmartStorageCurrentOrderInfoAllList()
	for _, ssco := range sscos {
		cabinetList := strings.Split(ssco.CabinetList, ",")
		for _, cabinetName := range cabinetList {
			SetLight(cabinetName, lightCode)
			time.Sleep(time.Millisecond * 50)
		}

	}
}

func getBoxNumFromCommand(boxNumStr string, command []string) (proNum int) {
	boxNum, _ := strconv.Atoi(boxNumStr)
	proNumHex := command[boxNum*2+5] + command[boxNum*2+4]
	proNum = hexstringToNumber(proNumHex)
	return proNum

}

//checkPassWeight 用户出门检查货物数量
func checkPassWeight(com string, command []string) {

	status := getCmdStatus(command)
	shelf, _ := getCabinetAttr(command)
	shelfNum, _ := strconv.Atoi(shelf)
	if status == "30" {
		UpdateAllProd("04", shelfNum)
		return
	} else if status == "35" {
		UpdateAllProd("04", shelfNum)
		return
	} else if status != "5a" && status != "31" {
		UpdateAllProd("04", shelfNum)
		return
	}
	service.SetSystemStatus(308)
	//该订单可通过的产品清单表，2为可通过，1为不可
	_, sspws, _ := service.GetSmartStoragePassWeightListByShelf(com, shelf)

	for _, sspw := range sspws {

		_, ssc := service.GetSmartStorageCabinetByCabinetID(sspw.CabinetId)
		boxNumStr := strings.Split(ssc.CabinetName, "-")[2]

		proNum := getBoxNumFromCommand(boxNumStr, command)
		sspw.ProductNewNumber = proNum
		sspw.Pass = 2
		service.UpdateSmartStoragePassWeight(&sspw)

	}
	//获取1的条目数
	_, _, total := service.GetSmartStoragePassWeightStatusList(1)
	//查看其余货柜是否被多拿
	if total == 0 {
		productOld := make(map[string]int)
		productNew := make(map[string]int)
		_, sspws, _ := service.GetSmartStoragePassWeightStatusList(2)
		for _, sspw := range sspws {
			_, sscp := service.GetCabinetProductByCabinetId(sspw.CabinetId)
			if _, ok := productOld[sscp.ProductId]; !ok {
				productOld[sscp.ProductId] = sspw.ProductNumber
			} else {
				productOld[sscp.ProductId] += sspw.ProductNumber
			}
			if _, ok := productNew[sscp.ProductId]; !ok {
				productNew[sscp.ProductId] = sspw.ProductNewNumber
			} else {
				productNew[sscp.ProductId] += sspw.ProductNewNumber
			}
		}
		canPass := true
		Comments := ""
		for key, value := range productNew {

			_, sso := service.GetSmartStorageOrderByOrderIDProductId(sspws[0].OrderId, key)

			if sso.OrderNumber+value != productOld[key] {
				_, ssp := service.GetSmartStorageProductByProductId(key)
				Comments += ssp.ProductName + " 数量异常 "
				canPass = false
			}

		}
		service.SetSystemComments(Comments)
		service.InsertLog(sspws[0].OrderId + " " + Comments)

		if canPass {
			service.SetSystemStatus(311)
			service.SetSystemComments("")
			service.InsertLog(sspws[0].OrderId + " " + "取货完成")
			setCurrentOrderLight("30")
			CheckAllCabinet()
			OpenDoor(0)
			time.Sleep(time.Second * 10)
			CloseDoor(0)

			updateStorageByPassWeight(sspws)
			updateOrderStatusByOrderId(sspws[0].OrderId)
			insertNormalOrderInLog(sspws[0].OrderId)
			service.TruncateSmartStorageCurrentOrder()
			service.TruncateSmartStoragePassWeight()
			service.SetSystemStatus(312)

			time.Sleep(time.Second * 5)
			CheckAllCabinetTwo()

		} else {

			service.SetSystemStatus(309)
			InitCabinetProcessOne()
			//allShelfSendInit()
		}

	}

}

func updateStorageByPassWeight(sspws []model.SmartStoragePassWeight) {
	for _, sspw := range sspws {
		errC, sscp := service.GetCabinetProductByCabinetId(sspw.CabinetId)
		if errC != nil {
			continue
		}
		preNumber := sscp.ProductNumber
		sscp.ProductNumber = sspw.ProductNewNumber
		service.UpdateCabinetProduct(&sscp)
		_, ssp := service.GetSmartStorageProductByProductId(sscp.ProductId)
		ssp.ProductNumber -= preNumber - sscp.ProductNumber
		service.UpdateSmartStorageProduct(&ssp)

	}
}

func updateOrderStatusByOrderId(orderId string) {
	_, ssos := service.GetSmartStoragesOrderByOrderID(orderId)
	for _, sso := range ssos {
		sso.OrderStatus = 10
		service.UpdateSmartStorageOrder(&sso)
	}
}

func insertNormalOrderInLog(orderId string) {
	_, ssos := service.GetSmartStoragesOrderByOrderID(orderId)
	for _, sso := range ssos {
		var sspl model.SSMountProductLog
		sspl.CabinetId = 0
		sspl.ProductId = sso.ProductId
		_, ssp := service.GetSmartStorageProductByProductId(sso.ProductId)

		sspl.ProductName = ssp.ProductName
		sspl.ProductNumber = 0 - sso.OrderNumber
		sspl.PreNumber = ssp.ProductNumber + sso.OrderNumber
		sspl.OrderId = orderId
		service.CreateSSMountProductLog(sspl)
	}
}
