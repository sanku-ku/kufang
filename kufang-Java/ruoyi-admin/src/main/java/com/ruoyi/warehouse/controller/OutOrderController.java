package com.ruoyi.warehouse.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.warehouse.service.impl.OutOrderServiceImpl;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.warehouse.domain.OutOrder;
import com.ruoyi.warehouse.service.IOutOrderService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 出库单管理Controller
 *
 * @author ruoyi
 * @date 2025-12-08
 */
@RestController
@RequestMapping("/warehouse/outOrder")
public class OutOrderController extends BaseController
{
    @Autowired
    private IOutOrderService outOrderService;

    /**
     * 查询出库单管理列表
     */
    @PreAuthorize("@ss.hasPermi('warehouse:outOrder:list')")
    @GetMapping("/list")
    public TableDataInfo list(OutOrder outOrder)
    {
        startPage();
        List<OutOrder> list = outOrderService.selectOutOrderList(outOrder);
        return getDataTable(list);
    }

    /**
     * 导出出库单管理列表
     */
    @PreAuthorize("@ss.hasPermi('warehouse:outOrder:export')")
    @Log(title = "出库单管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, OutOrder outOrder)
    {
        List<OutOrder> list = outOrderService.selectOutOrderList(outOrder);
        ExcelUtil<OutOrder> util = new ExcelUtil<OutOrder>(OutOrder.class);
        util.exportExcel(response, list, "出库单管理数据");
    }

    /**
     * 获取出库单管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('warehouse:outOrder:query')")
    @GetMapping(value = "/{outOrderId}")
    public AjaxResult getInfo(@PathVariable("outOrderId") String outOrderId)
    {
        return success(outOrderService.selectOutOrderByOutOrderId(outOrderId));
    }

    /**
     * 获取新的出库单编号
     */
    @PreAuthorize("@ss.hasPermi('warehouse:outOrder:add')")
    @GetMapping("/getNewOrderId")
    public AjaxResult getNewOrderId()
    {
        try {
            // 注意：这里需要确保 Service 接口中有 getNewOutOrderId() 方法
            String newOrderId = outOrderService.getNewOutOrderId();

            // RuoYi 框架中，success() 方法有几种重载形式：
            // 1. success() - 无参数
            // 2. success(String message) - 消息
            // 3. success(Object data) - 数据

            // 我们需要返回数据，所以使用 success(Object data)
            return success(newOrderId);
        } catch (Exception e) {
            return error("生成出库单编号失败: " + e.getMessage());
        }
    }

    /**
     * 新增出库单管理
     */
    @PreAuthorize("@ss.hasPermi('warehouse:outOrder:add')")
    @Log(title = "出库单管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody OutOrder outOrder)
    {
        return toAjax(outOrderService.insertOutOrder(outOrder));
    }

    /**
     * 修改出库单管理
     */
    @PreAuthorize("@ss.hasPermi('warehouse:outOrder:edit')")
    @Log(title = "出库单管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody OutOrder outOrder)
    {
        return toAjax(outOrderService.updateOutOrder(outOrder));
    }

    /**
     * 删除出库单管理
     */
    @PreAuthorize("@ss.hasPermi('warehouse:outOrder:remove')")
    @Log(title = "出库单管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{outOrderIds}")
    public AjaxResult remove(@PathVariable String[] outOrderIds)
    {
        return toAjax(outOrderService.deleteOutOrderByOutOrderIds(outOrderIds));
    }

    /**
     * 审核出库单
     */
    @PreAuthorize("@ss.hasPermi('warehouse:outOrder:audit')")
    @Log(title = "出库单管理", businessType = BusinessType.UPDATE)
    @PostMapping("/audit/{outOrderId}")
    public AjaxResult audit(@PathVariable String outOrderId)
    {
        try {
            int result = outOrderService.auditOutOrder(outOrderId, getUsername());
            return toAjax(result);
        } catch (RuntimeException e) {
            return error(e.getMessage());
        }
    }

    /**
     * 取消审核出库单
     */
    @PreAuthorize("@ss.hasPermi('warehouse:outOrder:audit')")
    @Log(title = "出库单管理", businessType = BusinessType.UPDATE)
    @PostMapping("/cancel/{outOrderId}")
    public AjaxResult cancel(@PathVariable String outOrderId)
    {
        try {
            int result = outOrderService.cancelOutOrder(outOrderId, getUsername());
            return toAjax(result);
        } catch (RuntimeException e) {
            return error(e.getMessage());
        }
    }

    /**
     * 执行出库操作（更新库存）
     */
    @PreAuthorize("@ss.hasPermi('warehouse:outOrder:execute')")
    @Log(title = "出库单管理", businessType = BusinessType.UPDATE)
    @PostMapping("/execute/{outOrderId}")
    public AjaxResult execute(@PathVariable String outOrderId)
    {
        try {
            int result = outOrderService.executeOutOrder(outOrderId, getUsername());
            return toAjax(result);
        } catch (RuntimeException e) {
            return error(e.getMessage());
        }
    }
}