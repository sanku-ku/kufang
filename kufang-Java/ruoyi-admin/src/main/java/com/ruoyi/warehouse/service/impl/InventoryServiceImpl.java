package com.ruoyi.warehouse.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.warehouse.mapper.InventoryMapper;
import com.ruoyi.warehouse.domain.Inventory;
import com.ruoyi.warehouse.service.IInventoryService;

/**
 * 库存管理Service业务层处理
 *
 * @author ruoyi
 * @date 2025-12-08
 */
@Service
public class InventoryServiceImpl implements IInventoryService
{
    @Autowired
    private InventoryMapper inventoryMapper;

    /**
     * 查询库存管理
     *
     * @param id 库存管理主键
     * @return 库存管理
     */
    @Override
    public Inventory selectInventoryById(Long id)
    {
        return inventoryMapper.selectInventoryById(id);
    }

    /**
     * 查询库存管理列表
     *
     * @param inventory 库存管理
     * @return 库存管理
     */
    @Override
    public List<Inventory> selectInventoryList(Inventory inventory)
    {
        return inventoryMapper.selectInventoryList(inventory);
    }

    /**
     * 根据商品和仓库查询库存（字符串版本）
     *
     * @param productId 商品ID（字符串类型）
     * @param warehouseId 仓库ID（字符串类型）
     * @return 库存信息
     */
    @Override
    public Inventory selectInventoryByProductAndWarehouse(String productId, String warehouseId)
    {
        return inventoryMapper.selectInventoryByProductAndWarehouse(productId, warehouseId);
    }

    /**
     * 新增库存管理
     *
     * @param inventory 库存管理
     * @return 结果
     */
    @Override
    public int insertInventory(Inventory inventory)
    {
        inventory.setCreateTime(DateUtils.getNowDate());
        return inventoryMapper.insertInventory(inventory);
    }

    /**
     * 修改库存管理
     *
     * @param inventory 库存管理
     * @return 结果
     */
    @Override
    public int updateInventory(Inventory inventory)
    {
        inventory.setUpdateTime(DateUtils.getNowDate());
        return inventoryMapper.updateInventory(inventory);
    }

    /**
     * 批量删除库存管理
     *
     * @param ids 需要删除的库存管理主键
     * @return 结果
     */
    @Override
    public int deleteInventoryByIds(Long[] ids)
    {
        return inventoryMapper.deleteInventoryByIds(ids);
    }

    /**
     * 删除库存管理信息
     *
     * @param id 库存管理主键
     * @return 结果
     */
    @Override
    public int deleteInventoryById(Long id)
    {
        return inventoryMapper.deleteInventoryById(id);
    }

    /**
     * 入库操作 - 增加库存（字符串版本）
     */
    @Override
    @Transactional
    public int increaseStock(String productId, String warehouseId, Long quantity, String operator)
    {
        Inventory inventory = inventoryMapper.selectInventoryByProductAndWarehouse(productId, warehouseId);

        if (inventory == null) {
            // 如果库存记录不存在，创建新的库存记录
            inventory = new Inventory();
            inventory.setProductId(productId);
            inventory.setWarehouseId(warehouseId);
            inventory.setStockNum(quantity);
            inventory.setLockedStock(0L);

            // 可以在这里设置默认值或从其他服务获取商品/仓库信息
            inventory.setSafetyStock(0L); // 默认安全库存为0
            inventory.setUnit("个"); // 默认单位

            inventory.setCreateBy(operator);
            inventory.setCreateTime(DateUtils.getNowDate());
            return inventoryMapper.insertInventory(inventory);
        } else {
            // 增加库存数量（处理null情况）
            Long newStock = (inventory.getStockNum() == null ? 0L : inventory.getStockNum()) + quantity;
            inventory.setStockNum(newStock);
            inventory.setUpdateBy(operator);
            inventory.setUpdateTime(DateUtils.getNowDate());
            return inventoryMapper.updateInventory(inventory);
        }
    }

    /**
     * 出库操作 - 减少库存（字符串版本）
     */
    @Override
    @Transactional
    public int decreaseStock(String productId, String warehouseId, Long quantity, String operator)
    {
        Inventory inventory = inventoryMapper.selectInventoryByProductAndWarehouse(productId, warehouseId);

        if (inventory == null) {
            throw new RuntimeException("库存记录不存在，无法出库");
        }

        // 检查可用库存是否足够（处理null情况）
        // 假设可用库存 = 当前库存 - 锁定库存
        Long currentStock = inventory.getStockNum() == null ? 0L : inventory.getStockNum();
        Long currentLockedStock = inventory.getLockedStock() == null ? 0L : inventory.getLockedStock();
        Long availableStock = currentStock - currentLockedStock;
        if (availableStock < quantity) {
            throw new RuntimeException("库存不足，可用库存：" + availableStock);
        }

        // 检查锁定库存是否足够（处理null情况）
        // 出库时需要确保有足够的锁定库存（因为审核时应该已经锁定了库存）
        if (currentLockedStock < quantity) {
            throw new RuntimeException("锁定库存不足，锁定库存：" + currentLockedStock);
        }

        // 减少当前库存
        Long newStock = currentStock - quantity;
        // 减少相应的锁定库存（解锁已使用的库存）
        Long newLockedStock = currentLockedStock - quantity;

        // 确保库存不小于0
        if (newStock < 0) {
            newStock = 0L;
        }
        if (newLockedStock < 0) {
            newLockedStock = 0L;
        }

        // 更新库存信息
        inventory.setStockNum(newStock);
        inventory.setLockedStock(newLockedStock);
        inventory.setUpdateBy(operator);
        inventory.setUpdateTime(DateUtils.getNowDate());

        return inventoryMapper.updateInventory(inventory);
    }

    /**
     * 锁定库存（字符串版本）
     */
    @Override
    @Transactional
    public int lockStock(String productId, String warehouseId, Long quantity, String operator)
    {
        Inventory inventory = inventoryMapper.selectInventoryByProductAndWarehouse(productId, warehouseId);

        if (inventory == null) {
            throw new RuntimeException("库存记录不存在，无法锁定");
        }

        // 检查可用库存是否足够（处理null情况）
        // 如果Inventory类没有getAvailableStock方法，需要修改这里
        // 假设可用库存 = 当前库存 - 锁定库存
        Long currentStock = inventory.getStockNum() == null ? 0L : inventory.getStockNum();
        Long currentLockedStock = inventory.getLockedStock() == null ? 0L : inventory.getLockedStock();
        Long availableStock = currentStock - currentLockedStock;
        if (availableStock < quantity) {
            throw new RuntimeException("库存不足，可用库存：" + availableStock);
        }

        // 增加锁定库存（处理null情况）
        Long newLockedStock = currentLockedStock + quantity;
        inventory.setLockedStock(newLockedStock);
        inventory.setUpdateBy(operator);
        inventory.setUpdateTime(DateUtils.getNowDate());

        return inventoryMapper.updateInventory(inventory);
    }

    /**
     * 解锁库存（字符串版本）
     */
    @Override
    @Transactional
    public int unlockStock(String productId, String warehouseId, Long quantity, String operator)
    {
        Inventory inventory = inventoryMapper.selectInventoryByProductAndWarehouse(productId, warehouseId);

        if (inventory == null) {
            throw new RuntimeException("库存记录不存在，无法解锁");
        }

        // 解锁库存
        Long newLockedStock = inventory.getLockedStock() - quantity;
        if (newLockedStock < 0) {
            newLockedStock = 0L;
        }

        inventory.setLockedStock(newLockedStock);
        inventory.setUpdateBy(operator);
        inventory.setUpdateTime(DateUtils.getNowDate());

        return inventoryMapper.updateInventory(inventory);
    }
}