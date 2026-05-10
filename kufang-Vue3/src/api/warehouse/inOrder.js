import request from '@/utils/request'

// 查询入库管理列表
export function listInOrder(query) {
  return request({
    url: '/warehouse/inOrder/list',
    method: 'get',
    params: query
  })
}

// 查询入库管理详细
export function getInOrder(inOrderId) {
  return request({
    url: '/warehouse/inOrder/' + inOrderId,
    method: 'get'
  })
}

// 新增入库管理
export function addInOrder(data) {
  return request({
    url: '/warehouse/inOrder',
    method: 'post',
    data: data
  })
}

// 修改入库管理
export function updateInOrder(data) {
  return request({
    url: '/warehouse/inOrder',
    method: 'put',
    data: data
  })
}

// 删除入库管理
export function delInOrder(inOrderId) {
  return request({
    url: '/warehouse/inOrder/' + inOrderId,
    method: 'delete'
  })
}

export function checkInOrder(inOrderId) {
  return request({
    url: '/warehouse/inOrder/check/' + inOrderId,
    method: 'put'
  })
}

// 获取入库单创建时的下拉选择数据
// 修改为新的接口路径
export function getSelectData() {
  return request({
    url: '/warehouse/inOrder/getSelectData', // 修改为 getSelectData
    method: 'get'
  })
}

// inOrder.js - 添加执行入库的API
export function executeInOrder(inOrderId) {
  return request({
    url: '/warehouse/inOrder/execute/' + inOrderId,
    method: 'post'
  })
}