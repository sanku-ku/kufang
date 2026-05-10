// InOrder.java - 添加 orderCode 字段
package com.ruoyi.warehouse.domain;

import java.math.BigDecimal;
import java.util.List;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 入库管理对象 in_order
 */
public class InOrder extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 入库单编号（技术主键） */
    private Long inOrderId;

    /** 业务编号（RK+年月日+3位流水号） */
    @Excel(name = "入库单号")
    private String orderCode;

    /** 供应商编号 */
    @Excel(name = "供应商编号")
    private String supplierId;  // 改为String类型，与数据库一致

    /** 仓库编号 */
    @Excel(name = "仓库编号")
    private String warehouseId;

    /** 操作人ID */
    @Excel(name = "操作人ID")
    private String operatorId;

    /** 入库总金额 */
    @Excel(name = "入库总金额")
    private BigDecimal totalAmount;

    /** 单据状态 */
    @Excel(name = "单据状态")
    private String status;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    /** 入库单明细信息 */
    private List<InOrderItem> inOrderItemList;

    public Long getInOrderId() {
        return inOrderId;
    }

    public void setInOrderId(Long inOrderId) {
        this.inOrderId = inOrderId;
    }

    public String getOrderCode() {
        return orderCode;
    }

    public void setOrderCode(String orderCode) {
        this.orderCode = orderCode;
    }

    public String getSupplierId() {
        return supplierId;
    }

    public void setSupplierId(String supplierId) {
        this.supplierId = supplierId;
    }

    public String getWarehouseId() {
        return warehouseId;
    }

    public void setWarehouseId(String warehouseId) {
        this.warehouseId = warehouseId;
    }

    public String getOperatorId() {
        return operatorId;
    }

    public void setOperatorId(String operatorId) {
        this.operatorId = operatorId;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getDelFlag() {
        return delFlag;
    }

    public void setDelFlag(String delFlag) {
        this.delFlag = delFlag;
    }

    public List<InOrderItem> getInOrderItemList() {
        return inOrderItemList;
    }

    public void setInOrderItemList(List<InOrderItem> inOrderItemList) {
        this.inOrderItemList = inOrderItemList;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
                .append("inOrderId", getInOrderId())
                .append("orderCode", getOrderCode())
                .append("supplierId", getSupplierId())
                .append("warehouseId", getWarehouseId())
                .append("operatorId", getOperatorId())
                .append("totalAmount", getTotalAmount())
                .append("status", getStatus())
                .append("remark", getRemark())
                .append("createBy", getCreateBy())
                .append("createTime", getCreateTime())
                .append("updateBy", getUpdateBy())
                .append("updateTime", getUpdateTime())
                .append("delFlag", getDelFlag())
                .append("inOrderItemList", getInOrderItemList())
                .toString();
    }
}