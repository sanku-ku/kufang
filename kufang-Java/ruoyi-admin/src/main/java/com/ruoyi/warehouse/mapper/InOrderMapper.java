package com.ruoyi.warehouse.mapper;

import java.util.List;
import com.ruoyi.warehouse.domain.InOrder;
import com.ruoyi.warehouse.domain.InOrderItem;

/**
 * 入库管理Mapper接口
 * 
 * @author ruoyi
 * @date 2025-12-03
 */
public interface InOrderMapper 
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
     * 删除入库管理
     * 
     * @param inOrderId 入库管理主键
     * @return 结果
     */
    public int deleteInOrderByInOrderId(Long inOrderId);

    /**
     * 批量删除入库管理
     * 
     * @param inOrderIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteInOrderByInOrderIds(Long[] inOrderIds);

    /**
     * 批量删除入库单明细
     * 
     * @param inOrderIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteInOrderItemByInOrderIds(Long[] inOrderIds);
    
    /**
     * 批量新增入库单明细
     * 
     * @param inOrderItemList 入库单明细列表
     * @return 结果
     */
    public int batchInOrderItem(List<InOrderItem> inOrderItemList);
    

    /**
     * 通过入库管理主键删除入库单明细信息
     * 
     * @param inOrderId 入库管理ID
     * @return 结果
     */
    public int deleteInOrderItemByInOrderId(Long inOrderId);


    /**
     * 根据前缀查询最大业务编号
     * @param prefix 编号前缀（如："RK20251205%"）
     * @return 最大编号
     */
    public String selectMaxOrderCodeByDate(String prefix);
}
