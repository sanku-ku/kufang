package com.ruoyi.warehouse.domain;

import java.math.BigDecimal;
import java.util.List;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 出库单管理对象 out_order
 * 
 * @author ruoyi
 * @date 2025-12-08
 */
public class OutOrder extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 出库单编号（主键） */
    private String outOrderId;

    /** 仓库编号 */
    @Excel(name = "仓库编号")
    private String warehouseId;

    /** 操作人（关联sys_user） */
    @Excel(name = "操作人", readConverterExp = "关=联sys_user")
    private Long operatorId;

    /** 出库类型（关联数据字典） */
    @Excel(name = "出库类型", readConverterExp = "关=联数据字典")
    private String outType;

    /** 出库总金额 */
    @Excel(name = "出库总金额")
    private BigDecimal totalAmount;

    /** 单据状态（0-未审核 1-已审核 2-已作废） */
    @Excel(name = "单据状态", readConverterExp = "0=-未审核,1=-已审核,2=-已作废")
    private String status;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    /** 出库单明细信息 */
    private List<OutOrderItem> outOrderItemList;

    public void setOutOrderId(String outOrderId) 
    {
        this.outOrderId = outOrderId;
    }

    public String getOutOrderId() 
    {
        return outOrderId;
    }

    public void setWarehouseId(String warehouseId) 
    {
        this.warehouseId = warehouseId;
    }

    public String getWarehouseId() 
    {
        return warehouseId;
    }

    public void setOperatorId(Long operatorId) 
    {
        this.operatorId = operatorId;
    }

    public Long getOperatorId() 
    {
        return operatorId;
    }

    public void setOutType(String outType) 
    {
        this.outType = outType;
    }

    public String getOutType() 
    {
        return outType;
    }

    public void setTotalAmount(BigDecimal totalAmount) 
    {
        this.totalAmount = totalAmount;
    }

    public BigDecimal getTotalAmount() 
    {
        return totalAmount;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public void setDelFlag(String delFlag) 
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag() 
    {
        return delFlag;
    }

    public List<OutOrderItem> getOutOrderItemList()
    {
        return outOrderItemList;
    }

    public void setOutOrderItemList(List<OutOrderItem> outOrderItemList)
    {
        this.outOrderItemList = outOrderItemList;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("outOrderId", getOutOrderId())
            .append("warehouseId", getWarehouseId())
            .append("operatorId", getOperatorId())
            .append("outType", getOutType())
            .append("totalAmount", getTotalAmount())
            .append("status", getStatus())
            .append("remark", getRemark())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("delFlag", getDelFlag())
            .append("outOrderItemList", getOutOrderItemList())
            .toString();
    }
}
