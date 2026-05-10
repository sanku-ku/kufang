package com.ruoyi.warehouse.mapper;

import java.util.List;
import com.ruoyi.warehouse.domain.Inventory;
import org.apache.ibatis.annotations.Param;

/**
 * 库存管理Mapper接口
 *
 * @author ruoyi
 * @date 2025-12-08
 */
public interface InventoryMapper
{
    /**
     * 查询库存管理
     *
     * @param id 库存管理主键
     * @return 库存管理
     */
    public Inventory selectInventoryById(Long id);

    /**
     * 查询库存管理列表
     *
     * @param inventory 库存管理
     * @return 库存管理集合
     */
    public List<Inventory> selectInventoryList(Inventory inventory);

    /**
     * 根据商品和仓库查询库存（字符串版本）
     *
     * @param productId 商品ID（字符串）
     * @param warehouseId 仓库ID（字符串）
     * @return 库存信息
     */
    public Inventory selectInventoryByProductAndWarehouse(
            @Param("productId") String productId,
            @Param("warehouseId") String warehouseId
    );

    /**
     * 新增库存管理
     *
     * @param inventory 库存管理
     * @return 结果
     */
    public int insertInventory(Inventory inventory);

    /**
     * 修改库存管理
     *
     * @param inventory 库存管理
     * @return 结果
     */
    public int updateInventory(Inventory inventory);

    /**
     * 删除库存管理
     *
     * @param id 库存管理主键
     * @return 结果
     */
    public int deleteInventoryById(Long id);

    /**
     * 批量删除库存管理
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteInventoryByIds(Long[] ids);
}