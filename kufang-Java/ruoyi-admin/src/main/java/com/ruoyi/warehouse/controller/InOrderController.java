package com.ruoyi.warehouse.controller;

import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletResponse;

import com.ruoyi.warehouse.service.impl.InOrderServiceImpl;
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
import com.ruoyi.warehouse.domain.InOrder;
import com.ruoyi.warehouse.domain.Product;
import com.ruoyi.warehouse.domain.Warehouse;
import com.ruoyi.warehouse.domain.Supplier;
import com.ruoyi.warehouse.service.IInOrderService;
import com.ruoyi.warehouse.service.IProductService;
import com.ruoyi.warehouse.service.IWarehouseService;
import com.ruoyi.warehouse.service.ISupplierService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 入库管理Controller
 *
 * @author ruoyi
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/warehouse/inOrder")
public class InOrderController extends BaseController
{
    @Autowired
    private IInOrderService inOrderService;

    @Autowired
    private IProductService productService;

    @Autowired
    private IWarehouseService warehouseService;

    @Autowired
    private ISupplierService supplierService;

    /**
     * 查询入库管理列表
     */
    @PreAuthorize("@ss.hasPermi('warehouse:inOrder:list')")
    @GetMapping("/list")
    public TableDataInfo list(InOrder inOrder)
    {
        startPage();
        List<InOrder> list = inOrderService.selectInOrderList(inOrder);
        return getDataTable(list);
    }

    /**
     * 导出入库管理列表
     */
    @PreAuthorize("@ss.hasPermi('warehouse:inOrder:export')")
    @Log(title = "入库管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, InOrder inOrder)
    {
        List<InOrder> list = inOrderService.selectInOrderList(inOrder);
        ExcelUtil<InOrder> util = new ExcelUtil<InOrder>(InOrder.class);
        util.exportExcel(response, list, "入库管理数据");
    }

    /**
     * 获取入库单创建时的下拉选择数据
     * 这个要放在 getInfo 之前，否则会被误匹配
     */
    @PreAuthorize("@ss.hasPermi('warehouse:inOrder:add')")
    @GetMapping("/getSelectData")
    public AjaxResult getSelectData() {
        Map<String, Object> data = new HashMap<>();

        try {
            // 获取商品列表（未删除的）
            Product productQuery = new Product();
            productQuery.setDelFlag("0");
            List<Product> productList = productService.selectProductList(productQuery);

            // 转换为前端需要的格式
            List<Map<String, Object>> productOptions = productList.stream().map(product -> {
                Map<String, Object> map = new HashMap<>();
                map.put("productId", product.getProductId());
                map.put("productName", product.getProductName());
                map.put("spec", product.getSpec());
                map.put("unit", product.getUnit());
                map.put("price", product.getPrice());
                map.put("category", product.getCategory());
                return map;
            }).collect(Collectors.toList());

            data.put("productList", productOptions);

            // 获取仓库列表（未删除的）
            Warehouse warehouseQuery = new Warehouse();
            warehouseQuery.setDelFlag("0");
            List<Warehouse> warehouseList = warehouseService.selectWarehouseList(warehouseQuery);

            List<Map<String, Object>> warehouseOptions = warehouseList.stream().map(warehouse -> {
                Map<String, Object> map = new HashMap<>();
                map.put("warehouseId", warehouse.getWarehouseId());
                map.put("warehouseName", warehouse.getWarehouseName());
                map.put("location", warehouse.getLocation());
                map.put("manager", warehouse.getManager());
                return map;
            }).collect(Collectors.toList());

            data.put("warehouseList", warehouseOptions);

            // 获取供应商列表（未删除的）
            Supplier supplierQuery = new Supplier();
            supplierQuery.setDelFlag("0");
            List<Supplier> supplierList = supplierService.selectSupplierList(supplierQuery);

            List<Map<String, Object>> supplierOptions = supplierList.stream().map(supplier -> {
                Map<String, Object> map = new HashMap<>();
                map.put("supplierId", supplier.getSupplierId());
                map.put("supplierName", supplier.getSupplierName());
                map.put("contactPerson", supplier.getContactPerson());
                map.put("phone", supplier.getPhone());
                return map;
            }).collect(Collectors.toList());

            data.put("supplierList", supplierOptions);

            return AjaxResult.success(data);
        } catch (Exception e) {
            return AjaxResult.error("获取下拉数据失败：" + e.getMessage());
        }
    }

    /**
     * 获取入库管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('warehouse:inOrder:query')")
    @GetMapping(value = "/{inOrderId}")
    public AjaxResult getInfo(@PathVariable("inOrderId") Long inOrderId)
    {
        return success(inOrderService.selectInOrderByInOrderId(inOrderId));
    }

    /**
     * 新增入库管理
     */
    @PreAuthorize("@ss.hasPermi('warehouse:inOrder:add')")
    @Log(title = "入库管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody InOrder inOrder)
    {
        return toAjax(inOrderService.insertInOrder(inOrder));
    }

    /**
     * 修改入库管理
     */
    @PreAuthorize("@ss.hasPermi('warehouse:inOrder:edit')")
    @Log(title = "入库管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody InOrder inOrder)
    {
        return toAjax(inOrderService.updateInOrder(inOrder));
    }

    /**
     * 删除入库管理
     */
    @PreAuthorize("@ss.hasPermi('warehouse:inOrder:remove')")
    @Log(title = "入库管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{inOrderIds}")
    public AjaxResult remove(@PathVariable Long[] inOrderIds)
    {
        return toAjax(inOrderService.deleteInOrderByInOrderIds(inOrderIds));
    }

    @PreAuthorize("@ss.hasPermi('warehouse:inOrder:audit')")
    @Log(title = "入库管理", businessType = BusinessType.UPDATE)
    @PostMapping("/audit/{inOrderId}")
    public AjaxResult audit(@PathVariable Long inOrderId)
    {
        try {
            int result = inOrderService.auditInOrder(inOrderId, getUsername());
            return toAjax(result);
        } catch (RuntimeException e) {
            return error(e.getMessage());
        }
    }

    /**
     * 取消审核入库单
     */
    @PreAuthorize("@ss.hasPermi('warehouse:inOrder:audit')")
    @Log(title = "入库管理", businessType = BusinessType.UPDATE)
    @PostMapping("/cancel/{inOrderId}")
    public AjaxResult cancel(@PathVariable Long inOrderId)
    {
        try {
            int result = inOrderService.cancelInOrder(inOrderId, getUsername());
            return toAjax(result);
        } catch (RuntimeException e) {
            return error(e.getMessage());
        }
    }

    /**
     * 执行入库操作（更新库存）
     */
    @PreAuthorize("@ss.hasPermi('warehouse:inOrder:execute')")
    @Log(title = "入库管理", businessType = BusinessType.UPDATE)
    @PostMapping("/execute/{inOrderId}")
    public AjaxResult execute(@PathVariable Long inOrderId)
    {
        try {
            // 直接调用接口方法，不需要强制转换
            int result = inOrderService.executeInOrder(inOrderId, getUsername());
            return toAjax(result);
        } catch (RuntimeException e) {
            return error(e.getMessage());
        }
    }
}