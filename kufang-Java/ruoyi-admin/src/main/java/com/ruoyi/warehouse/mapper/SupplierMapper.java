package com.ruoyi.warehouse.mapper;

import java.util.List;
import com.ruoyi.warehouse.domain.Supplier;

/**
 * 供应商信息Mapper接口
 * 
 * @author ruoyi
 * @date 2025-11-26
 */
public interface SupplierMapper 
{
    /**
     * 查询供应商信息
     * 
     * @param supplierId 供应商信息主键
     * @return 供应商信息
     */
    public Supplier selectSupplierBySupplierId(String supplierId);

    /**
     * 查询供应商信息列表
     * 
     * @param supplier 供应商信息
     * @return 供应商信息集合
     */
    public List<Supplier> selectSupplierList(Supplier supplier);
    
    /**
     * 查询最大供应商编号
     * 
     * @return 供应商编号
     */
    public String selectMaxSupplierId();

    /**
     * 新增供应商信息
     * 
     * @param supplier 供应商信息
     * @return 结果
     */
    public int insertSupplier(Supplier supplier);

    /**
     * 修改供应商信息
     * 
     * @param supplier 供应商信息
     * @return 结果
     */
    public int updateSupplier(Supplier supplier);

    /**
     * 删除供应商信息
     * 
     * @param supplierId 供应商信息主键
     * @return 结果
     */
    public int deleteSupplierBySupplierId(String supplierId);

    /**
     * 批量删除供应商信息
     * 
     * @param supplierIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSupplierBySupplierIds(String[] supplierIds);
}
