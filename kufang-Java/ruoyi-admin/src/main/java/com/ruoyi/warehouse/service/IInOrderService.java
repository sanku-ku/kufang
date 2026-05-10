package com.ruoyi.warehouse.service;

import java.util.List;
import com.ruoyi.warehouse.domain.InOrder;

/**
 * 入库管理Service接口
 *
 * @author ruoyi
 * @date 2025-12-03
 */
public interface IInOrderService
{
    /**
     * 查询入库管理
     *
     * @param inOrderId 入库管理主键
     * @return 入库管理
     */
    public InOrder selectInOrderByInOrderId(Long inOrderId);

    /**
     * 查询入库管理列表
     *
     * @param inOrder 入库管理
     * @return 入库管理集合
     */
    public List<InOrder> selectInOrderList(InOrder inOrder);

    /**
     * 新增入库管理
     *
     * @param inOrder 入库管理
     * @return 结果
     */
    public int insertInOrder(InOrder inOrder);

    /**
     * 修改入库管理
     *
     * @param inOrder 入库管理
     * @return 结果
     */
    public int updateInOrder(InOrder inOrder);

    /**
     * 批量删除入库管理
     *
     * @param inOrderIds 需要删除的入库管理主键集合
     * @return 结果
     */
    public int deleteInOrderByInOrderIds(Long[] inOrderIds);

    /**
     * 删除入库管理信息
     *
     * @param inOrderId 入库管理主键
     * @return 结果
     */
    public int deleteInOrderByInOrderId(Long inOrderId);

    /**
     * 审核入库单
     *
     * @param inOrderId 入库单ID
     * @param operator 操作人
     * @return 结果
     */
    public int auditInOrder(Long inOrderId, String operator);

    /**
     * 取消审核入库单
     *
     * @param inOrderId 入库单ID
     * @param operator 操作人
     * @return 结果
     */
    public int cancelInOrder(Long inOrderId, String operator);

    /**
     * 执行入库操作（增加库存）
     *
     * @param inOrderId 入库单ID
     * @param operator 操作人
     * @return 结果
     */
    public int executeInOrder(Long inOrderId, String operator);
}