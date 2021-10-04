// 自动生成模板SmartStorageSystemStatusList
package model

import (
	"github.com/jinzhu/gorm"
)

// 如果含有time.Time 请自行import time包
type SmartStorageSystemStatusList struct {
	gorm.Model
	SystemStatus int    `json:"systemStatus" form:"systemStatus" gorm:"column:system_status;comment:'';type:int(10)"`
	StatusName   string `json:"statusName" form:"statusName" gorm:"column:status_name;comment:'';type:varchar(255)"`
}

func (SmartStorageSystemStatusList) TableName() string {
	return "smart_storage_system_status_list"
}
