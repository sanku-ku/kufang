package com.ruoyi.warehouse.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.uuid.IdUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.warehouse.mapper.SupplierMapper;
import com.ruoyi.warehouse.domain.Supplier;
import com.ruoyi.warehouse.service.ISupplierService;

/**
 * 供应商信息Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-11-26
 */
@Service
public class SupplierServiceImpl implements ISupplierService 
{
    @Autowired
    private SupplierMapper supplierMapper;

    /**
     * 查询供应商信息
     * 
     * @param supplierId 供应商信息主键
     * @return 供应商信息
     */
    @Override
    public Supplier selectSupplierBySupplierId(String supplierId)
    {
        return supplierMapper.selectSupplierBySupplierId(supplierId);
    }

    /**
     * 查询供应商信息列表
     * 
     * @param supplier 供应商信息
     * @return 供应商信息
     */
    @Override
    public List<Supplier> selectSupplierList(Supplier supplier)
    {
        return supplierMapper.selectSupplierList(supplier);
    }

    /**
     * 获取下一个供应商编号
     *
     * @return 供应商编号
     */
    @Override
    public String getNextSupplierId()
    {
        // 查询当前最大供应商编号
        String maxSupplierId = supplierMapper.selectMaxSupplierId();

        int nextNumber;
        if (maxSupplierId != null && maxSupplierId.matches("^SUP\\d{3}$")) {
            // 提取数字部分并加1
            String numberStr = maxSupplierId.substring(3);
            int currentNumber = Integer.parseInt(numberStr);
            nextNumber = currentNumber + 1;

            // 检查是否超过最大值
            if (nextNumber > 999) {
                throw new RuntimeException("供应商编号已超过最大值SUP999");
            }
        } else {
            // 如果没有找到符合格式的编号，从001开始
            nextNumber = 1;
        }

        // 格式化为三位数字
        return String.format("SUP%03d", nextNumber);
    }
    
    /**
     * 新增供应商信息
     * 
     * @param supplier 供应商信息
     * @return 结果
     */
    @Override
    public int insertSupplier(Supplier supplier)
    {
        // 自动生成供应商编号
        String supplierId = getNextSupplierId();
        supplier.setSupplierId(supplierId);
        
        supplier.setCreateTime(DateUtils.getNowDate());
        return supplierMapper.insertSupplier(supplier);
    }

    /**
     * 修改供应商信息
     * 
     * @param supplier 供应商信息
     * @return 结果
     */
    @Override
    public int updateSupplier(Supplier supplier)
    {
        supplier.setUpdateTime(DateUtils.getNowDate());
        return supplierMapper.updateSupplier(supplier);
    }

    /**
     * 批量删除供应商信息
     * 
     * @param supplierIds 需要删除的供应商信息主键
     * @return 结果
     */
    @Override
    public int deleteSupplierBySupplierIds(String[] supplierIds)
    {
        return supplierMapper.deleteSupplierBySupplierIds(supplierIds);
    }

    /**
     * 删除供应商信息信息
     * 
     * @param supplierId 供应商信息主键
     * @return 结果
     */
    @Override
    public int deleteSupplierBySupplierId(String supplierId)
    {
        return supplierMapper.deleteSupplierBySupplierId(supplierId);
    }
}
