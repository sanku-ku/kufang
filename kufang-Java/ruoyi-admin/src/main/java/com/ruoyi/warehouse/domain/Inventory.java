package com.ruoyi.warehouse.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 库存管理对象 inventory
 *
 * @author ruoyi
 * @date 2025-12-08
 */
public class Inventory extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键ID */
    private Long id;

    /** 商品编号 */
    @Excel(name = "商品编号")
    private String productId;

    /** 仓库编号 */
    @Excel(name = "仓库编号")
    private String warehouseId;

    /** 当前库存（≥0） */
    @Excel(name = "当前库存")
    private Long stockNum;

    /** 安全库存 */
    @Excel(name = "安全库存")
    private Long safetyStock;

    /** 锁定库存（已分配未出库） */
    @Excel(name = "锁定库存")
    private Long lockedStock;

    /** 可用库存 = 当前库存 - 锁定库存 */
    @Excel(name = "可用库存")
    private Long availableStock;

    /** 单位 */
    @Excel(name = "单位")
    private String unit;

    // 添加这些字段
    /** 商品编码 */
    @Excel(name = "商品编码")
    private String productCode;

    /** 商品名称 */
    @Excel(name = "商品名称")
    private String productName;

    /** 仓库编码 */
    @Excel(name = "仓库编码")
    private String warehouseCode;

    /** 仓库名称 */
    @Excel(name = "仓库名称")
    private String warehouseName;

    // 添加相应的 getter 和 setter 方法
    public String getProductCode() {
        return productCode;
    }

    public void setProductCode(String productCode) {
        this.productCode = productCode;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getWarehouseCode() {
        return warehouseCode;
    }

    public void setWarehouseCode(String warehouseCode) {
        this.warehouseCode = warehouseCode;
    }

    public String getWarehouseName() {
        return warehouseName;
    }

    public void setWarehouseName(String warehouseName) {
        this.warehouseName = warehouseName;
    }

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    public void setId(Long id)
    {
        this.id = id;
    }

    public Long getId()
    {
        return id;
    }

    public void setProductId(String productId)
    {
        this.productId = productId;
    }

    public String getProductId()
    {
        return productId;
    }

    public void setWarehouseId(String warehouseId)
    {
        this.warehouseId = warehouseId;
    }

    public String getWarehouseId()
    {
        return warehouseId;
    }

    public void setStockNum(Long stockNum)
    {
        this.stockNum = stockNum;
        // 自动计算可用库存
        this.availableStock = this.stockNum - (this.lockedStock != null ? this.lockedStock : 0);
    }

    public Long getStockNum()
    {
        return stockNum;
    }

    public void setLockedStock(Long lockedStock)
    {
        this.lockedStock = lockedStock;
        // 自动计算可用库存
        this.availableStock = this.stockNum - (this.lockedStock != null ? this.lockedStock : 0);
    }

    public Long getLockedStock()
    {
        return lockedStock;
    }

    public Long getAvailableStock()
    {
        return availableStock;
    }

    public void setSafetyStock(Long safetyStock)
    {
        this.safetyStock = safetyStock;
    }

    public Long getSafetyStock()
    {
        return safetyStock;
    }

    public void setUnit(String unit)
    {
        this.unit = unit;
    }

    public String getUnit()
    {
        return unit;
    }

    public void setDelFlag(String delFlag)
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag()
    {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("productId", getProductId())
                .append("warehouseId", getWarehouseId())
                .append("stockNum", getStockNum())
                .append("safetyStock", getSafetyStock())
                .append("lockedStock", getLockedStock())
                .append("availableStock", getAvailableStock())
                .append("unit", getUnit())
                .append("createBy", getCreateBy())
                .append("createTime", getCreateTime())
                .append("updateBy", getUpdateBy())
                .append("updateTime", getUpdateTime())
                .append("delFlag", getDelFlag())
                .toString();
    }
}