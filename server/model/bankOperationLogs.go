// 自动生成模板BankOperationLogs
package model

import (
	"github.com/jinzhu/gorm"
)

// 如果含有time.Time 请自行import time包
type BankOperationLogs struct {
      gorm.Model
      Comments  string `json:"comments" form:"comments" gorm:"column:comments;comment:'';type:varchar(1000)"`
      Option1  string `json:"option1" form:"option1" gorm:"column:option1;comment:'';type:varchar(255)"`
      Option2  string `json:"option2" form:"option2" gorm:"column:option2;comment:'';type:varchar(255)"` 
}


func (BankOperationLogs) TableName() string {
  return "bank_operation_logs"
}
