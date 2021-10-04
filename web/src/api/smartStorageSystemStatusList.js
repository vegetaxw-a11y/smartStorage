import service from '@/utils/request'

// @Tags SmartStorageSystemStatusList
// @Summary 创建SmartStorageSystemStatusList
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SmartStorageSystemStatusList true "创建SmartStorageSystemStatusList"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /ssssl/createSmartStorageSystemStatusList [post]
export const createSmartStorageSystemStatusList = (data) => {
	return service({
		url: '/ssssl/createSmartStorageSystemStatusList',
		method: 'post',
		data,
	})
}

// @Tags SmartStorageSystemStatusList
// @Summary 删除SmartStorageSystemStatusList
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SmartStorageSystemStatusList true "删除SmartStorageSystemStatusList"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /ssssl/deleteSmartStorageSystemStatusList [delete]
export const deleteSmartStorageSystemStatusList = (data) => {
	return service({
		url: '/ssssl/deleteSmartStorageSystemStatusList',
		method: 'delete',
		data,
	})
}

// @Tags SmartStorageSystemStatusList
// @Summary 删除SmartStorageSystemStatusList
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.IdsReq true "批量删除SmartStorageSystemStatusList"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"删除成功"}"
// @Router /ssssl/deleteSmartStorageSystemStatusList [delete]
export const deleteSmartStorageSystemStatusListByIds = (data) => {
	return service({
		url: '/ssssl/deleteSmartStorageSystemStatusListByIds',
		method: 'delete',
		data,
	})
}

// @Tags SmartStorageSystemStatusList
// @Summary 更新SmartStorageSystemStatusList
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SmartStorageSystemStatusList true "更新SmartStorageSystemStatusList"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"更新成功"}"
// @Router /ssssl/updateSmartStorageSystemStatusList [put]
export const updateSmartStorageSystemStatusList = (data) => {
	return service({
		url: '/ssssl/updateSmartStorageSystemStatusList',
		method: 'put',
		data,
	})
}

// @Tags SmartStorageSystemStatusList
// @Summary 用id查询SmartStorageSystemStatusList
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body model.SmartStorageSystemStatusList true "用id查询SmartStorageSystemStatusList"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"查询成功"}"
// @Router /ssssl/findSmartStorageSystemStatusList [get]
export const findSmartStorageSystemStatusList = (params) => {
	return service({
		url: '/ssssl/findSmartStorageSystemStatusList',
		method: 'get',
		params,
	})
}
export const findSmartStorageSystemStatusListBysId = (params) => {
	return service({
		url: '/ssssl/findSmartStorageSystemStatusListBysId',
		method: 'get',
		params,
	})
}

// @Tags SmartStorageSystemStatusList
// @Summary 分页获取SmartStorageSystemStatusList列表
// @Security ApiKeyAuth
// @accept application/json
// @Produce application/json
// @Param data body request.PageInfo true "分页获取SmartStorageSystemStatusList列表"
// @Success 200 {string} string "{"success":true,"data":{},"msg":"获取成功"}"
// @Router /ssssl/getSmartStorageSystemStatusListList [get]
export const getSmartStorageSystemStatusListList = (params) => {
	return service({
		url: '/ssssl/getSmartStorageSystemStatusListList',
		method: 'get',
		params,
	})
}
