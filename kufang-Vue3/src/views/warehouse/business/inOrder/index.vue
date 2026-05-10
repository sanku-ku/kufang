<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="入库单号" prop="orderCode">
        <el-input
          v-model="queryParams.orderCode"
          placeholder="请输入入库单号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="供应商编号" prop="supplierId">
        <el-input
          v-model="queryParams.supplierId"
          placeholder="请输入供应商编号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="仓库编号" prop="warehouseId">
        <el-input
          v-model="queryParams.warehouseId"
          placeholder="请输入仓库编号"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="操作人ID" prop="operatorId">
        <el-input
          v-model="queryParams.operatorId"
          placeholder="请输入操作人ID"
          clearable
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="单据状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择状态" clearable>
          <el-option label="未审核" value="未审核" />
          <el-option label="已审核" value="已审核" />
          <el-option label="已入库" value="已入库" />
          <el-option label="已取消" value="已取消" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="Plus"
          @click="handleAdd"
          v-hasPermi="['warehouse:inOrder:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="Edit"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['warehouse:inOrder:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="Delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['warehouse:inOrder:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="Download"
          @click="handleExport"
          v-hasPermi="['warehouse:inOrder:export']"
        >导出</el-button>
      </el-col>
      
      <right-toolbar :showSearch="showSearch" @update:showSearch="showSearch = $event" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="inOrderList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="入库单号" align="center" prop="orderCode" width="180" />
      <el-table-column label="供应商编号" align="center" prop="supplierId" width="120" />
      <el-table-column label="仓库编号" align="center" prop="warehouseId" width="120" />
      <el-table-column label="操作人ID" align="center" prop="operatorId" width="120" />
      <el-table-column label="入库总金额" align="center" prop="totalAmount" width="120">
        <template #default="scope">
          {{ formatCurrency(scope.row.totalAmount) }}
        </template>
      </el-table-column>
      <el-table-column label="单据状态" align="center" prop="status" width="100">
        <template #default="scope">
          <el-tag v-if="scope.row.status === '未审核'" type="warning">未审核</el-tag>
          <el-tag v-else-if="scope.row.status === '已审核'" type="success">已审核</el-tag>
          <el-tag v-else-if="scope.row.status === '已入库'" type="info">已入库</el-tag>
          <el-tag v-else-if="scope.row.status === '已取消'" type="danger">已取消</el-tag>
          <span v-else>{{ scope.row.status }}</span>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" />
      <el-table-column label="创建时间" align="center" prop="createTime" width="160">
        <template #default="scope">
          <span>{{ formatTime(scope.row.createTime) }}</span>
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
            v-hasPermi="['warehouse:inOrder:edit']"
            v-if="scope.row.status === '未审核'"
          >修改</el-button>
          
          <!-- 删除按钮 - 只在未审核状态显示 -->
          <el-button 
            link 
            type="primary" 
            icon="Delete" 
            @click="handleDelete(scope.row)" 
            v-hasPermi="['warehouse:inOrder:remove']"
            v-if="scope.row.status === '未审核'"
          >删除</el-button>
          
          <!-- 详情按钮 - 始终显示 -->
          <el-button 
            link 
            type="success" 
            icon="View" 
            @click="handleView(scope.row)" 
            v-hasPermi="['warehouse:inOrder:query']"
          >详情</el-button>
          
          <!-- 审核按钮 - 只在未审核状态显示 -->
          <el-button 
            link 
            type="warning" 
            icon="Check" 
            @click="handleAudit(scope.row)"
            v-if="scope.row.status === '未审核'"
          >审核</el-button>
          
          <!-- 取消审核按钮 - 只在已审核状态显示 -->
          <el-button 
            link 
            type="info" 
            icon="Close" 
            @click="handleCancelAudit(scope.row)" 
            v-hasPermi="['warehouse:inOrder:audit']"
            v-if="scope.row.status === '已审核'"
          >取消审核</el-button>
          
          <!-- 执行入库按钮 - 只在已审核状态显示 -->
          <el-button 
            link 
            type="success" 
            icon="Box" 
            @click="handleExecute(scope.row)" 
            v-hasPermi="['warehouse:inOrder:execute']"
            v-if="scope.row.status === '已审核'"
          >入库</el-button>
        </template>
      </el-table-column>
    </el-table>
    
    <pagination
  v-show="total > 0"
  :total="total"
  :page.sync="queryParams.pageNum"
  :limit.sync="queryParams.pageSize"
  @pagination="getList"
/>

    <!-- 添加或修改入库管理对话框 -->
    <el-dialog :title="title" v-model="open" width="800px" append-to-body>
      <el-form ref="inOrderRef" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="入库单号" prop="orderCode" v-if="form.orderCode">
          <el-input v-model="form.orderCode" placeholder="入库单号" disabled />
        </el-form-item>
        <el-row>
          <el-col :span="12">
            <el-form-item label="供应商" prop="supplierId">
              <el-select 
                v-model="form.supplierId" 
                placeholder="请选择供应商" 
                filterable
                style="width: 100%"
              >
                <el-option
                  v-for="item in supplierOptions"
                  :key="item.supplierId"
                  :label="`${item.supplierName} (${item.supplierId})`"
                  :value="item.supplierId"
                >
                  <span style="float: left">{{ item.supplierName }}</span>
                  <span style="float: right; color: #8492a6; font-size: 13px">
                    {{ item.supplierId }}
                  </span>
                </el-option>
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="仓库" prop="warehouseId">
              <el-select 
                v-model="form.warehouseId" 
                placeholder="请选择仓库" 
                filterable
                style="width: 100%"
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
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="操作人" prop="operatorId">
              <el-input v-model="form.operatorId" placeholder="请输入操作人ID" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="单据状态" prop="status">
              <el-select v-model="form.status" placeholder="请选择状态" style="width: 100%">
                <el-option label="未审核" value="未审核" />
                <el-option label="已审核" value="已审核" />
                <el-option label="已入库" value="已入库" />
                <el-option label="已取消" value="已取消" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="入库总金额" prop="totalAmount">
          <el-input v-model="form.totalAmount" placeholder="系统自动计算" disabled>
            <template #append>元</template>
          </el-input>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入备注" :rows="2" />
        </el-form-item>
        
        <el-divider content-position="center">入库单明细信息</el-divider>
        
        <el-row :gutter="10" class="mb8">
          <el-col :span="1.5">
            <el-button type="primary" icon="Plus" @click="handleAddInOrderItem" size="small">添加明细</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button type="danger" icon="Delete" @click="handleDeleteInOrderItem" size="small" :disabled="checkedInOrderItem.length === 0">删除明细</el-button>
          </el-col>
          <el-col :span="1.5" :offset="16">
            <div style="text-align: right; padding-top: 8px; font-weight: bold;">
              总金额: {{ formatCurrency(form.totalAmount || 0) }}
            </div>
          </el-col>
        </el-row>
        
        <el-table 
          :data="inOrderItemList" 
          :row-class-name="rowInOrderItemIndex" 
          @selection-change="handleInOrderItemSelectionChange" 
          ref="inOrderItem"
          border
          size="small"
          style="width: 100%"
        >
          <el-table-column type="selection" width="50" align="center" />
          <el-table-column label="序号" align="center" prop="index" width="60" fixed/>
          <el-table-column label="商品" prop="productId" width="180">
            <template #default="scope">
              <el-select 
                v-model="scope.row.productId" 
                placeholder="请选择商品" 
                filterable
                style="width: 100%"
                size="small"
                @change="handleProductChange(scope.row)"
              >
                <el-option
                  v-for="item in productOptions"
                  :key="item.productId"
                  :label="`${item.productName} (${item.productId})`"
                  :value="item.productId"
                >
                  <div style="display: flex; justify-content: space-between; align-items: center">
                    <div style="text-align: left">
                      <div>{{ item.productName }}</div>
                      <div style="font-size: 12px; color: #999">
                        规格: {{ item.spec || '无' }} | 单位: {{ item.unit || '无' }}
                      </div>
                    </div>
                    <div style="text-align: right; font-size: 12px; color: #409eff">
                      ¥{{ item.price }}
                    </div>
                  </div>
                </el-option>
              </el-select>
            </template>
          </el-table-column>
          
          <el-table-column label="入库数量" prop="quantity" width="120">
            <template #default="scope">
              <el-input 
                v-model="scope.row.quantity" 
                placeholder="请输入数量" 
                size="small"
                type="number"
                min="1"
                @blur="calculateAmount(scope.row)"
                @change="calculateTotalAmount"
              />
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
                @blur="calculateAmount(scope.row)"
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
              <el-button link type="danger" icon="Delete" @click="handleRemoveInOrderItem(scope.$index)"></el-button>
            </template>
          </el-table-column>
        </el-table>
        
        <div style="margin-top: 10px; color: #999; font-size: 12px;">
          提示：请至少添加一条明细记录。小计金额 = 入库数量 × 单价
        </div>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="cancel">取 消</el-button>
          <el-button type="primary" @click="submitForm" :loading="submitLoading">确 定</el-button>
        </div>
      </template>
    </el-dialog>
    
    <!-- 入库单详情对话框 -->
    <el-dialog title="入库单详情" v-model="detailOpen" width="900px" append-to-body>
      <el-descriptions :column="2" border>
        <el-descriptions-item label="入库单号">{{ detailForm.orderCode }}</el-descriptions-item>
        <el-descriptions-item label="技术ID">{{ detailForm.inOrderId }}</el-descriptions-item>
        <el-descriptions-item label="供应商编号">{{ detailForm.supplierId }}</el-descriptions-item>
        <el-descriptions-item label="仓库编号">{{ detailForm.warehouseId }}</el-descriptions-item>
        <el-descriptions-item label="操作人ID">{{ detailForm.operatorId }}</el-descriptions-item>
        <el-descriptions-item label="单据状态">
          <el-tag v-if="detailForm.status === '未审核'" type="warning">未审核</el-tag>
          <el-tag v-else-if="detailForm.status === '已审核'" type="success">已审核</el-tag>
          <el-tag v-else-if="detailForm.status === '已入库'" type="info">已入库</el-tag>
          <el-tag v-else-if="detailForm.status === '已取消'" type="danger">已取消</el-tag>
          <span v-else>{{ detailForm.status }}</span>
        </el-descriptions-item>
        <el-descriptions-item label="入库总金额">{{ formatCurrency(detailForm.totalAmount) }}</el-descriptions-item>
        <el-descriptions-item label="创建时间">{{ formatTime(detailForm.createTime) }}</el-descriptions-item>
        <el-descriptions-item label="备注" :span="2">{{ detailForm.remark || '无' }}</el-descriptions-item>
      </el-descriptions>
      
      <el-divider content-position="center">入库单明细</el-divider>
      
      <el-table :data="detailForm.inOrderItemList" border size="small" style="width: 100%">
        <el-table-column label="序号" align="center" width="60" type="index" />
        <el-table-column label="商品编号" align="center" prop="productId" width="120" />
        <el-table-column label="商品名称" align="center" width="180">
          <template #default="scope">
            {{ getProductName(scope.row.productId) }}
          </template>
        </el-table-column>
        <el-table-column label="入库数量" align="center" prop="quantity" width="100" />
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
        <el-table-column label="创建时间" align="center" prop="createTime" width="160">
          <template #default="scope">
            {{ formatTime(scope.row.createTime) }}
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

<script setup name="InOrder">
import { ref, reactive, toRefs, getCurrentInstance } from 'vue'
import { listInOrder, getInOrder, delInOrder, addInOrder, updateInOrder, getSelectData, executeInOrder } from "@/api/warehouse/inOrder"

const { proxy } = getCurrentInstance()

const inOrderList = ref([])
const inOrderItemList = ref([])
const open = ref(false)
const detailOpen = ref(false)
const loading = ref(true)
const submitLoading = ref(false)
const showSearch = ref(true)
const ids = ref([])
const checkedInOrderItem = ref([])
const single = ref(true)
const multiple = ref(true)
const total = ref(0)
const title = ref("")

const productOptions = ref([])
const warehouseOptions = ref([])
const supplierOptions = ref([])

const data = reactive({
  form: {},
  detailForm: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    orderCode: null,
    supplierId: null,
    warehouseId: null,
    operatorId: null,
    totalAmount: null,
    status: null,
  },
  rules: {
    supplierId: [
      { required: true, message: "供应商不能为空", trigger: "change" }
    ],
    warehouseId: [
      { required: true, message: "仓库不能为空", trigger: "change" }
    ],
    operatorId: [
      { required: true, message: "操作人ID不能为空", trigger: "blur" }
    ],
    status: [
      { required: true, message: "单据状态不能为空", trigger: "change" }
    ]
  }
})

const { queryParams, form, detailForm, rules } = toRefs(data)

function loadSelectData() {
  getSelectData().then(response => {
    if (response.data) {
      productOptions.value = response.data.productList || []
      warehouseOptions.value = response.data.warehouseList || []
      supplierOptions.value = response.data.supplierList || []
    }
  }).catch(error => {
    console.error('加载下拉数据失败:', error)
    proxy.$modal.msgError("加载下拉数据失败")
  })
}

function formatCurrency(value) {
  if (value == null || value === '') return '0.00'
  const num = Number(value)
  if (isNaN(num)) return '0.00'
  return num.toFixed(2).replace(/\B(?=(\d{3})+(?!\d))/g, ',')
}

function formatTime(time) {
  if (!time) return ''
  return proxy.parseTime(time, '{y}-{m}-{d} {h}:{i}:{s}')
}

function getProductName(productId) {
  if (!productId || !productOptions.value.length) return productId
  const product = productOptions.value.find(item => item.productId === productId)
  return product ? product.productName : productId
}

function getList() {
  loading.value = true
  listInOrder(queryParams.value).then(response => {
    inOrderList.value = response.rows
    total.value = response.total
    loading.value = false
  }).catch(() => {
    loading.value = false
  })
}

function handleQuery() {
  queryParams.value.pageNum = 1
  getList()
}

function resetQuery() {
  proxy.resetForm("queryRef")
  handleQuery()
}

function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.inOrderId)
  single.value = selection.length !== 1
  multiple.value = !selection.length
}

function handleAdd() {
  reset()
  loadSelectData()
  open.value = true
  title.value = "添加入库单"
}

function handleUpdate(row) {
  reset()
  const _inOrderId = row.inOrderId || ids.value[0]
  getInOrder(_inOrderId).then(response => {
    form.value = response.data
    inOrderItemList.value = response.data.inOrderItemList || []
    loadSelectData()
    open.value = true
    title.value = "修改入库单"
  })
}

function handleView(row) {
  getInOrder(row.inOrderId).then(response => {
    detailForm.value = response.data
    if (!detailForm.value.inOrderItemList) {
      detailForm.value.inOrderItemList = []
    }
    detailOpen.value = true
  })
}

/** 审核按钮操作 */
function handleAudit(row) {
  proxy.$modal.confirm(`确认要审核入库单"${row.orderCode}"吗？`).then(() => {
    return proxy.$http.post(`/warehouse/inOrder/audit/${row.inOrderId}`)
  }).then(response => {
    proxy.$modal.msgSuccess("审核成功")
    getList()
  }).catch(() => {})
}

/** 取消审核按钮操作 */
function handleCancelAudit(row) {
  proxy.$modal.confirm(`确认要取消审核入库单"${row.orderCode}"吗？`).then(() => {
    return proxy.$http.post(`/warehouse/inOrder/cancel/${row.inOrderId}`)
  }).then(response => {
    proxy.$modal.msgSuccess("取消审核成功")
    getList()
  }).catch(() => {})
}

/** 执行入库按钮操作 */
function handleExecute(row) {
  console.log('按钮被点击，row:', row);
  console.log('inOrderId:', row.inOrderId);
  console.log('executeInOrder函数:', executeInOrder);
  
  proxy.$modal.confirm(`确认要执行入库单"${row.orderCode}"吗？执行后库存将增加。`).then(() => {
    console.log('开始调用API...');
    return executeInOrder(row.inOrderId);
  }).then(response => {
    console.log('API响应:', response);
    proxy.$modal.msgSuccess("入库成功")
    getList()
  }).catch((error) => {
    console.error('API错误:', error);
    proxy.$modal.msgError("入库失败")
  })
}

function submitForm() {
  proxy.$refs["inOrderRef"].validate(valid => {
    if (valid) {
      if (inOrderItemList.value.length === 0) {
        proxy.$modal.msgError("请至少添加一条明细记录")
        return
      }
      
      const invalidItems = inOrderItemList.value.filter(item => 
        !item.productId || !item.quantity || !item.unitPrice
      )
      
      if (invalidItems.length > 0) {
        proxy.$modal.msgError("请完善明细信息，确保商品编号、数量、单价都已填写")
        return
      }
      
      submitLoading.value = true
      
      calculateTotalAmount()
      
      form.value.inOrderItemList = inOrderItemList.value
      
      if (form.value.inOrderId != null) {
        updateInOrder(form.value).then(response => {
          proxy.$modal.msgSuccess("修改成功")
          open.value = false
          getList()
        }).finally(() => {
          submitLoading.value = false
        })
      } else {
        addInOrder(form.value).then(response => {
          proxy.$modal.msgSuccess("新增成功")
          if (response.data && response.data.orderCode) {
            proxy.$modal.msgBox({
              title: '成功提示',
              message: `入库单新增成功！入库单号为：${response.data.orderCode}`,
              type: 'success'
            })
          }
          open.value = false
          getList()
        }).finally(() => {
          submitLoading.value = false
        })
      }
    }
  })
}

function cancel() {
  open.value = false
  reset()
}

function reset() {
  form.value = {
    inOrderId: null,
    orderCode: null,
    supplierId: null,
    warehouseId: null,
    operatorId: null,
    totalAmount: 0.00,
    status: "未审核",
    remark: null,
    createBy: null,
    createTime: null,
    updateBy: null,
    updateTime: null,
    delFlag: null
  }
  inOrderItemList.value = []
  checkedInOrderItem.value = []
  if (proxy.$refs['inOrderItem']) {
    proxy.$refs['inOrderItem'].clearSelection()
  }
  proxy.resetForm("inOrderRef")
  submitLoading.value = false
}

function handleDelete(row) {
  const _inOrderIds = row.inOrderId || ids.value
  const orderCodes = row.orderCode || inOrderList.value
    .filter(item => _inOrderIds.includes(item.inOrderId))
    .map(item => item.orderCode)
    .join(', ')
    
  proxy.$modal.confirm(`是否确认删除入库单号为"${orderCodes}"的数据项？`).then(() => {
    return delInOrder(_inOrderIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess("删除成功")
  }).catch(() => {})
}

function rowInOrderItemIndex({ row, rowIndex }) {
  row.index = rowIndex + 1
}

function calculateAmount(row) {
  if (row.quantity && row.unitPrice) {
    try {
      const quantity = parseFloat(row.quantity)
      const unitPrice = parseFloat(row.unitPrice)
      
      if (!isNaN(quantity) && !isNaN(unitPrice) && quantity > 0 && unitPrice >= 0) {
        row.amount = (quantity * unitPrice).toFixed(2)
      } else {
        row.amount = '0.00'
      }
    } catch (e) {
      console.error("计算金额出错:", e)
      row.amount = '0.00'
    }
  } else {
    row.amount = '0.00'
  }
}

function calculateTotalAmount() {
  let total = 0
  inOrderItemList.value.forEach(item => {
    if (item.amount) {
      total += parseFloat(item.amount)
    }
  })
  form.value.totalAmount = total.toFixed(2)
}

function handleProductChange(row) {
  if (row.productId) {
    const selectedProduct = productOptions.value.find(p => p.productId === row.productId)
    if (selectedProduct && selectedProduct.price) {
      row.unitPrice = selectedProduct.price
      calculateAmount(row)
      calculateTotalAmount()
    }
  }
}

function handleAddInOrderItem() {
  const newItem = {
    productId: "",
    quantity: "",
    unitPrice: "",
    amount: "0.00"
  }
  inOrderItemList.value.push(newItem)
}

function handleDeleteInOrderItem() {
  if (checkedInOrderItem.value.length === 0) {
    proxy.$modal.msgError("请先选择要删除的入库单明细数据")
    return
  }
  
  inOrderItemList.value = inOrderItemList.value.filter(
    item => !checkedInOrderItem.value.includes(item.index)
  )
  
  inOrderItemList.value.forEach((item, index) => {
    item.index = index + 1
  })
  
  checkedInOrderItem.value = []
  calculateTotalAmount()
}

function handleRemoveInOrderItem(index) {
  inOrderItemList.value.splice(index, 1)
  
  inOrderItemList.value.forEach((item, idx) => {
    item.index = idx + 1
  })
  
  calculateTotalAmount()
}

function handleInOrderItemSelectionChange(selection) {
  checkedInOrderItem.value = selection.map(item => item.index)
}

function handleExport() {
  proxy.download('warehouse/inOrder/export', {
    ...queryParams.value
  }, `入库单_${new Date().getTime()}.xlsx`)
}

getList()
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
</style>