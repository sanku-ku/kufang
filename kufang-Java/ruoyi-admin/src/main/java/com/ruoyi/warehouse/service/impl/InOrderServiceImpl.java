package com.ruoyi.warehouse.service.impl;

import java.util.List;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import com.ruoyi.common.utils.StringUtils;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.warehouse.domain.InOrderItem;
import com.ruoyi.warehouse.mapper.InOrderMapper;
import com.ruoyi.warehouse.domain.InOrder;
import com.ruoyi.warehouse.service.IInOrderService;
import com.ruoyi.warehouse.service.IInventoryService;

@Service
public class InOrderServiceImpl implements IInOrderService
{
    @Autowired
    private InOrderMapper inOrderMapper;

    @Autowired
    private IInventoryService inventoryService;

    @Override
    public InOrder selectInOrderByInOrderId(Long inOrderId) {
        return inOrderMapper.selectInOrderByInOrderId(inOrderId);
    }

    @Override
    public List<InOrder> selectInOrderList(InOrder inOrder) {
        return inOrderMapper.selectInOrderList(inOrder);
    }

    /**
     * 生成入库单业务编号：RK + 年月日 + 3位流水号
     * 例如：RK20251205001
     */
    private synchronized String generateOrderCode() {
        // 获取当前日期
        String dateStr = LocalDate.now().format(DateTimeFormatter.ofPattern("yyyyMMdd"));
        String prefix = "RK" + dateStr;

        // 查询当天最大业务编号
        String maxCode = inOrderMapper.selectMaxOrderCodeByDate(prefix + "%");

        int sequence = 1; // 默认从001开始

        if (StringUtils.isNotEmpty(maxCode) && maxCode.startsWith(prefix)) {
            // 提取流水号部分
            String seqStr = maxCode.substring(prefix.length());
            try {
                sequence = Integer.parseInt(seqStr) + 1;
            } catch (NumberFormatException e) {
                sequence = 1;
            }
        }

        // 检查是否超过最大值
        if (sequence > 999) {
            throw new RuntimeException("当日入库单数量已超过999，无法生成新的业务编号");
        }

        // 生成3位流水号
        return String.format("%s%03d", prefix, sequence);
    }

    @Transactional
    @Override
    public int insertInOrder(InOrder inOrder) {
        // 1. 生成业务编号
        String orderCode = generateOrderCode();
        inOrder.setOrderCode(orderCode);

        // 2. 设置默认状态为"未审核"
        if (StringUtils.isEmpty(inOrder.getStatus())) {
            inOrder.setStatus("未审核");
        }

        // 3. 设置创建时间
        inOrder.setCreateTime(DateUtils.getNowDate());

        // 4. 插入主表（会自动生成inOrderId）
        int rows = inOrderMapper.insertInOrder(inOrder);

        // 5. 插入明细
        insertInOrderItem(inOrder);
        return rows;
    }

    @Transactional
    @Override
    public int updateInOrder(InOrder inOrder) {
        // 先获取旧单据，检查状态
        InOrder oldInOrder = inOrderMapper.selectInOrderByInOrderId(inOrder.getInOrderId());
        if ("已入库".equals(oldInOrder.getStatus())) {
            throw new RuntimeException("已入库的单据不能修改");
        }
        if ("已审核".equals(oldInOrder.getStatus()) && !"已审核".equals(inOrder.getStatus())) {
            throw new RuntimeException("已审核的单据只能修改为已入库或取消审核状态");
        }

        inOrder.setUpdateTime(DateUtils.getNowDate());
        inOrderMapper.deleteInOrderItemByInOrderId(inOrder.getInOrderId());
        insertInOrderItem(inOrder);
        return inOrderMapper.updateInOrder(inOrder);
    }

    @Transactional
    @Override
    public int deleteInOrderByInOrderIds(Long[] inOrderIds) {
        // 检查单据状态
        for (Long inOrderId : inOrderIds) {
            InOrder inOrder = inOrderMapper.selectInOrderByInOrderId(inOrderId);
            if ("已入库".equals(inOrder.getStatus())) {
                throw new RuntimeException("已入库的单据不能删除");
            }
        }

        inOrderMapper.deleteInOrderItemByInOrderIds(inOrderIds);
        return inOrderMapper.deleteInOrderByInOrderIds(inOrderIds);
    }

    @Transactional
    @Override
    public int deleteInOrderByInOrderId(Long inOrderId) {
        InOrder inOrder = inOrderMapper.selectInOrderByInOrderId(inOrderId);
        if ("已入库".equals(inOrder.getStatus())) {
            throw new RuntimeException("已入库的单据不能删除");
        }

        inOrderMapper.deleteInOrderItemByInOrderId(inOrderId);
        return inOrderMapper.deleteInOrderByInOrderId(inOrderId);
    }

    /**
     * 审核入库单
     */
    @Transactional
    @Override
    public int auditInOrder(Long inOrderId, String operator) {
        InOrder inOrder = inOrderMapper.selectInOrderByInOrderId(inOrderId);
        if (inOrder == null) {
            throw new RuntimeException("入库单不存在");
        }

        if ("已审核".equals(inOrder.getStatus()) || "已入库".equals(inOrder.getStatus())) {
            throw new RuntimeException("入库单已经审核或入库");
        }

        // 1. 更新单据状态为"已审核"
        inOrder.setStatus("已审核");
        inOrder.setUpdateBy(operator);
        inOrder.setUpdateTime(DateUtils.getNowDate());

        int rows = inOrderMapper.updateInOrder(inOrder);

        // 2. 审核后锁定库存？对于入库单，审核不需要操作库存，只有实际入库时才操作
        // 这里可以先不操作库存，等待实际入库操作

        return rows;
    }

    /**
     * 取消审核入库单
     */
    @Transactional
    @Override
    public int cancelInOrder(Long inOrderId, String operator) {
        InOrder inOrder = inOrderMapper.selectInOrderByInOrderId(inOrderId);
        if (inOrder == null) {
            throw new RuntimeException("入库单不存在");
        }

        if ("已入库".equals(inOrder.getStatus())) {
            throw new RuntimeException("已入库的单据不能取消审核");
        }

        if (!"已审核".equals(inOrder.getStatus())) {
            throw new RuntimeException("只有已审核的单据才能取消审核");
        }

        // 更新单据状态为"未审核"
        inOrder.setStatus("未审核");
        inOrder.setUpdateBy(operator);
        inOrder.setUpdateTime(DateUtils.getNowDate());

        return inOrderMapper.updateInOrder(inOrder);
    }

    /**
     * 执行入库操作（增加库存）
     */
    @Override
    @Transactional
    public int executeInOrder(Long inOrderId, String operator) {
        InOrder inOrder = inOrderMapper.selectInOrderByInOrderId(inOrderId);
        if (inOrder == null) {
            throw new RuntimeException("入库单不存在");
        }

        if (!"已审核".equals(inOrder.getStatus())) {
            throw new RuntimeException("只有已审核的单据才能执行入库");
        }

        // 1. 遍历明细，增加库存
        List<InOrderItem> itemList = inOrder.getInOrderItemList();
        if (itemList != null && !itemList.isEmpty()) {
            for (InOrderItem item : itemList) {
                try {
                    String productIdStr = item.getProductId();
                    String warehouseIdStr = inOrder.getWarehouseId();
                    Long quantity = item.getQuantity();

                    // 直接使用字符串调用库存服务
                    inventoryService.increaseStock(productIdStr, warehouseIdStr, quantity, operator);

                } catch (Exception e) {
                    throw new RuntimeException("入库失败: " + e.getMessage());
                }
            }
        }

        // 2. 更新单据状态为"已入库"
        inOrder.setStatus("已入库");
        inOrder.setUpdateBy(operator);
        inOrder.setUpdateTime(DateUtils.getNowDate());

        return inOrderMapper.updateInOrder(inOrder);
    }

    public void insertInOrderItem(InOrder inOrder) {
        List<InOrderItem> inOrderItemList = inOrder.getInOrderItemList();
        Long inOrderId = inOrder.getInOrderId();
        if (StringUtils.isNotNull(inOrderItemList)) {
            List<InOrderItem> list = new ArrayList<InOrderItem>();
            for (InOrderItem inOrderItem : inOrderItemList) {
                inOrderItem.setInOrderId(inOrderId);
                list.add(inOrderItem);
            }
            if (list.size() > 0) {
                inOrderMapper.batchInOrderItem(list);
            }
        }
    }


}