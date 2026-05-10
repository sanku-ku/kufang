<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="仓库编号" prop="warehouseCode">
        <el-input
          v-model="queryParams.warehouseCode"
          placeholder="请输入仓库编号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="仓库名称" prop="warehouseName">
        <el-input
          v-model="queryParams.warehouseName"
          placeholder="请输入仓库名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="商品编号" prop="productId">
        <el-input
          v-model="queryParams.productId"
          placeholder="请输入商品编号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="商品名称" prop="productName">
        <el-input
          v-model="queryParams.productName"
          placeholder="请输入商品名称"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['warehouse:inventory:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :show-search="showSearch" @update:showSearch="showSearch = $event" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="inventoryList">
      <el-table-column label="仓库编号" align="center" width="120">
        <template #default="scope">
          {{ getWarehouseCode(scope.row.warehouseId) }}
        </template>
      </el-table-column>
      <el-table-column label="仓库名称" align="center" width="180">
        <template #default="scope">
          {{ getWarehouseName(scope.row.warehouseId) }}
        </template>
      </el-table-column>
      <el-table-column label="商品编号" align="center" prop="productId" width="120" />
      <el-table-column label="商品名称" align="center" prop="productName" width="180" />
      <el-table-column label="当前库存" align="center" prop="stockNum" width="100">
        <template #default="scope">
          <span :class="{
            'warning-text': scope.row.stockNum < scope.row.safetyStock,
            'danger-text': scope.row.stockNum <= 0
          }">
            {{ scope.row.stockNum }} {{ scope.row.unit }}
          </span>
        </template>
      </el-table-column>
      <el-table-column label="安全库存" align="center" prop="safetyStock" width="100" />
      <el-table-column label="锁定库存" align="center" prop="lockedStock" width="100" />
      <el-table-column label="可用库存" align="center" prop="availableStock" width="100">
        <template #default="scope">
          <span :class="{
            'success-text': scope.row.availableStock > scope.row.safetyStock,
            'warning-text': scope.row.availableStock > 0 && scope.row.availableStock <= scope.row.safetyStock,
            'danger-text': scope.row.availableStock <= 0
          }">
            {{ scope.row.availableStock }} {{ scope.row.unit }}
          </span>
        </template>
      </el-table-column>
      <el-table-column label="更新时间" align="center" prop="updateTime" width="180">
        <template #default="scope">
          <span>{{ parseTime(scope.row.updateTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="150">
        <template #default="scope">
          <el-button link type="primary" icon="View" @click="handleView(scope.row)" v-hasPermi="['warehouse:inventory:query']">查看</el-button>
          <el-button link type="primary" icon="Edit" @click="handleAdjust(scope.row)" v-hasPermi="['warehouse:inventory:edit']">调整</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <pagination
  v-show="total > 0"
  :total="total"
  :current-page="queryParams.pageNum"
  :page-size="queryParams.pageSize"
  @update:current-page="val => queryParams.pageNum = val"
  @update:page-size="val => queryParams.pageSize = val"
  @pagination="getList"
/>

    <!-- 库存详情对话框 -->
    <el-dialog title="库存详情" v-model="viewOpen" width="800px" append-to-body>
      <el-tabs v-model="activeTab" type="card">
        <!-- 库存信息标签页 -->
        <el-tab-pane label="库存信息">
          <el-form ref="viewRef" :model="viewForm" label-width="100px">
            <el-form-item label="仓库编号：">{{ viewForm.warehouseCode }}</el-form-item>
            <el-form-item label="仓库名称：">{{ viewForm.warehouseName }}</el-form-item>
            <el-form-item label="当前库存：">
              <span :class="{
                'warning-text': viewForm.stockNum < viewForm.safetyStock,
                'danger-text': viewForm.stockNum <= 0
              }">
                {{ viewForm.stockNum }} {{ viewForm.unit }}
              </span>
            </el-form-item>
            <el-form-item label="安全库存：">{{ viewForm.safetyStock }} {{ viewForm.unit }}</el-form-item>
            <el-form-item label="锁定库存：">{{ viewForm.lockedStock }} {{ viewForm.unit }}</el-form-item>
            <el-form-item label="可用库存：">
              <span :class="{
                'success-text': viewForm.availableStock > viewForm.safetyStock,
                'warning-text': viewForm.availableStock > 0 && viewForm.availableStock <= viewForm.safetyStock,
                'danger-text': viewForm.availableStock <= 0
              }">
                {{ viewForm.availableStock }} {{ viewForm.unit }}
              </span>
            </el-form-item>
            <el-form-item label="商品单价：">{{ viewForm.price?.toFixed(2) || '0.00' }} 元</el-form-item>
            <el-form-item label="库存总金额：">
              <span style="color: #409eff; font-weight: bold;">
                {{ viewForm.totalAmount?.toFixed(2) || '0.00' }} 元
              </span>
            </el-form-item>
            <el-form-item label="创建时间：">{{ parseTime(viewForm.createTime) }}</el-form-item>
            <el-form-item label="更新时间：">{{ parseTime(viewForm.updateTime) }}</el-form-item>
          </el-form>
        </el-tab-pane>
        
        <!-- 入库记录标签页 -->
        <el-tab-pane label="入库记录">
          <el-table v-loading="inOrderLoading" :data="inOrderRecords" style="width: 100%">
            <el-table-column prop="orderCode" label="入库单号" width="180" />
            <el-table-column prop="productName" label="商品名称" width="150" />
            <el-table-column prop="quantity" label="入库数量" width="100" />
            <el-table-column prop="unitPrice" label="单价" width="100" :formatter="(row) => row.unitPrice.toFixed(2)" />
            <el-table-column prop="amount" label="金额" width="120" :formatter="(row) => row.amount.toFixed(2)" />
            <el-table-column prop="createTime" label="入库时间" width="180" :formatter="(row) => parseTime(row.createTime)" />
            <el-table-column prop="status" label="单据状态" width="120">
              <template #default="scope">
                <el-tag v-if="scope.row.status === '未审核'" type="warning">未审核</el-tag>
                <el-tag v-else-if="scope.row.status === '已审核'" type="success">已审核</el-tag>
                <el-tag v-else-if="scope.row.status === '已入库'" type="info">已入库</el-tag>
                <el-tag v-else-if="scope.row.status === '已取消'" type="danger">已取消</el-tag>
                <span v-else>{{ scope.row.status }}</span>
              </template>
            </el-table-column>
          </el-table>
          <div v-if="!inOrderLoading && inOrderRecords.length === 0" style="text-align: center; padding: 20px; color: #999;">
            暂无入库记录
          </div>
        </el-tab-pane>
        
        <!-- 出库记录标签页 -->
        <el-tab-pane label="出库记录">
          <el-table v-loading="outOrderLoading" :data="outOrderRecords" style="width: 100%">
            <el-table-column prop="orderCode" label="出库单号" width="180" />
            <el-table-column prop="productName" label="商品名称" width="150" />
            <el-table-column prop="quantity" label="出库数量" width="100" />
            <el-table-column prop="unitPrice" label="单价" width="100" :formatter="(row) => row.unitPrice.toFixed(2)" />
            <el-table-column prop="amount" label="金额" width="120" :formatter="(row) => row.amount.toFixed(2)" />
            <el-table-column prop="createTime" label="出库时间" width="180" :formatter="(row) => parseTime(row.createTime)" />
            <el-table-column prop="status" label="单据状态" width="120">
              <template #default="scope">
                <el-tag v-if="scope.row.status === '未审核'" type="warning">未审核</el-tag>
                <el-tag v-else-if="scope.row.status === '已审核'" type="success">已审核</el-tag>
                <el-tag v-else-if="scope.row.status === '已出库'" type="info">已出库</el-tag>
                <el-tag v-else-if="scope.row.status === '已取消'" type="danger">已取消</el-tag>
                <span v-else>{{ scope.row.status }}</span>
              </template>
            </el-table-column>
          </el-table>
          <div v-if="!outOrderLoading && outOrderRecords.length === 0" style="text-align: center; padding: 20px; color: #999;">
            暂无出库记录
          </div>
        </el-tab-pane>
      </el-tabs>
      
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="viewOpen = false">关 闭</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 库存调整对话框 -->
    <el-dialog :title="adjustTitle" v-model="adjustOpen" width="500px" append-to-body>
      <el-form ref="adjustRef" :model="adjustForm" :rules="adjustRules" label-width="100px">
        <el-form-item label="仓库名称：">{{ adjustForm.warehouseName }}</el-form-item>
        <el-form-item label="当前库存：">{{ adjustForm.stockNum }} {{ adjustForm.unit }}</el-form-item>
        <el-form-item label="商品单价：">{{ adjustForm.price?.toFixed(2) || '0.00' }} 元</el-form-item>
        <el-form-item label="当前总金额：">{{ ((adjustForm.stockNum || 0) * (adjustForm.price || 0)).toFixed(2) }} 元</el-form-item>
        <el-form-item label="调整数量" prop="adjustQuantity">
          <el-input-number 
            v-model="adjustForm.adjustQuantity" 
            :min="0" 
            :step="1"
            placeholder="请输入调整数量"
            style="width: 100%"
          />
        </el-form-item>
        <el-form-item label="调整后库存：">{{ (adjustForm.stockNum || 0) + (adjustForm.adjustQuantity || 0) }} {{ adjustForm.unit }}</el-form-item>
        <el-form-item label="调整后总金额：">{{ (((adjustForm.stockNum || 0) + (adjustForm.adjustQuantity || 0)) * (adjustForm.price || 0)).toFixed(2) }} 元</el-form-item>
        
        <el-form-item label="当前安全库存：">{{ adjustForm.safetyStock }} {{ adjustForm.unit }}</el-form-item>
        <el-form-item label="调整安全库存" prop="adjustSafetyStock">
          <el-input-number 
            v-model="adjustForm.adjustSafetyStock" 
            :min="0" 
            :step="1"
            placeholder="请输入调整后的安全库存"
            style="width: 100%"
          />
        </el-form-item>
        
        <el-form-item label="当前锁定库存：">{{ adjustForm.lockedStock }} {{ adjustForm.unit }}</el-form-item>
        <el-form-item label="调整锁定库存" prop="adjustLockedStock">
          <el-input-number 
            v-model="adjustForm.adjustLockedStock" 
            :min="0" 
            :step="1"
            placeholder="请输入调整后的锁定库存"
            style="width: 100%"
          />
        </el-form-item>
        
        <el-form-item label="调整原因" prop="adjustReason">
          <el-input 
            v-model="adjustForm.adjustReason" 
            type="textarea" 
            placeholder="请输入调整原因（如：盘点差异、报损等）"
            :rows="3"
          />
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitAdjust">确 定</el-button>
          <el-button @click="cancelAdjust">取 消</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup name="Inventory">
import { onMounted, ref, reactive, getCurrentInstance, toRefs } from 'vue'
import { listInventory, getInventory, updateInventory } from "@/api/warehouse/inventory"
import { listAllWarehouse } from "@/api/warehouse/warehouse"
import { listInOrder, getInOrder } from "@/api/warehouse/inOrder"
import { listOutOrder, getOutOrder } from "@/api/warehouse/outOrder"
import { listAllProduct } from "@/api/warehouse/product"

const { proxy } = getCurrentInstance()

const inventoryList = ref([])
const viewOpen = ref(false)
const adjustOpen = ref(false)
const loading = ref(true)
const showSearch = ref(true)
const total = ref(0)
const adjustTitle = ref("")
// 仓库选项
const warehouseOptions = ref([])
// 入库记录相关
const inOrderRecords = ref([])
const inOrderLoading = ref(false)
// 出库记录相关
const outOrderRecords = ref([])
const outOrderLoading = ref(false)
const activeTab = ref(0)

const data = reactive({
  viewForm: {},
  adjustForm: {
    id: null,
    productName: '',
    warehouseName: '',
    stockNum: 0,
    unit: '',
    safetyStock: 0,
    lockedStock: 0,
    adjustQuantity: 0,
    adjustSafetyStock: 0,
    adjustLockedStock: 0,
    adjustReason: ''
  },
  queryParams: {
      pageNum: 1,
      pageSize: 10,
      warehouseCode: null,
      warehouseName: null,
      productId: null,
      productName: null,
    },
  adjustRules: {
    adjustQuantity: [
      { required: true, message: "调整数量不能为空", trigger: "blur" }
    ],
    adjustSafetyStock: [
      { required: true, message: "调整后安全库存不能为空", trigger: "blur" },
      { type: 'number', min: 0, message: '调整后安全库存不能小于0', trigger: 'blur' }
    ],
    adjustLockedStock: [
      { required: true, message: "调整后锁定库存不能为空", trigger: "blur" },
      { type: 'number', min: 0, message: '调整后锁定库存不能小于0', trigger: 'blur' }
    ],
    adjustReason: [
      { required: true, message: "调整原因不能为空", trigger: "blur" },
      { min: 5, message: "调整原因至少5个字符", trigger: "blur" }
    ]
  }
})

// 商品列表
const productOptions = ref([])

const { queryParams, viewForm, adjustForm, adjustRules } = toRefs(data)

/** 获取仓库列表 */
function getWarehouseList() {
  console.log('开始获取仓库列表...')
  return listAllWarehouse().then(response => {
    console.log('仓库列表API返回:', response)
    warehouseOptions.value = response.data || []
    console.log('仓库列表:', warehouseOptions.value)
    return warehouseOptions.value
  }).catch(error => {
    console.error("加载仓库列表失败:", error)
    warehouseOptions.value = []
    return []
  })
}

/** 获取所有商品列表 */
function getProductList() {
  console.log('开始获取商品列表...')
  return listAllProduct().then(response => {
    console.log('商品列表API返回:', response)
    productOptions.value = response.data || []
    console.log('商品列表:', productOptions.value)
    return productOptions.value
  }).catch(error => {
    console.error("加载商品列表失败:", error)
    productOptions.value = []
    return []
  })
}

/** 查询库存管理列表 */
function getList() {
  loading.value = true
  console.log('开始查询库存列表，参数:', queryParams.value)
  listInventory(queryParams.value).then(response => {
    console.log('库存列表API返回:', response)
    let rows = response.rows || []
    // 为每个库存记录添加商品名称和价格
    rows = rows.map(inventory => {
      // 从商品列表中查找对应的商品信息
      const product = productOptions.value.find(p => String(p.productId) === String(inventory.productId))
      return {
        ...inventory,
        productName: product ? product.productName : `商品${inventory.productId}`,
        price: product ? product.price : 0 // 添加价格信息
      }
    })
    inventoryList.value = rows
    console.log('库存列表数据:', inventoryList.value)
    if (inventoryList.value.length > 0) {
      console.log('第一条库存数据:', inventoryList.value[0])
      console.log('是否包含warehouseId:', 'warehouseId' in inventoryList.value[0])
      console.log('warehouseId值:', inventoryList.value[0].warehouseId)
      console.log('是否包含productId:', 'productId' in inventoryList.value[0])
      console.log('productId值:', inventoryList.value[0].productId)
      console.log('productName值:', inventoryList.value[0].productName)
    }
    total.value = response.total || 0
    loading.value = false
  }).catch(error => {
    console.error("查询库存失败:", error)
    inventoryList.value = []
    total.value = 0
    loading.value = false
  })
}

/** 搜索按钮操作 */
function handleQuery() {
  queryParams.value.pageNum = 1
  getList()
}

/** 重置按钮操作 */
function resetQuery() {
  proxy.resetForm("queryRef")
  handleQuery()
}

/** 查看按钮操作 */
async function handleView(row) {
  // 临时方案：直接使用表格行数据，不调用有问题的API
  const data = { ...row }
  // 如果数据中没有仓库编号和仓库名称，则根据warehouseId获取
  if (data.warehouseId) {
    data.warehouseCode = getWarehouseCode(data.warehouseId)
    data.warehouseName = getWarehouseName(data.warehouseId)
  }
  
  // 计算总金额：当前库存数量 * 商品单价
  data.totalAmount = (data.stockNum || 0) * (data.price || 0)
  
  console.log('查看按钮点击，行数据:', JSON.stringify(row))
  console.log('行数据所有键:', Object.keys(row))
  console.log('行数据是否包含productId:', 'productId' in row)
  console.log('行数据是否包含warehouseId:', 'warehouseId' in row)
  console.log('productId值:', row.productId)
  console.log('warehouseId值:', row.warehouseId)
  console.log('价格:', data.price)
  console.log('总金额:', data.totalAmount)
  console.log('处理后的数据:', JSON.stringify(data))
  console.log('处理后的数据所有键:', Object.keys(data))
  
  viewForm.value = data
  viewOpen.value = true
  
  // 获取入库记录和出库记录
  if (data.productId && data.warehouseId) {
    console.log('准备获取入库记录和出库记录，productId:', data.productId, 'warehouseId:', data.warehouseId)
    // 使用Promise.all同时获取入库记录和出库记录
    await Promise.all([
      getInOrderRecords(data.productId, data.warehouseId),
      getOutOrderRecords(data.productId, data.warehouseId)
    ])
  } else {
    console.log('无法获取出入库记录：缺少必要参数')
    console.log('productId:', data.productId)
    console.log('warehouseId:', data.warehouseId)
    // 清空出入库记录
    inOrderRecords.value = []
    outOrderRecords.value = []
  }
  /*
  // 原代码（后端有问题）
  getInventory(row.id).then(response => {
    const data = response.data
    // 如果数据中没有仓库编号和仓库名称，则根据warehouseId获取
    if (data.warehouseId) {
      data.warehouseCode = getWarehouseCode(data.warehouseId)
      data.warehouseName = getWarehouseName(data.warehouseId)
    }
    viewForm.value = data
    viewOpen.value = true
    
    // 获取入库记录
    if (data.productId && data.warehouseId) {
      getInOrderRecords(data.productId, data.warehouseId)
    }
  })
  */
}

/** 库存调整按钮操作 */
function handleAdjust(row) {
  adjustForm.value = {
    id: row.id,
    productName: row.productName,
    warehouseName: row.warehouseName,
    stockNum: row.stockNum,
    unit: row.unit,
    safetyStock: row.safetyStock || 0,
    lockedStock: row.lockedStock || 0,
    price: row.price || 0, // 添加商品价格信息
    adjustQuantity: 0,
    adjustSafetyStock: row.safetyStock || 0,
    adjustLockedStock: row.lockedStock || 0,
    adjustReason: ''
  }
  adjustOpen.value = true
  adjustTitle.value = "库存调整 - " + row.productName
}

// 取消调整
function cancelAdjust() {
  adjustOpen.value = false
  proxy.resetForm("adjustRef")
}

/** 提交调整 */
function submitAdjust() {
  proxy.$refs["adjustRef"].validate(valid => {
    if (valid) {
      // 计算调整后的库存值
      const adjustedStockNum = (adjustForm.value.stockNum || 0) + (adjustForm.value.adjustQuantity || 0)
      // 准备提交给后端的数据
      const submitData = {
        id: adjustForm.value.id,
        stockNum: adjustedStockNum,
        safetyStock: adjustForm.value.adjustSafetyStock,
        lockedStock: adjustForm.value.adjustLockedStock
      }
      proxy.$modal.confirm('确认要调整库存吗？').then(function() {
        return updateInventory(submitData)
      }).then(() => {
        proxy.$modal.msgSuccess("调整成功")
        adjustOpen.value = false
        getList()
      }).catch(() => {})
    }
  })
}

/** 获取仓库名称 */
function getWarehouseName(warehouseId) {
  console.log('获取仓库名称，warehouseId:', warehouseId)
  console.log('仓库列表长度:', warehouseOptions.value.length)
  
  if (!warehouseId) {
    console.log('warehouseId为空')
    return ''
  }
  
  if (!warehouseOptions.value.length) {
    console.log('仓库列表为空')
    return warehouseId
  }
  
  // 检查数据类型
  console.log('warehouseId类型:', typeof warehouseId)
  console.log('仓库列表中第一个元素的warehouseId类型:', typeof warehouseOptions.value[0].warehouseId)
  
  // 尝试匹配（考虑类型转换）
  const warehouse = warehouseOptions.value.find(item => 
    String(item.warehouseId) === String(warehouseId)
  )
  
  if (warehouse) {
    console.log('找到仓库:', warehouse)
    return warehouse.warehouseName
  } else {
    console.log('未找到匹配的仓库')
    console.log('仓库列表:', warehouseOptions.value)
    return warehouseId
  }
}

/** 获取仓库编号 */
function getWarehouseCode(warehouseId) {
  // 仓库ID就是仓库编号
  return warehouseId || ''
}

/** 获取入库记录 */
/** 获取入库记录 */
async function getInOrderRecords(productId, warehouseId) {
  inOrderLoading.value = true
  try {
    // 方案2：先查询该仓库下的所有入库单，然后逐个查询明细
    const response = await listInOrder({
      warehouseId: warehouseId,
      pageNum: 1,
      pageSize: 100
    })
    
    console.log('入库单查询响应:', response)
    console.log('入库单列表数据:', response.rows || [])
    console.log('productId:', productId, '类型:', typeof productId)
    
    // 整理入库记录
    const records = []
    
    // 遍历所有入库单，查询每个入库单的明细
    if (response.rows && response.rows.length > 0) {
      for (const order of response.rows) {
        console.log('处理入库单:', order.inOrderId, order.orderCode)
        
        // 调用getInOrder获取包含明细的完整入库单信息
        try {
          const orderDetailResponse = await getInOrder(order.inOrderId)
          const orderDetail = orderDetailResponse.data
          console.log('入库单详情:', orderDetail)
          
          // 检查入库单详情是否包含明细
          if (orderDetail.inOrderItemList && orderDetail.inOrderItemList.length > 0) {
            console.log('入库单包含', orderDetail.inOrderItemList.length, '个明细项')
            // 查找当前商品在入库单中的明细
            orderDetail.inOrderItemList.forEach(item => {
              console.log('明细项productId:', item.productId, '类型:', typeof item.productId)
              // 考虑类型转换，确保匹配
              if (String(item.productId) === String(productId)) {
                // 优先使用明细中的商品名称，如果没有则从商品列表中查找
                let productName = item.productName || `商品${item.productId}`
                if (!item.productName && productOptions.value.length > 0) {
                  const product = productOptions.value.find(p => String(p.productId) === String(item.productId))
                  if (product) {
                    productName = product.productName
                  }
                }
                
                records.push({
                  orderCode: orderDetail.orderCode,
                  inOrderId: orderDetail.inOrderId,
                  productId: item.productId,
                  productName: productName,
                  quantity: item.quantity,
                  unitPrice: item.unitPrice,
                  amount: item.amount,
                  createTime: item.createTime || orderDetail.createTime,
                  status: orderDetail.status
                })
              }
            })
          }
        } catch (error) {
          console.error('获取入库单详情失败:', order.inOrderId, error)
        }
      }
    }
    
    // 按时间降序排序
    inOrderRecords.value = records.sort((a, b) => new Date(b.createTime) - new Date(a.createTime))
    console.log('筛选后的入库记录:', inOrderRecords.value)
  } catch (error) {
    console.error('获取入库记录失败:', error)
    inOrderRecords.value = []
  } finally {
    inOrderLoading.value = false
  }
}

/** 获取出库记录 */
async function getOutOrderRecords(productId, warehouseId) {
  outOrderLoading.value = true
  try {
    // 方案2：先查询该仓库下的所有出库单，然后逐个查询明细
    const response = await listOutOrder({
      warehouseId: warehouseId,
      pageNum: 1,
      pageSize: 100
    })
    
    console.log('出库单查询响应:', response)
    console.log('出库单列表数据:', response.rows || [])
    console.log('出库单列表第一个订单:', response.rows && response.rows.length > 0 ? response.rows[0] : '无数据')
    console.log('出库单列表第一个订单的所有字段:', response.rows && response.rows.length > 0 ? Object.keys(response.rows[0]) : '无数据')
    console.log('出库单列表第一个订单的outOrderCode:', response.rows && response.rows.length > 0 ? response.rows[0].outOrderCode : '无数据')
    console.log('出库单列表第一个订单的outOrderId:', response.rows && response.rows.length > 0 ? response.rows[0].outOrderId : '无数据')
    console.log('productId:', productId, '类型:', typeof productId)
    
    // 整理出库记录
    const records = []
    
    // 遍历所有出库单，查询每个出库单的明细
    if (response.rows && response.rows.length > 0) {
      for (const order of response.rows) {
        console.log('处理出库单:', order.outOrderId, order.orderCode, order.order_code, order.code)
        
        // 调用getOutOrder获取包含明细的完整出库单信息
        try {
          const orderDetailResponse = await getOutOrder(order.outOrderId)
          const orderDetail = orderDetailResponse.data
          console.log('出库单详情:', orderDetail)
          console.log('出库单详情orderCode:', orderDetail.orderCode)
          console.log('出库单详情所有字段:', Object.keys(orderDetail))
          
          // 检查出库单详情是否包含明细
          if (orderDetail.outOrderItemList && orderDetail.outOrderItemList.length > 0) {
            console.log('出库单包含', orderDetail.outOrderItemList.length, '个明细项')
            // 查找当前商品在出库单中的明细
            orderDetail.outOrderItemList.forEach(item => {
              console.log('明细项productId:', item.productId, '类型:', typeof item.productId)
              // 考虑类型转换，确保匹配
              if (String(item.productId) === String(productId)) {
                // 优先使用明细中的商品名称，如果没有则从商品列表中查找
                let productName = item.productName || `商品${item.productId}`
                if (!item.productName && productOptions.value.length > 0) {
                  const product = productOptions.value.find(p => String(p.productId) === String(item.productId))
                  if (product) {
                    productName = product.productName
                  }
                }
                
                records.push({
                  orderCode: order.outOrderCode || order.out_order_code || order.orderCode || order.order_code || order.code || 
                            orderDetail.outOrderCode || orderDetail.out_order_code || orderDetail.orderCode || orderDetail.order_code || orderDetail.code || 
                            order.outOrderId || order.out_order_id || orderDetail.outOrderId || orderDetail.out_order_id || '未知单号',
                  outOrderId: orderDetail.outOrderId,
                  productId: item.productId,
                  productName: productName,
                  quantity: item.quantity,
                  unitPrice: item.unitPrice,
                  amount: item.amount,
                  createTime: item.createTime || orderDetail.createTime,
                  status: orderDetail.status
                })
              }
            })
          }
        } catch (error) {
          console.error('获取出库单详情失败:', order.outOrderId, error)
        }
      }
    }
    
    // 按时间降序排序
    outOrderRecords.value = records.sort((a, b) => new Date(b.createTime) - new Date(a.createTime))
    console.log('筛选后的出库记录:', outOrderRecords.value)
  } catch (error) {
    console.error('获取出库记录失败:', error)
    outOrderRecords.value = []
  } finally {
    outOrderLoading.value = false
  }
}
/** 导出按钮操作 */
function handleExport() {
  proxy.download('warehouse/inventory/export', {
    ...queryParams.value
  }, `inventory_${new Date().getTime()}.xlsx`)
}

// 样式类
const styles = `
.warning-text { color: #e6a23c; }
.danger-text { color: #f56c6c; }
.success-text { color: #67c23a; }
`

// 添加样式到head
const styleEl = document.createElement('style')
styleEl.innerHTML = styles
document.head.appendChild(styleEl)

// 生命周期钩子：组件挂载时执行
onMounted(async () => {
  // 并行加载仓库列表和商品列表，然后查询库存数据
  try {
    await Promise.all([
      getWarehouseList(),
      getProductList()
    ])
    getList()
  } catch (error) {
    console.error("初始化数据加载失败:", error)
    getList()
  }
})
</script>
