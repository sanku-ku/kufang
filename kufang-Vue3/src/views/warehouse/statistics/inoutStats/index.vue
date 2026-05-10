<template>
    <div class="bigbox" ref="inoutRef">模板</div>
</template>

<script setup>
import * as echarts from "echarts"
import { ref, onMounted } from "vue"
import {listInOrder} from "@/api/warehouse/inOrder"
import {listOutOrder} from "@/api/warehouse/outOrder"
const inoutRef = ref(null)
onMounted(async() => {
    let chartData = []
    let originalData = []
    try {
        // 查询入库数据（设置较大的分页参数获取所有数据）
        let enter=await listInOrder({ pageNum: 1, pageSize: 1000 })
        // 查询出库数据（设置较大的分页参数获取所有数据）
        let order=await listOutOrder({ pageNum: 1, pageSize: 1000 })
        
        // 检查API返回数据结构
        const enterRows = enter?.rows || []
        const orderRows = order?.rows || []
        console.log('入库数据行数:', enterRows.length)
        console.log('出库数据行数:', orderRows.length)
        
        // 如果没有数据，使用空数组继续处理
        if (enterRows.length === 0 && orderRows.length === 0) {
            console.log('没有出入库数据')
            chartData = []
        } else {
            // 分别统计每天的入库和出库金额
            const inDailyStats = new Map() // 存储每天的入库总金额
            const outDailyStats = new Map() // 存储每天的出库总金额
            
            // 统计入库数据：按日期分组，计算每天的总金额
            enterRows.forEach(item => {
                if (item && item.createTime && item.totalAmount) {
                    let date = item.createTime.substr(0, 10)
                    let amount = Number(item.totalAmount) || 0
                    
                    if (inDailyStats.has(date)) {
                        inDailyStats.set(date, inDailyStats.get(date) + amount)
                    } else {
                        inDailyStats.set(date, amount)
                    }
                }
            })
            console.log('入库每日统计:', Array.from(inDailyStats.entries()))
            
            // 统计出库数据：按日期分组，计算每天的总金额
            orderRows.forEach(item => {
                if (item && item.createTime && item.totalAmount) {
                    let date = item.createTime.substr(0, 10)
                    let amount = Number(item.totalAmount) || 0
                    
                    if (outDailyStats.has(date)) {
                        outDailyStats.set(date, outDailyStats.get(date) + amount)
                    } else {
                        outDailyStats.set(date, amount)
                    }
                }
            })
            console.log('出库每日统计:', Array.from(outDailyStats.entries()))
            
            // 合并数据：确保每一天都有完整的出入库记录
            const allDates = new Set()
            
            // 收集所有日期
            inDailyStats.forEach((value, date) => allDates.add(date))
            outDailyStats.forEach((value, date) => allDates.add(date))
            
            // 转换为数组并按日期排序
            const sortedDates = Array.from(allDates).sort((a, b) => new Date(a) - new Date(b))
            
            // 构建最终的图表数据
            chartData = sortedDates.map(date => {
                return {
                    date: date,
                    inAmount: inDailyStats.get(date) || 0,
                    outAmount: outDailyStats.get(date) || 0
                }
            })
            console.log('最终图表数据:', chartData)
        }
        
        // 如果没有有效数据，使用默认数据
        if (chartData.length === 0) {
            console.log('没有有效数据，使用默认数据')
            chartData = [
                { date: '暂无数据', inAmount: 0, outAmount: 0 }
            ]
        }
        
        // 模拟数据
        originalData = chartData
    } catch (error) {
        console.error('获取出入库数据失败:', error)
        // 发生错误时使用默认数据
        chartData = [
            { date: '数据加载失败', inAmount: 0, outAmount: 0 }
        ]
        originalData = chartData
    }

    let currentData = [...originalData];
    function renderChart() {
        const dates = currentData.map(item => item.date);
        const inAmounts = currentData.map(item => item.inAmount);
        const outAmounts = currentData.map(item => item.outAmount);
        let myCharts = echarts.init(inoutRef.value)
        const option = {
            title: {
                text: '出入库统计'
            },
            tooltip: {
                trigger: 'axis',
                axisPointer: {
                    type: 'shadow'
                }
            },
            legend: {
                data: ['入库金额', '出库金额']
            },
            grid: {
                left: '10%',
                right: '10%',
                bottom: '10%',
                top:"10%",
                containLabel: true
            },
            xAxis: {
                type: 'category',
                data: dates
            },
            yAxis: {
                type: 'value'
            },
            series: [
                {
                    name: '入库金额',
                    type: 'bar',
                    data: inAmounts
                },
                {
                    name: '出库金额',
                    type: 'bar',
                    data: outAmounts
                }
            ]
        };
        myCharts.setOption(option)
        window.addEventListener('resize', () => {
            myCharts.resize()
        })
    }

    // 初始渲染图表
    renderChart();
})
</script>

<style scoped>
.bigbox {
    height: 50.8rem;
}
</style>