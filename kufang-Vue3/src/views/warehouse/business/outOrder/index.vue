<template>
  <div class="app-container">
    <!-- 搜索区域 -->
    <el-form :model="queryParams" ref="queryFormRef" :inline="true" label-width="68px">
      <el-form-item label="出库单号" prop="outOrderId">
        <el-input
          v-model="queryParams.outOrderId"
          placeholder="请输入出库单号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="仓库" prop="warehouseId">
        <el-select
          v-model="queryParams.warehouseId"
          placeholder="请选择仓库"
          clearable
          filterable
          style="width: 120px"
        >
          <el-option
            v-for="item in warehouseOptions"
            :key="item.warehouseId"
            :label="item.warehouseName"
            :value="item.warehouseId"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="出库类型" prop="outType">
        <el-select
          v-model="queryParams.outType"
          placeholder="请选择出库类型"
          clearable
          style="width: 120px"
        >
          <el-option label="销售出库" value="01" />
          <el-option label="调拨出库" value="02" />
          <el-option label="退货出库" value="03" />
          <el-option label="其他出库" value="99" />
        </el-select>
      </el-form-item>
      <el-form-item label="单据状态" prop="status">
        <el-select
          v-model="queryParams.status"
          placeholder="请选择状态"
          clearable
          style="width: 120px"
        >
          <el-option label="未审核" value="0" />
          <el-option label="已审核" value="1" />
          <el-option label="已出库" value="2" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!-- 工具按钮 -->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          icon="Plus"
          @click="handleAdd"
          v-hasPermi="['warehouse:outOrder:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['warehouse:outOrder:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['warehouse:outOrder:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['warehouse:outOrder:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <!-- 表格区域 -->
    <el-table 
      v-loading="loading" 
      :data="outOrderList" 
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="出库单号" align="center" prop="outOrderId" width="140" />
      <el-table-column label="仓库" align="center" prop="warehouseId" width="100">
        <template #default="scope">
          {{ getWarehouseName(scope.row.warehouseId) }}
        </template>
      </el-table-column>
      <el-table-column label="操作人" align="center" prop="operatorId" width="100" />
      <el-table-column label="出库类型" align="center" prop="outType" width="100">
        <template #default="scope">
          {{ getOutTypeName(scope.row.outType) }}
        </template>
      </el-table-column>
      <el-table-column label="总金额" align="center" prop="totalAmount" width="120">
        <template #default="scope">
          {{ formatCurrency(scope.row.totalAmount) }}
        </template>
      </el-table-column>
      <el-table-column label="单据状态" align="center" prop="status" width="100">
        <template #default="scope">
          <el-tag v-if="scope.row.status === '0'" type="warning">未审核</el-tag>
          <el-tag v-else-if="scope.row.status === '1'" type="success">已审核</el-tag>
          <el-tag v-else-if="scope.row.status === '2'" type="info">已出库</el-tag>
          <span v-else>{{ scope.row.status }}</span>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="创建时间" align="center" prop="createTime" width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="320">
        <template #default="scope">
          <!-- 修改按钮 - 只在未审核状态显示 -->
          <el-button 
            link 
            type="primary" 
            icon="Edit" 
            @click="handleUpdate(scope.row)" 
            v-hasPermi="['warehouse:outOrder:edit']"
            v-if="scope.row.status === '0'"
          >修改</el-button>
          
          <!-- 删除按钮 - 只在未审核状态显示 -->
          <el-button 
            link 
            type="primary" 
            icon="Delete" 
            @click="handleDelete(scope.row)" 
            v-hasPermi="['warehouse:outOrder:remove']"
            v-if="scope.row.status === '0'"
          >删除</el-button>
          
          <!-- 详情按钮 - 始终显示 -->
          <el-button 
            link 
            type="success" 
            icon="View" 
            @click="handleDetail(scope.row)" 
            v-hasPermi="['warehouse:outOrder:query']"
          >详情</el-button>
          
          <!-- 审核按钮 - 只在未审核状态显示 -->
          <el-button 
            link 
            type="warning" 
            icon="Check" 
            @click="handleAudit(scope.row)" 
            v-hasPermi="['warehouse:outOrder:audit']"
            v-if="scope.row.status === '0'"
          >审核</el-button>
          
          <!-- 取消审核按钮 - 只在已审核状态显示 -->
          <el-button 
            link 
            type="info" 
            icon="Close" 
            @click="handleCancelAudit(scope.row)" 
            v-hasPermi="['warehouse:outOrder:audit']"
            v-if="scope.row.status === '1'"
          >取消审核</el-button>
          
          <!-- 执行出库按钮 - 只在已审核状态显示 -->
          <el-button 
            link 
            type="success" 
            icon="Truck" 
            @click="handleExecute(scope.row)" 
            v-hasPermi="['warehouse:outOrder:execute']"
            v-if="scope.row.status === '1'"
          >出库</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 分页 -->
    <pagination
      v-show="total > 0"
      :total="total"
      v-model:page="queryParams.pageNum"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改出库单对话框 -->
    <el-dialog :title="title" v-model="open" width="800px" append-to-body>
      <el-form ref="formRef" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="出库单号" prop="outOrderId" v-if="form.outOrderId">
          <el-input v-model="form.outOrderId" placeholder="出库单号" disabled />
        </el-form-item>
        <el-row>
          <el-col :span="12">
            <el-form-item label="仓库" prop="warehouseId">
              <el-select 
                v-model="form.warehouseId" 
                placeholder="请选择仓库" 
                filterable
                style="width: 100%"
                @change="handleWarehouseChange"
              >
                <el-option
                  v-for="item in warehouseOptions"
                  :key="item.warehouseId"
                  :label="`${item.warehouseName} (${item.warehouseId})`"
                  :value="item.warehouseId"
                >
                  <span style="float: left">{{ item.warehouseName }}</span>
                  <span style="float: right; color: #8492a6; font-size: 13px">
                    {{ item.warehouseId }}
                  </span>
                </el-option>
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="操作人" prop="operatorId">
              <el-input v-model="form.operatorId" placeholder="请输入操作人ID" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="出库类型" prop="outType">
              <el-select v-model="form.outType" placeholder="请选择出库类型" style="width: 100%">
                <el-option label="销售出库" value="01" />
                <el-option label="调拨出库" value="02" />
                <el-option label="退货出库" value="03" />
                <el-option label="其他出库" value="99" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="单据状态" prop="status">
              <el-select v-model="form.status" placeholder="请选择状态" style="width: 100%">
                <el-option label="未审核" value="0" />
                <el-option label="已审核" value="1" />
                <el-option label="已出库" value="2" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="出库总金额" prop="totalAmount">
          <el-input v-model="form.totalAmount" placeholder="系统自动计算" disabled>
            <template #append>元</template>
          </el-input>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入备注" :rows="2" />
        </el-form-item>
        
        <el-divider content-position="center">出库单明细信息</el-divider>
        
        <el-row :gutter="10" class="mb8">
          <el-col :span="1.5">
            <el-button type="primary" icon="Plus" @click="addDetail" size="small">添加明细</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button type="danger" icon="Delete" @click="deleteSelectedDetail" size="small" :disabled="checkedDetail.length === 0">删除明细</el-button>
          </el-col>
          <el-col :span="1.5" :offset="16">
            <div style="text-align: right; padding-top: 8px; font-weight: bold;">
              总金额: {{ formatCurrency(form.totalAmount || 0) }}
            </div>
          </el-col>
        </el-row>
        
        <el-table 
          :data="form.outOrderItemList" 
          @selection-change="handleDetailSelectionChange" 
          ref="detailTableRef"
          border
          size="small"
          style="width: 100%"
        >
          <el-table-column type="selection" width="50" align="center" />
          <el-table-column label="序号" align="center" width="60" type="index" />
          <el-table-column label="商品" prop="productId" width="180">
            <template #default="scope">
              <el-select 
                v-model="scope.row.productId" 
                placeholder="请选择商品" 
                filterable
                style="width: 100%"
                size="small"
                @change="handleProductChange(scope.row, scope.$index)"
                :disabled="isProductSelected(scope.row.productId, scope.$index)"
              >
                <el-option
                  v-for="item in productOptions"
                  :key="item.productId"
                  :label="`${item.productName || item.productCode || item.productId} (${item.productId}) - 可用: ${item.availableStock || 0} ${item.unit || ''}`"
                  :value="item.productId"
                  :disabled="isProductSelected(item.productId, scope.$index)"
                >
                  <div style="display: flex; justify-content: space-between; align-items: center">
                    <div style="text-align: left">
                      <div>{{ item.productName || item.productCode || item.productId }}</div>
                      <div style="font-size: 12px; color: #999">
                        规格: {{ item.spec || '无' }} | 单位: {{ item.unit || '无' }}
                      </div>
                      <div style="font-size: 12px; color: #67c23a;">
                        可用库存: {{ item.availableStock || 0 }} {{ item.unit || '' }}
                      </div>
                    </div>
                    <div style="text-align: right; font-size: 12px; color: #409eff">
                      ¥{{ item.price || 0 }}
                    </div>
                  </div>
                </el-option>
              </el-select>
            </template>
          </el-table-column>
          
          <el-table-column label="出库数量" prop="quantity" width="120">
            <template #default="scope">
              <el-input 
                v-model="scope.row.quantity" 
                placeholder="请输入数量" 
                size="small"
                type="number"
                :min="1"
                :max="getMaxQuantity(scope.row.productId, form.warehouseId)"
                @blur="calculateAmount(scope.row, scope.$index)"
                @change="calculateTotalAmount"
              />
              <div v-if="getMaxQuantity(scope.row.productId, form.warehouseId) > 0" style="font-size: 12px; color: #666; margin-top: 5px;">
                可用库存: {{ getMaxQuantity(scope.row.productId, form.warehouseId) }}
              </div>
            </template>
          </el-table-column>
          
          <el-table-column label="单价" prop="unitPrice" width="120">
            <template #default="scope">
              <el-input 
                v-model="scope.row.unitPrice" 
                placeholder="请输入单价" 
                size="small"
                type="number"
                min="0"
                step="0.01"
                @blur="calculateAmount(scope.row, scope.$index)"
                @change="calculateTotalAmount"
              >
                <template #append>元</template>
              </el-input>
            </template>
          </el-table-column>
          
          <el-table-column label="小计金额" prop="amount" width="120">
            <template #default="scope">
              <el-input 
                v-model="scope.row.amount" 
                placeholder="自动计算" 
                disabled 
                size="small"
              >
                <template #append>元</template>
              </el-input>
            </template>
          </el-table-column>
          
          <el-table-column label="操作" width="80" align="center" fixed="right">
            <template #default="scope">
              <el-button link type="danger" icon="Delete" @click="removeDetail(scope.$index)"></el-button>
            </template>
          </el-table-column>
        </el-table>
        
        <div style="margin-top: 10px; color: #999; font-size: 12px;">
          提示：请至少添加一条明细记录。小计金额 = 出库数量 × 单价
        </div>
      </el-form>
      
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="cancel">取 消</el-button>
          <el-button type="primary" @click="submitForm">确 定</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- 出库单详情对话框 -->
    <el-dialog title="出库单详情" v-model="detailOpen" width="900px" append-to-body>
      <el-descriptions :column="2" border>
        <el-descriptions-item label="出库单号">{{ form.outOrderId }}</el-descriptions-item>
        <el-descriptions-item label="仓库">{{ getWarehouseName(form.warehouseId) }}</el-descriptions-item>
        <el-descriptions-item label="操作人">{{ form.operatorId }}</el-descriptions-item>
        <el-descriptions-item label="出库类型">{{ getOutTypeName(form.outType) }}</el-descriptions-item>
        <el-descriptions-item label="单据状态">
          <el-tag v-if="form.status === '0'" type="warning">未审核</el-tag>
          <el-tag v-else-if="form.status === '1'" type="success">已审核</el-tag>
          <el-tag v-else-if="form.status === '2'" type="info">已出库</el-tag>
          <span v-else>{{ form.status }}</span>
        </el-descriptions-item>
        <el-descriptions-item label="出库总金额">{{ formatCurrency(form.totalAmount) }}</el-descriptions-item>
        <el-descriptions-item label="创建时间">{{ parseTime(form.createTime) }}</el-descriptions-item>
        <el-descriptions-item label="备注" :span="2">{{ form.remark || '无' }}</el-descriptions-item>
      </el-descriptions>
      
      <el-divider content-position="center">出库单明细</el-divider>
      
      <el-table :data="form.outOrderItemList" border size="small" style="width: 100%">
        <el-table-column label="序号" align="center" width="60" type="index" />
        <el-table-column label="商品编号" align="center" prop="productId" width="120" />
        <el-table-column label="商品名称" align="center" width="180">
          <template #default="scope">
            {{ getProductName(scope.row.productId) }}
          </template>
        </el-table-column>
        <el-table-column label="出库数量" align="center" prop="quantity" width="100" />
        <el-table-column label="单价" align="center" prop="unitPrice" width="100">
          <template #default="scope">
            {{ formatCurrency(scope.row.unitPrice) }}
          </template>
        </el-table-column>
        <el-table-column label="小计金额" align="center" prop="amount" width="120">
          <template #default="scope">
            {{ formatCurrency(scope.row.amount) }}
          </template>
        </el-table-column>
      </el-table>
      
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="detailOpen = false">关 闭</el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  listOutOrder,
  getOutOrder,
  delOutOrder,
  addOutOrder,
  updateOutOrder,
  executeOutOrder,
  cancelOutOrder,
  auditOutOrder
} from "@/api/warehouse/outOrder"
// 导入商品API，用于获取完整的商品信息
import { listAllProduct } from "@/api/warehouse/product"
import { listAllWarehouse } from "@/api/warehouse/warehouse"
import { getInventoryByProductAndWarehouse, listInventory } from "@/api/warehouse/inventory"
import { parseTime } from "@/utils/ruoyi"
import { download } from "@/utils/request"

// 组件引用
const queryFormRef = ref()
const formRef = ref()
const detailTableRef = ref()

// 响应式数据
const loading = ref(true)
const ids = ref([])
const single = ref(true)
const multiple = ref(true)
const showSearch = ref(true)
const total = ref(0)
const outOrderList = ref([])
const title = ref('')
const open = ref(false)
const detailOpen = ref(false)
const productOptions = ref([])
const warehouseOptions = ref([])
const checkedDetail = ref([])

// 查询参数
const queryParams = reactive({
  pageNum: 1,
  pageSize: 10,
  outOrderId: null,
  warehouseId: null,
  operatorId: null,
  outType: null,
  status: null
})

// 表单数据
const form = reactive({
  outOrderId: null,
  warehouseId: null,
  operatorId: null,
  outType: null,
  totalAmount: 0,
  status: "0",
  remark: null,
  outOrderItemList: []
})

// 表单验证规则
const rules = reactive({
  warehouseId: [
    { required: true, message: "仓库不能为空", trigger: "change" }
  ],
  operatorId: [
    { required: true, message: "操作人不能为空", trigger: "blur" }
  ],
  status: [
    { required: true, message: "单据状态不能为空", trigger: "change" }
  ]
})

// 计算属性
const selectedIds = computed(() => {
  return ids.value.map(item => item.outOrderId)
})

// 生命周期
onMounted(() => {
  getList()
  loadSelectOptions()
})

// 方法定义
// 查询出库单列表
const getList = () => {
  loading.value = true
  listOutOrder(queryParams).then(response => {
    outOrderList.value = response.rows || []
    total.value = response.total || 0
    loading.value = false
  }).catch(error => {
    console.error("获取出库单列表失败:", error)
    outOrderList.value = []
    total.value = 0
    loading.value = false
    ElMessage.error("获取数据失败")
  })
}

// 加载下拉选项
const loadSelectOptions = () => {
  // 加载仓库列表
  listAllWarehouse().then(response => {
    warehouseOptions.value = response.data || []
  }).catch(error => {
    console.error("加载仓库列表失败:", error)
    warehouseOptions.value = []
  })
}

// 格式化金额
const formatCurrency = (value) => {
  if (value == null || value === '') return '0.00'
  const num = Number(value)
  if (isNaN(num)) return '0.00'
  return num.toFixed(2).replace(/\B(?=(\d{3})+(?!\d))/g, ',')
}

// 获取仓库名称
const getWarehouseName = (warehouseId) => {
  if (!warehouseId || !warehouseOptions.value.length) return warehouseId || ''
  const warehouse = warehouseOptions.value.find(item => item.warehouseId === warehouseId)
  return warehouse ? warehouse.warehouseName : warehouseId
}

// 获取商品名称
const getProductName = (productId) => {
  if (!productId) return ''
  
  // 先从已加载的商品选项中查找
  if (productOptions.value.length > 0) {
    const product = productOptions.value.find(item => item.productId === productId)
    if (product) {
      return product.productName || product.productCode || product.productId
    }
  }
  
  // 作为后备，直接返回productId
  return productId
}

// 获取出库类型名称
const getOutTypeName = (outType) => {
  const types = {
    '01': '销售出库',
    '02': '调拨出库',
    '03': '退货出库',
    '99': '其他出库'
  }
  return types[outType] || outType || ''
}

// 当仓库选择变化时，加载该仓库的商品库存列表
const handleWarehouseChange = async () => {
  console.log("仓库选择变化触发")
  console.log("选择的仓库ID:", form.warehouseId)
  
  if (form.warehouseId) {
    try {
      // 并行请求库存和商品数据
      const [inventoryResponse, productResponse] = await Promise.all([
        // 获取仓库商品库存
        listInventory({
          pageNum: 1,
          pageSize: 1000,
          warehouseId: form.warehouseId
        }),
        // 获取所有商品信息
        listAllProduct()
      ])
      
      console.log("库存API返回结果:", JSON.stringify(inventoryResponse))
      console.log("商品API返回结果:", JSON.stringify(productResponse))
      
      // 处理响应数据
      const inventoryList = inventoryResponse.rows || inventoryResponse.data || inventoryResponse || []
      const productList = productResponse.data || productResponse.rows || productResponse || []
      
      // 创建商品ID到商品信息的映射
      const productMap = new Map()
      productList.forEach(product => {
        productMap.set(product.productId, product)
      })
      
      // 合并库存和商品数据
      productOptions.value = inventoryList.map(inventory => {
        // 获取对应的商品信息
        const productInfo = productMap.get(inventory.productId) || {}
        
        // 合并数据，商品信息优先级高于库存信息
        return {
          ...inventory,
          ...productInfo,
          // 确保关键字段存在
          productId: inventory.productId,
          availableStock: inventory.availableStock || 0,
          productName: productInfo.productName || inventory.productName || productInfo.productCode || inventory.productCode || inventory.productId || '未知商品',
          productCode: productInfo.productCode || inventory.productCode || '',
          spec: productInfo.spec || inventory.spec || '',
          unit: productInfo.unit || inventory.unit || '',
          price: productInfo.price || inventory.price || 0
        }
      })
      
      console.log("合并后的商品列表数量:", productOptions.value.length)
      console.log("合并后的商品列表:", JSON.stringify(productOptions.value))
    } catch (error) {
      console.error("加载仓库商品库存失败:", JSON.stringify(error))
      productOptions.value = []
      ElMessage.error("加载商品信息失败")
    }
  } else {
    console.log("未选择仓库，清空商品列表")
    productOptions.value = []
  }
}

// 获取商品最大可出库数量
const getMaxQuantity = (productId, warehouseId) => {
  if (!productId || !warehouseId || !productOptions.value.length) return 0
  
  // 从商品选项中查找该商品的库存
  const product = productOptions.value.find(item => item.productId === productId)
  return product ? (product.availableStock || 0) : 0
}

// 检查商品是否已被选择
const isProductSelected = (productId, currentIndex) => {
  if (!form.outOrderItemList || form.outOrderItemList.length === 0) return false
  return form.outOrderItemList.some((item, index) => 
    index !== currentIndex && item.productId === productId
  )
}

// 商品选择变化
const handleProductChange = (row, index) => {
  if (row.productId) {
    // 自动填充商品单价和单位（从库存数据中获取）
    const product = productOptions.value.find(item => item.productId === row.productId)
    if (product) {
      // 使用库存数据中的价格和单位
      row.unitPrice = product.price || 0
      row.unit = product.unit || ''
      // 保存商品名称或回退值
      row.productName = product.productName || product.productCode || product.productId
    }
    // 重置数量为1
    if (!row.quantity) {
      row.quantity = 1
    }
    // 计算金额
    calculateAmount(row, index)
  } else {
    row.unitPrice = null
    row.quantity = null
    row.amount = null
    calculateTotalAmount()
  }
}

// 计算金额
const calculateAmount = (row, index) => {
  if (row.quantity && row.unitPrice) {
    // 计算小计金额
    const quantity = parseFloat(row.quantity) || 0
    const unitPrice = parseFloat(row.unitPrice) || 0
    row.amount = (quantity * unitPrice).toFixed(2)
    
    // 计算总金额
    calculateTotalAmount()
  } else {
    row.amount = null
    calculateTotalAmount()
  }
}

// 计算总金额
const calculateTotalAmount = () => {
  let total = 0
  if (form.outOrderItemList && form.outOrderItemList.length > 0) {
    form.outOrderItemList.forEach(item => {
      if (item.amount) {
        total += parseFloat(item.amount) || 0
      }
    })
  }
  form.totalAmount = total.toFixed(2)
}

// 添加明细行
const addDetail = () => {
  if (!form.outOrderItemList) {
    form.outOrderItemList = []
  }
  form.outOrderItemList.push({
    productId: null,
    quantity: 1,
    unitPrice: null,
    amount: null
  })
}

// 删除明细行
const removeDetail = (index) => {
  if (form.outOrderItemList && form.outOrderItemList.length > index) {
    form.outOrderItemList.splice(index, 1)
    calculateTotalAmount()
  }
}

// 删除选中的明细行
const deleteSelectedDetail = () => {
  if (checkedDetail.value.length === 0) {
    ElMessage.error("请先选择要删除的明细数据")
    return
  }
  
  // 根据索引删除选中的行
  form.outOrderItemList = form.outOrderItemList.filter((item, index) => 
    !checkedDetail.value.includes(index)
  )
  
  checkedDetail.value = []
  calculateTotalAmount()
}

// 明细选择变化
const handleDetailSelectionChange = (selection) => {
  checkedDetail.value = selection.map((item, index) => {
    // 找到该行在原始数组中的索引
    const rowIndex = form.outOrderItemList.findIndex(row => 
      row === item
    )
    return rowIndex
  }).filter(index => index !== -1)
}

// 搜索按钮操作
const handleQuery = () => {
  queryParams.pageNum = 1
  getList()
}

// 重置按钮操作
const resetQuery = () => {
  queryFormRef.value.resetFields()
  handleQuery()
}

// 多选框选中数据
const handleSelectionChange = (selection) => {
  ids.value = selection.map(item => item.outOrderId)
  single.value = selection.length !== 1
  multiple.value = !selection.length
}

// 新增按钮操作
const handleAdd = () => {
  reset()
  loadSelectOptions()
  open.value = true
  title.value = "添加出库单"
  // 默认添加一个明细行
  addDetail()
}

// 修改按钮操作
const handleUpdate = (row) => {
  reset()
  const outOrderId = row.outOrderId || ids.value[0]
  getOutOrder(outOrderId).then(response => {
    Object.assign(form, response.data || {})
    // 确保 outOrderItemList 存在
    if (!form.outOrderItemList) {
      form.outOrderItemList = []
    }
    loadSelectOptions()
    open.value = true
    title.value = "修改出库单"
  }).catch(error => {
    console.error("获取出库单详情失败:", error)
    ElMessage.error("获取出库单详情失败")
  })
}

// 表单重置
const reset = () => {
  Object.assign(form, {
    outOrderId: null,
    warehouseId: null,
    operatorId: null,
    outType: null,
    totalAmount: 0,
    status: "0",
    remark: null,
    outOrderItemList: []
  })
  checkedDetail.value = []
  if (formRef.value) {
    formRef.value.resetFields()
  }
  if (detailTableRef.value) {
    detailTableRef.value.clearSelection()
  }
}

// 取消按钮
const cancel = () => {
  open.value = false
  reset()
}

// 提交表单
const submitForm = () => {
  if (!formRef.value) return
  
  formRef.value.validate((valid) => {
    if (valid) {
      // 验证明细不能为空
      if (!form.outOrderItemList || form.outOrderItemList.length === 0) {
        ElMessage.error("请至少添加一条明细记录")
        return
      }
      
      // 验证所有明细的商品都已选择
      const hasEmptyProduct = form.outOrderItemList.some(item => !item.productId)
      if (hasEmptyProduct) {
        ElMessage.error("请为所有明细选择商品")
        return
      }
      
      // 验证数量是否有效
      const hasInvalidQuantity = form.outOrderItemList.some(item => 
        !item.quantity || item.quantity <= 0
      )
      if (hasInvalidQuantity) {
        ElMessage.error("请为所有明细输入有效的数量")
        return
      }
      
      // 提交数据
      if (form.outOrderId) {
        updateOutOrder(form).then(response => {
          ElMessage.success("修改成功")
          open.value = false
          getList()
        }).catch(error => {
          console.error("修改出库单失败:", error)
          ElMessage.error("修改失败")
        })
      } else {
        addOutOrder(form).then(response => {
          ElMessage.success("新增成功")
          if (response.data && response.data.outOrderId) {
            ElMessageBox({
              title: '成功提示',
              message: `出库单新增成功！出库单号为：${response.data.outOrderId}`,
              type: 'success'
            })
          }
          open.value = false
          getList()
        }).catch(error => {
          console.error("新增出库单失败:", error)
          ElMessage.error("新增失败")
        })
      }
    }
  })
}

// 删除按钮操作
const handleDelete = (row) => {
  const outOrderIds = row.outOrderId || ids.value
  const outOrderCodes = row.outOrderId || outOrderList.value
    .filter(item => outOrderIds.includes(item.outOrderId))
    .map(item => item.outOrderId)
    .join(', ')
    
  ElMessageBox.confirm(`是否确认删除出库单号为"${outOrderCodes}"的数据项？`, '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    return delOutOrder(outOrderIds)
  }).then(() => {
    getList()
    ElMessage.success("删除成功")
  }).catch(error => {
    console.error("删除出库单失败:", error)
    if (error !== 'cancel') {
      ElMessage.error("删除失败")
    }
  })
}

// 导出按钮操作
const handleExport = () => {
  download('warehouse/outOrder/export', {
    ...queryParams
  }, `出库单_${new Date().getTime()}.xlsx`)
}

// 明细查看
const handleDetail = (row) => {
  reset()
  const outOrderId = row.outOrderId
  getOutOrder(outOrderId).then(response => {
    Object.assign(form, response.data || {})
    // 确保 outOrderItemList 存在
    if (!form.outOrderItemList) {
      form.outOrderItemList = []
    }
    detailOpen.value = true
  }).catch(error => {
    console.error("获取出库单详情失败:", error)
    ElMessage.error("获取出库单详情失败")
  })
}

/** 审核按钮操作 */
const handleAudit = (row) => {
  ElMessageBox.confirm(`确认要审核出库单"${row.outOrderId}"吗？审核后将锁定库存。`, '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    return auditOutOrder(row.outOrderId)
  }).then(response => {
    ElMessage.success("审核成功")
    getList()
  }).catch(error => {
    if (error !== 'cancel') {
      console.error("审核出库单失败:", error)
      ElMessage.error(error.response?.data?.msg || "审核失败")
    }
  })
}

/** 取消审核按钮操作 */
const handleCancelAudit = (row) => {
  ElMessageBox.confirm(`确认要取消审核出库单"${row.outOrderId}"吗？取消后将解锁库存。`, '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    return cancelOutOrder(row.outOrderId)
  }).then(response => {
    ElMessage.success("取消审核成功")
    getList()
  }).catch(error => {
    if (error !== 'cancel') {
      console.error("取消审核出库单失败:", error)
      ElMessage.error(error.response?.data?.msg || "取消审核失败")
    }
  })
}

/** 执行出库按钮操作 */
const handleExecute = (row) => {
  console.log("开始执行出库操作，出库单ID:", row.outOrderId)
  console.log("出库单完整信息:", JSON.stringify(row))
  
  ElMessageBox.confirm(`确认要执行出库单"${row.outOrderId}"吗？执行后库存将减少。`, '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    console.log("调用出库API，出库单ID:", row.outOrderId)
    return executeOutOrder(row.outOrderId)
  }).then(response => {
    console.log("出库API返回成功:", JSON.stringify(response))
    ElMessage.success("出库成功")
    getList()
  }).catch(error => {
    if (error === 'cancel') {
      console.log("用户取消了出库操作")
      return
    }
    
    console.error("执行出库单失败:", JSON.stringify(error))
    console.error("错误响应数据:", JSON.stringify(error.response || {}))
    console.error("错误消息:", error.response?.data?.msg || error.message || "未知错误")
    
    // 提供更详细的错误信息
    const errorMsg = error.response?.data?.msg || "出库失败，请联系管理员"
    ElMessage.error(errorMsg)
  })
}


</script>

<style scoped>
.el-table .cell {
  white-space: nowrap;
}

.el-divider {
  margin: 15px 0;
}

.mb8 {
  margin-bottom: 8px;
}

.app-container {
  padding: 20px;
}

.fixed-width {
  min-width: 200px;
}

.small-padding {
  padding: 8px 0;
}

.el-input-group__append {
  padding: 0 10px;
}

.el-descriptions {
  margin-bottom: 20px;
}

.el-tag {
  margin: 2px;
}

.el-select-dropdown__item {
  padding: 8px 12px;
}

:deep(.el-table .el-select) {
  width: 100%;
}

.el-input-number {
  width: 100%;
}
</style>