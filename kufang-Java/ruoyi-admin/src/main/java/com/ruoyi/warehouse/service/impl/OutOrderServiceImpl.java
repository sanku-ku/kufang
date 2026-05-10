package com.ruoyi.warehouse.service.impl;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import com.ruoyi.common.utils.StringUtils;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.warehouse.domain.OutOrderItem;
import com.ruoyi.warehouse.mapper.OutOrderMapper;
import com.ruoyi.warehouse.domain.OutOrder;
import com.ruoyi.warehouse.service.IOutOrderService;
import com.ruoyi.warehouse.service.IInventoryService;

/**
 * 出库单管理Service业务层处理
 *
 * @author ruoyi
 * @date 2025-12-08
 */
@Service
public class OutOrderServiceImpl implements IOutOrderService
{
    @Autowired
    private OutOrderMapper outOrderMapper;

    @Autowired
    private IInventoryService inventoryService;

    /**
     * 查询出库单管理
     *
     * @param outOrderId 出库单管理主键
     * @return 出库单管理
     */
    @Override
    public OutOrder selectOutOrderByOutOrderId(String outOrderId)
    {
        return outOrderMapper.selectOutOrderByOutOrderId(outOrderId);
    }

    /**
     * 查询出库单管理列表
     *
     * @param outOrder 出库单管理
     * @return 出库单管理
     */
    @Override
    public List<OutOrder> selectOutOrderList(OutOrder outOrder)
    {
        return outOrderMapper.selectOutOrderList(outOrder);
    }

    /**
     * 新增出库单管理
     *
     * @param outOrder 出库单管理
     * @return 结果
     */
    @Transactional
    @Override
    public int insertOutOrder(OutOrder outOrder)
    {
        // 1. 生成出库单编号（格式：CK + 年月日 + 3位流水号）
        if (StringUtils.isEmpty(outOrder.getOutOrderId())) {
            String outOrderId = generateOutOrderId();
            outOrder.setOutOrderId(outOrderId);
        }

        // 2. 设置默认值
        setDefaultValues(outOrder);

        // 3. 设置创建时间
        outOrder.setCreateTime(DateUtils.getNowDate());

        // 4. 插入主表
        int rows = outOrderMapper.insertOutOrder(outOrder);

        // 5. 插入明细
        insertOutOrderItem(outOrder);

        return rows;
    }

    /**
     * 生成出库单编号：CK + 年月日 + 3位流水号
     * 格式示例：CK20251208001, CK20251208002, ...
     *
     * @return 生成的出库单编号
     */
    @Transactional(readOnly = true)
    public synchronized String generateOutOrderId() {
        // 生成日期部分
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMdd");
        String dateStr = sdf.format(DateUtils.getNowDate());
        String prefix = "CK" + dateStr;  // 前缀：CK20251208

        // 查询当天最大的出库单编号
        String maxId = outOrderMapper.selectMaxOutOrderId(prefix);

        if (StringUtils.isEmpty(maxId)) {
            // 当天第一个单据：CK20251208001
            return prefix + "001";
        } else {
            try {
                // 提取流水号部分（最后3位）
                String sequenceStr = maxId.substring(maxId.length() - 3);
                int currentNum = Integer.parseInt(sequenceStr);

                // 检查是否达到最大值
                if (currentNum >= 999) {
                    // 如果当天已达到999，可以扩展到4位或抛出异常
                    // 这里我们扩展到4位：CK2025120801001
                    return prefix + String.format("%04d", currentNum + 1);
                }

                // 流水号加1，格式化为3位
                return prefix + String.format("%03d", currentNum + 1);
            } catch (Exception e) {
                // 如果格式异常，从001开始
                return prefix + "001";
            }
        }
    }

    /**
     * 获取新的出库单编号（实现接口方法）
     * @return 新的出库单编号
     */
    @Override
    @Transactional(readOnly = true)
    public String getNewOutOrderId() {
        return generateOutOrderId();
    }

    /**
     * 设置默认值
     */
    private void setDefaultValues(OutOrder outOrder) {
        // 单据状态：0-未审核
        if (StringUtils.isEmpty(outOrder.getStatus())) {
            outOrder.setStatus("0");
        }

        // 删除标志：0-存在
        if (StringUtils.isEmpty(outOrder.getDelFlag())) {
            outOrder.setDelFlag("0");
        }

        // 出库类型：如果不传，默认为空（可根据业务需求修改）
        if (StringUtils.isEmpty(outOrder.getOutType())) {
            outOrder.setOutType("");
        }

        // 总金额：如果为null，设置为0
        if (outOrder.getTotalAmount() == null) {
            outOrder.setTotalAmount(BigDecimal.ZERO);
        }
    }

    /**
     * 修改出库单管理
     *
     * @param outOrder 出库单管理
     * @return 结果
     */
    @Transactional
    @Override
    public int updateOutOrder(OutOrder outOrder)
    {
        // 先获取旧单据，检查状态
        OutOrder oldOutOrder = outOrderMapper.selectOutOrderByOutOrderId(outOrder.getOutOrderId());
        if ("1".equals(oldOutOrder.getStatus()) || "2".equals(oldOutOrder.getStatus())) {
            throw new RuntimeException("已审核或已出库的单据不能修改");
        }

        outOrder.setUpdateTime(DateUtils.getNowDate());
        outOrderMapper.deleteOutOrderItemByOutOrderId(outOrder.getOutOrderId());
        insertOutOrderItem(outOrder);
        return outOrderMapper.updateOutOrder(outOrder);
    }

    /**
     * 批量删除出库单管理
     *
     * @param outOrderIds 需要删除的出库单管理主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteOutOrderByOutOrderIds(String[] outOrderIds)
    {
        // 检查单据状态
        for (String outOrderId : outOrderIds) {
            OutOrder outOrder = outOrderMapper.selectOutOrderByOutOrderId(outOrderId);
            if ("1".equals(outOrder.getStatus()) || "2".equals(outOrder.getStatus())) {
                throw new RuntimeException("已审核或已出库的单据不能删除");
            }
        }

        outOrderMapper.deleteOutOrderItemByOutOrderIds(outOrderIds);
        return outOrderMapper.deleteOutOrderByOutOrderIds(outOrderIds);
    }

    /**
     * 删除出库单管理信息
     *
     * @param outOrderId 出库单管理主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteOutOrderByOutOrderId(String outOrderId)
    {
        OutOrder outOrder = outOrderMapper.selectOutOrderByOutOrderId(outOrderId);
        if ("1".equals(outOrder.getStatus()) || "2".equals(outOrder.getStatus())) {
            throw new RuntimeException("已审核或已出库的单据不能删除");
        }

        outOrderMapper.deleteOutOrderItemByOutOrderId(outOrderId);
        return outOrderMapper.deleteOutOrderByOutOrderId(outOrderId);
    }

    /**
     * 审核出库单
     */
    @Transactional
    @Override
    public int auditOutOrder(String outOrderId, String operator) {
        OutOrder outOrder = outOrderMapper.selectOutOrderByOutOrderId(outOrderId);
        if (outOrder == null) {
            throw new RuntimeException("出库单不存在");
        }

        if (!"0".equals(outOrder.getStatus())) {
            throw new RuntimeException("只有未审核状态的出库单才能审核");
        }

        // 1. 检查库存是否足够，并锁定库存
        List<OutOrderItem> itemList = outOrder.getOutOrderItemList();
        if (itemList != null && !itemList.isEmpty()) {
            for (OutOrderItem item : itemList) {
                try {
                    // 获取商品ID和仓库ID（String类型）
                    String productId = item.getProductId();
                    String warehouseId = outOrder.getWarehouseId();
                    Long quantity = item.getQuantity();

                    // 检查库存并锁定库存
                    inventoryService.lockStock(productId, warehouseId, quantity, operator);
                } catch (Exception e) {
                    throw new RuntimeException("审核失败: " + e.getMessage());
                }
            }
        }

        // 2. 更新单据状态为"已审核"
        outOrder.setStatus("1");
        outOrder.setUpdateBy(operator);
        outOrder.setUpdateTime(DateUtils.getNowDate());

        return outOrderMapper.updateOutOrder(outOrder);
    }

    /**
     * 取消审核出库单
     */
    @Transactional
    @Override
    public int cancelOutOrder(String outOrderId, String operator) {
        OutOrder outOrder = outOrderMapper.selectOutOrderByOutOrderId(outOrderId);
        if (outOrder == null) {
            throw new RuntimeException("出库单不存在");
        }

        if (!"1".equals(outOrder.getStatus())) {
            throw new RuntimeException("只有已审核状态的出库单才能取消审核");
        }

        // 1. 解锁库存
        List<OutOrderItem> itemList = outOrder.getOutOrderItemList();
        if (itemList != null && !itemList.isEmpty()) {
            for (OutOrderItem item : itemList) {
                try {
                    // 获取商品ID和仓库ID（String类型）
                    String productId = item.getProductId();
                    String warehouseId = outOrder.getWarehouseId();
                    Long quantity = item.getQuantity();

                    // 解锁库存
                    inventoryService.unlockStock(productId, warehouseId, quantity, operator);
                } catch (Exception e) {
                    throw new RuntimeException("取消审核失败: " + e.getMessage());
                }
            }
        }

        // 2. 更新单据状态为"未审核"
        outOrder.setStatus("0");
        outOrder.setUpdateBy(operator);
        outOrder.setUpdateTime(DateUtils.getNowDate());

        return outOrderMapper.updateOutOrder(outOrder);
    }

    /**
     * 执行出库操作（减少库存）
     */
    @Transactional
    @Override
    public int executeOutOrder(String outOrderId, String operator) {
        OutOrder outOrder = outOrderMapper.selectOutOrderByOutOrderId(outOrderId);
        if (outOrder == null) {
            throw new RuntimeException("出库单不存在");
        }

        if (!"1".equals(outOrder.getStatus())) {
            throw new RuntimeException("只有已审核状态的出库单才能执行出库");
        }

        // 1. 遍历明细，减少库存
        List<OutOrderItem> itemList = outOrder.getOutOrderItemList();
        if (itemList == null || itemList.isEmpty()) {
            throw new RuntimeException("出库单明细为空，无法执行出库操作");
        }

        // 检查出库单是否已选择仓库
        if (StringUtils.isEmpty(outOrder.getWarehouseId())) {
            throw new RuntimeException("出库单未选择仓库，无法执行出库操作");
        }

        for (OutOrderItem item : itemList) {
            try {
                // 获取商品ID和仓库ID（String类型）
                String productId = item.getProductId();
                String warehouseId = outOrder.getWarehouseId();
                Long quantity = item.getQuantity();

                // 检查必要的参数是否存在
                if (StringUtils.isEmpty(productId)) {
                    throw new RuntimeException("出库单明细中缺少商品ID");
                }
                if (quantity == null || quantity <= 0) {
                    throw new RuntimeException("出库单明细中数量无效");
                }

                // 调用库存服务减少库存（同时会解锁已锁定的库存）
                inventoryService.decreaseStock(productId, warehouseId, quantity, operator);
            } catch (Exception e) {
                throw new RuntimeException("出库失败: " + e.getMessage());
            }
        }

        // 2. 更新单据状态为"已出库"
        outOrder.setStatus("2");
        outOrder.setUpdateBy(operator);
        outOrder.setUpdateTime(DateUtils.getNowDate());

        return outOrderMapper.updateOutOrder(outOrder);
    }

    /**
     * 新增出库单明细信息
     *
     * @param outOrder 出库单管理对象
     */
    public void insertOutOrderItem(OutOrder outOrder)
    {
        List<OutOrderItem> outOrderItemList = outOrder.getOutOrderItemList();
        String outOrderId = outOrder.getOutOrderId();
        if (StringUtils.isNotNull(outOrderItemList))
        {
            List<OutOrderItem> list = new ArrayList<OutOrderItem>();
            for (OutOrderItem outOrderItem : outOrderItemList)
            {
                outOrderItem.setOutOrderId(outOrderId);

                // 设置明细的默认值
                if (StringUtils.isEmpty(outOrderItem.getDelFlag())) {
                    outOrderItem.setDelFlag("0");
                }
                if (outOrderItem.getCreateTime() == null) {
                    outOrderItem.setCreateTime(DateUtils.getNowDate());
                }
                if (outOrderItem.getAmount() == null) {
                    // 计算小计金额 = 数量 * 单价
                    if (outOrderItem.getQuantity() != null && outOrderItem.getUnitPrice() != null) {
                        BigDecimal quantity = new BigDecimal(outOrderItem.getQuantity());
                        outOrderItem.setAmount(outOrderItem.getUnitPrice().multiply(quantity));
                    } else {
                        outOrderItem.setAmount(BigDecimal.ZERO);
                    }
                }

                list.add(outOrderItem);
            }
            if (list.size() > 0)
            {
                outOrderMapper.batchOutOrderItem(list);
            }
        }
    }
}