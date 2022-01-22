// 自动生成模板SSMountProductLog
package model

import (
	"github.com/jinzhu/gorm"
)

// 如果含有time.Time 请自行import time包
type SSMountProductLog struct {
	gorm.Model
	CabinetId     int    `json:"cabinetId" form:"cabinetId" gorm:"column:cabinet_id;comment:'';type:int(11)"`
	ProductId     string `json:"productId" form:"productId" gorm:"column:product_id;comment:'';type:varchar(255)"`
	ProductName   string `json:"productName" form:"productName" gorm:"column:product_name;comment:'货物名称';type:varchar(2000)"`
	ProductNumber int    `json:"productNumber" form:"productNumber" gorm:"column:product_number;comment:'货物变更';type:int(10)"`
	PreNumber     int    `json:"preNumber" form:"preNumber" gorm:"column:pre_number;comment:'变更前值';type:int(10)"`
	OrderId       string `json:"orderId" form:"orderId" gorm:"column:order_id;comment:'订单编号';type:varchar(255)"`
}

func (SSMountProductLog) TableName() string {
	return "s_s_mount_product_log"
}
