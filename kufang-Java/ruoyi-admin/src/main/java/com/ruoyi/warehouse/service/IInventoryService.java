package com.ruoyi.warehouse.service;

import java.util.List;
import com.ruoyi.warehouse.domain.Inventory;

/**
 * 库存管理Service接口
 *
 * @author ruoyi
 * @date 2025-12-08
 */
public interface IInventoryService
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
     * 根据商品和仓库查询库存
     *
     * @param productId 商品ID（字符串类型）
     * @param warehouseId 仓库ID（字符串类型）
     * @return 库存信息
     */
    public Inventory selectInventoryByProductAndWarehouse(String productId, String warehouseId);

    /**
     * 新增库存记录（仅用于初始化）
     *
     * @param inventory 库存管理
     * @return 结果
     */
    public int insertInventory(Inventory inventory);

    /**
     * 修改库存信息
     *
     * @param inventory 库存管理
     * @return 结果
     */
    public int updateInventory(Inventory inventory);

    /**
     * 批量删除库存管理
     *
     * @param ids 需要删除的库存管理主键集合
     * @return 结果
     */
    public int deleteInventoryByIds(Long[] ids);

    /**
     * 删除库存管理信息
     *
     * @param id 库存管理主键
     * @return 结果
     */
    public int deleteInventoryById(Long id);

    /**
     * 入库操作 - 增加库存
     *
     * @param productId 商品ID（字符串类型）
     * @param warehouseId 仓库ID（字符串类型）
     * @param quantity 入库数量
     * @param operator 操作人
     * @return 结果
     */
    public int increaseStock(String productId, String warehouseId, Long quantity, String operator);

    /**
     * 出库操作 - 减少库存
     *
     * @param productId 商品ID（字符串类型）
     * @param warehouseId 仓库ID（字符串类型）
     * @param quantity 出库数量
     * @param operator 操作人
     * @return 结果
     */
    public int decreaseStock(String productId, String warehouseId, Long quantity, String operator);

    /**
     * 锁定库存（用于出库单创建时）
     *
     * @param productId 商品ID（字符串类型）
     * @param warehouseId 仓库ID（字符串类型）
     * @param quantity 锁定数量
     * @param operator 操作人
     * @return 结果
     */
    public int lockStock(String productId, String warehouseId, Long quantity, String operator);

    /**
     * 解锁库存（用于出库单取消时）
     *
     * @param productId 商品ID（字符串类型）
     * @param warehouseId 仓库ID（字符串类型）
     * @param quantity 解锁数量
     * @param operator 操作人
     * @return 结果
     */
    public int unlockStock(String productId, String warehouseId, Long quantity, String operator);
}