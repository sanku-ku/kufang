package com.ruoyi.warehouse.service;

import java.util.List;
import com.ruoyi.warehouse.domain.OutOrder;

/**
 * 出库单管理Service接口
 *
 * @author ruoyi
 * @date 2025-12-08
 */
public interface IOutOrderService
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
     * 批量删除出库单管理
     *
     * @param outOrderIds 需要删除的出库单管理主键集合
     * @return 结果
     */
    public int deleteOutOrderByOutOrderIds(String[] outOrderIds);

    /**
     * 删除出库单管理信息
     *
     * @param outOrderId 出库单管理主键
     * @return 结果
     */
    public int deleteOutOrderByOutOrderId(String outOrderId);

    /**
     * 获取新的出库单编号
     * @return 新的出库单编号
     */
    public String getNewOutOrderId();

    /**
     * 审核出库单
     *
     * @param outOrderId 出库单ID
     * @param operator 操作人
     * @return 结果
     */
    public int auditOutOrder(String outOrderId, String operator);

    /**
     * 取消审核出库单
     *
     * @param outOrderId 出库单ID
     * @param operator 操作人
     * @return 结果
     */
    public int cancelOutOrder(String outOrderId, String operator);

    /**
     * 执行出库操作
     *
     * @param outOrderId 出库单ID
     * @param operator 操作人
     * @return 结果
     */
    public int executeOutOrder(String outOrderId, String operator);
}