package com.ruoyi.warehouse.mapper;

import java.util.List;
import com.ruoyi.warehouse.domain.OutOrder;
import com.ruoyi.warehouse.domain.OutOrderItem;
import org.apache.ibatis.annotations.Param;

/**
 * 出库单管理Mapper接口
 *
 * @author ruoyi
 * @date 2025-12-08
 */
public interface OutOrderMapper
{
    /**
     * 查询出库单管理
     *
     * @param outOrderId 出库单管理主键
     * @return 出库单管理
     */
    public OutOrder selectOutOrderByOutOrderId(String outOrderId);

    /**
     * 查询出库单管理列表
     *
     * @param outOrder 出库单管理
     * @return 出库单管理集合
     */
    public List<OutOrder> selectOutOrderList(OutOrder outOrder);

    /**
     * 新增出库单管理
     *
     * @param outOrder 出库单管理
     * @return 结果
     */
    public int insertOutOrder(OutOrder outOrder);

    /**
     * 修改出库单管理
     *
     * @param outOrder 出库单管理
     * @return 结果
     */
    public int updateOutOrder(OutOrder outOrder);

    /**
     * 删除出库单管理
     *
     * @param outOrderId 出库单管理主键
     * @return 结果
     */
    public int deleteOutOrderByOutOrderId(String outOrderId);

    /**
     * 批量删除出库单管理
     *
     * @param outOrderIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteOutOrderByOutOrderIds(String[] outOrderIds);

    /**
     * 批量删除出库单明细
     *
     * @param outOrderIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteOutOrderItemByOutOrderIds(String[] outOrderIds);

    /**
     * 批量新增出库单明细
     *
     * @param outOrderItemList 出库单明细列表
     * @return 结果
     */
    public int batchOutOrderItem(List<OutOrderItem> outOrderItemList);

    /**
     * 通过出库单管理主键删除出库单明细信息
     *
     * @param outOrderId 出库单管理ID
     * @return 结果
     */
    public int deleteOutOrderItemByOutOrderId(String outOrderId);

    /**
     * 根据前缀查询最大的出库单编号
     * @param prefix 前缀（如：CK20251208）
     * @return 最大的出库单编号
     */
    public String selectMaxOutOrderId(@Param("prefix") String prefix);
}