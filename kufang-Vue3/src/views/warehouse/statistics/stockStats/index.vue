<template>
    <div class="bigbox">
        <div v-for="warehouse in warehouseList" :key="warehouse.warehouseId" class="warehouse-section">
            <h2 class="warehouse-title">{{ warehouse.warehouseName }}</h2>
            <div class="charts-container">
                <div class="chart-item">
                    <h3 class="chart-title">库存金额</h3>
                    <div :ref="el => warehouse.amountChartRef = el" class="chart"></div>
                </div>
                <div class="chart-item">
                    <h3 class="chart-title">库存数量</h3>
                    <div :ref="el => warehouse.stockChartRef = el" class="chart"></div>
                </div>
            </div>
        </div>
        <div v-if="warehouseList.length === 0" class="no-data">
            <h2>暂无库存数据</h2>
        </div>
    </div>
</template>

<script setup>
import * as echarts from "echarts"
import { ref, onMounted, watchEffect } from "vue"
import { listInventory } from "@/api/warehouse/inventory"
import { listAllWarehouse } from "@/api/warehouse/warehouse"
import { listAllProduct } from "@/api/warehouse/product"

const warehouseList = ref([])
const chartInstances = ref([])
// 真实仓库列表
const realWarehouseList = ref([])
const warehouseMap = ref(new Map())
// 真实商品列表
const realProductList = ref([])
const productMap = ref(new Map())

// 初始化图表
const initCharts = async () => {
    console.log('开始初始化图表...')
    
    try {
        // 同时获取仓库列表、商品列表和库存数据
        console.log('开始调用API获取数据...')
        const [warehouseData, productData, inventoryData] = await Promise.all([
            listAllWarehouse(),
            listAllProduct(),
            listInventory({ pageNum: 1, pageSize: 1000 })
        ])
        
        // 处理仓库数据
        realWarehouseList.value = warehouseData.data || []
        console.log('仓库列表数据:', realWarehouseList.value)
        
        // 构建仓库映射
        warehouseMap.value.clear()
        realWarehouseList.value.forEach(warehouse => {
            if (warehouse && warehouse.warehouseId) {
                warehouseMap.value.set(String(warehouse.warehouseId), warehouse)
            }
        })
        console.log('仓库映射:', warehouseMap.value)
        
        // 处理商品数据
        realProductList.value = productData.data || []
        console.log('商品列表数据:', realProductList.value)
        
        // 构建商品映射
        productMap.value.clear()
        realProductList.value.forEach(product => {
            if (product && product.productId) {
                productMap.value.set(String(product.productId), product)
            }
        })
        console.log('商品映射:', productMap.value)
        
        // 处理库存数据
        const inventoryRows = inventoryData?.rows || []
        console.log('库存数据行数:', inventoryRows.length)
        
        // 按仓库分组处理库存数据，直接使用库存中的商品名称
        let tempWarehouseMap = new Map()
        inventoryRows.forEach((item, index) => {
            if (item) {
                // 直接使用API返回的数据字段（根据后端实体类字段）
                // 从真实API获取的数据应该包含这些字段
                const warehouseId = item.warehouseId || `仓库${index}`
                
                // 获取真实的仓库名称
                const warehouseIdStr = String(warehouseId)
                const realWarehouse = warehouseMap.value.get(warehouseIdStr)
                const warehouseName = realWarehouse?.warehouseName || item.warehouseName || `未知仓库${index}`
                
                const productId = item.productId
                const productIdStr = String(productId)
                const realProduct = productMap.value.get(productIdStr)
                // 使用真实的商品名称
                const productName = realProduct?.productName || item.productName || `商品${index}`
                const stockNum = item.stockNum || 0
                // 使用真实的商品价格，如果没有则使用1.0作为默认值
                const price = realProduct?.price || item.price || 1.0
                const amount = stockNum * price
                
                // 获取仓库数据，如果不存在则创建
                if (!tempWarehouseMap.has(warehouseId)) {
                    tempWarehouseMap.set(warehouseId, {
                        warehouseId,
                        warehouseName,
                        products: new Map()
                    })
                }
                
                const warehouse = tempWarehouseMap.get(warehouseId)
                
                // 更新商品在仓库中的库存数据
                if (!warehouse.products.has(productName)) {
                    warehouse.products.set(productName, {
                        name: productName,
                        stockNum: 0,
                        amount: 0
                    })
                }
                
                const productData = warehouse.products.get(productName)
                productData.stockNum += stockNum
                productData.amount += amount
            }
        })
        
        console.log('按仓库分组完成，仓库数量:', tempWarehouseMap.size)
        
        // 转换为组件需要的数据格式
        warehouseList.value = Array.from(tempWarehouseMap.values()).map(warehouse => {
            // 准备金额饼图数据
            const amountData = Array.from(warehouse.products.values())
                .filter(product => product.amount > 0)
                .map(product => ({
                    name: product.name,
                    value: product.amount
                }))
            
            // 准备库存数量饼图数据
            const stockData = Array.from(warehouse.products.values())
                .filter(product => product.stockNum > 0)
                .map(product => ({
                    name: product.name,
                    value: product.stockNum
                }))
            
            return {
                ...warehouse,
                amountData: amountData.length > 0 ? amountData : [{name: '暂无数据', value: 1}],
                stockData: stockData.length > 0 ? stockData : [{name: '暂无数据', value: 1}]
            }
        })
        
        console.log('仓库列表数据:', warehouseList.value)
        
    } catch (error) {
        console.error('图表初始化失败:', error)
    }
}

// 创建图表
const createCharts = () => {
    // 销毁之前的图表实例
    chartInstances.value.forEach(chart => {
        chart.dispose()
    })
    chartInstances.value = []
    
    // 为每个仓库创建图表
    warehouseList.value.forEach(warehouse => {
        // 创建金额饼图
        if (warehouse.amountChartRef) {
            const amountChart = echarts.init(warehouse.amountChartRef)
            amountChart.setOption({
                tooltip: {
                    trigger: 'item',
                    formatter: '{a} <br/>{b} : {c} 元 ({d}%)'
                },
                toolbox: {
                    show: true,
                    feature: {
                        mark: { show: true },
                        dataView: { show: true, readOnly: false },
                        restore: { show: true },
                        saveAsImage: { show: true }
                    }
                },
                series: [
                    {
                        name: '库存金额',
                        type: 'pie',
                        radius: ['40%', '70%'],
                        avoidLabelOverlap: false,
                        itemStyle: {
                            borderRadius: 5,
                            borderColor: '#fff',
                            borderWidth: 2
                        },
                        label: {
                            show: true,
                            formatter: '{b}: {d}%'
                        },
                        emphasis: {
                            label: {
                                show: true,
                                fontSize: '16',
                                fontWeight: 'bold'
                            }
                        },
                        labelLine: {
                            show: true
                        },
                        data: warehouse.amountData
                    }
                ]
            })
            chartInstances.value.push(amountChart)
        }
        
        // 创建库存数量饼图
        if (warehouse.stockChartRef) {
            const stockChart = echarts.init(warehouse.stockChartRef)
            stockChart.setOption({
                tooltip: {
                    trigger: 'item',
                    formatter: '{a} <br/>{b} : {c} 件 ({d}%)'
                },
                toolbox: {
                    show: true,
                    feature: {
                        mark: { show: true },
                        dataView: { show: true, readOnly: false },
                        restore: { show: true },
                        saveAsImage: { show: true }
                    }
                },
                series: [
                    {
                        name: '库存数量',
                        type: 'pie',
                        radius: ['40%', '70%'],
                        avoidLabelOverlap: false,
                        itemStyle: {
                            borderRadius: 5,
                            borderColor: '#fff',
                            borderWidth: 2
                        },
                        label: {
                            show: true,
                            formatter: '{b}: {d}%'
                        },
                        emphasis: {
                            label: {
                                show: true,
                                fontSize: '16',
                                fontWeight: 'bold'
                            }
                        },
                        labelLine: {
                            show: true
                        },
                        data: warehouse.stockData
                    }
                ]
            })
            chartInstances.value.push(stockChart)
        }
    })
}

// 监听窗口大小变化，调整图表大小
const handleResize = () => {
    chartInstances.value.forEach(chart => {
        chart.resize()
    })
}

onMounted(async () => {
    await initCharts()
    // 等待DOM更新后创建图表
    setTimeout(() => {
        createCharts()
    }, 0)
    
    window.addEventListener('resize', handleResize)
})

// 监听仓库列表变化，重新创建图表
watchEffect(() => {
    if (warehouseList.value.length > 0) {
        setTimeout(() => {
            createCharts()
        }, 0)
    }
})

</script>

<style scoped>
.bigbox {
    padding: 20px;
    min-height: 100vh;
    background-color: #f5f7fa;
}

.warehouse-section {
    margin-bottom: 40px;
    padding: 20px;
    background-color: #fff;
    border-radius: 8px;
    box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
}

.warehouse-title {
    margin: 0 0 20px 0;
    font-size: 24px;
    color: #333;
    text-align: center;
    border-bottom: 2px solid #409eff;
    padding-bottom: 10px;
}

.charts-container {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
}

.chart-item {
    flex: 1;
    min-width: 400px;
}

.chart-title {
    margin: 0 0 10px 0;
    font-size: 18px;
    color: #606266;
    text-align: center;
}

.chart {
    height: 400px;
}

.no-data {
    text-align: center;
    padding: 100px 0;
    color: #909399;
}

.no-data h2 {
    font-size: 24px;
    margin: 0;
}
</style>