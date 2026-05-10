package com.ruoyi.warehouse.service;

import java.util.List;
import com.ruoyi.warehouse.domain.Warehouse;

/**
 * 仓库信息Service接口
 * 
 * @author ruoyi
 * @date 2025-11-26
 */
public interface IWarehouseService 
{
    /**
     * 查询仓库信息
     * 
     * @param warehouseId 仓库信息主键
     * @return 仓库信息
     */
    public Warehouse selectWarehouseByWarehouseId(String warehouseId);

    /**
     * 查询仓库信息列表
     * 
     * @param warehouse 仓库信息
     * @return 仓库信息集合
     */
    public List<Warehouse> selectWarehouseList(Warehouse warehouse);
    
    /**
     * 获取下一个仓库编号
     * 
     * @return 仓库编号
     */
    public String getNextWarehouseId();

    /**
     * 新增仓库信息
     * 
     * @param warehouse 仓库信息
     * @return 结果
     */
    public int insertWarehouse(Warehouse warehouse);

    /**
     * 修改仓库信息
     * 
     * @param warehouse 仓库信息
     * @return 结果
     */
    public int updateWarehouse(Warehouse warehouse);

    /**
     * 批量删除仓库信息
     * 
     * @param warehouseIds 需要删除的仓库信息主键集合
     * @return 结果
     */
    public int deleteWarehouseByWarehouseIds(String[] warehouseIds);

    /**
     * 删除仓库信息信息
     * 
     * @param warehouseId 仓库信息主键
     * @return 结果
     */
    public int deleteWarehouseByWarehouseId(String warehouseId);
}
