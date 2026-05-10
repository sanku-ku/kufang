import request from '@/utils/request'

// 查询出库单管理列表
export function listOutOrder(query) {
  return request({
    url: '/warehouse/outOrder/list',
    method: 'get',
    params: query
  })
}

// 查询出库单管理详细
export function getOutOrder(outOrderId) {
  return request({
    url: '/warehouse/outOrder/' + outOrderId,
    method: 'get'
  })
}

// 新增出库单管理
export function addOutOrder(data) {
  return request({
    url: '/warehouse/outOrder',
    method: 'post',
    data: data
  })
}

// 修改出库单管理
export function updateOutOrder(data) {
  return request({
    url: '/warehouse/outOrder',
    method: 'put',
    data: data
  })
}

// 删除出库单管理
export function delOutOrder(outOrderId) {
  return request({
    url: '/warehouse/outOrder/' + outOrderId,
    method: 'delete'
  })
}

// 出库单审核
export function auditOutOrder(outOrderId) {
  return request({
    url: `/warehouse/outOrder/audit/${outOrderId}`,
    method: 'post'
  })
}

export function executeOutOrder(outOrderId) {
  return request({
    url: `/warehouse/outOrder/execute/${outOrderId}`,
    method: 'post'
  })
}

// 取消审核出库单
export function cancelOutOrder(outOrderId) {
  return request({
    url: `/warehouse/outOrder/cancel/${outOrderId}`,
    method: 'post'
  })
}