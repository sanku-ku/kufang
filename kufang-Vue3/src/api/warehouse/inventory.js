import request from '@/utils/request'

// 查询库存管理列表
export function listInventory(query) {
  return request({
    url: '/warehouse/inventory/list',
    method: 'get',
    params: {
      pageNum: query.pageNum,
      pageSize: query.pageSize,
      productCode: query.productCode,
      productName: query.productName,
      warehouseCode: query.warehouseCode,
      warehouseName: query.warehouseName,
      productId: query.productId,
      warehouseId: query.warehouseId
    }
  })
}

// 查询库存管理详细
export function getInventory(id) {
  return request({
    url: '/warehouse/inventory/' + id,
    method: 'get'
  })
}

// 新增库存管理
export function addInventory(data) {
  return request({
    url: '/warehouse/inventory',
    method: 'post',
    data: data
  })
}

// 修改库存管理
export function updateInventory(data) {
  return request({
    url: '/warehouse/inventory',
    method: 'put',
    data: data
  })
}

// 删除库存管理
export function delInventory(id) {
  return request({
    url: '/warehouse/inventory/' + id,
    method: 'delete'
  })
}

export function adjustInventory(data) {
  return request({
    url: '/warehouse/inventory/adjust',
    method: 'post',
    data: data
  })
}

export function getInventoryByProductAndWarehouse(productId, warehouseId) {
  return request({
    url: '/warehouse/inventory/productAndWarehouse',
    method: 'get',
    params: {
      productId,
      warehouseId
    }
  })
}