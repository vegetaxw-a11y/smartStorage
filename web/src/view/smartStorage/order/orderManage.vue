<template>
  <div>
    <ssss></ssss>
    <div class="search-term">
      <el-form :inline="true"
               class="demo-form-inline">
        <el-form-item label="用户名">
          <el-input v-model="searchInfo"
                    placeholder="输入搜索的名称"></el-input>
        </el-form-item>
        <el-form-item label="">
          <el-button type="primary"
                     @click="downloadFile()">下载通过申请名单</el-button>
        </el-form-item>

      </el-form>

    </div>
    <el-table :data="tableData.filter(data => !searchInfo || data.SysUser.nickName.toLowerCase().includes(searchInfo.toLowerCase()))"
              border
              ref="
              multipleTable"
              stripe
              style="width: 100%"
              tooltip-effect="dark">
      <el-table-column label="订货时间"
                       width="100">
        <template slot-scope="scope">{{scope.row.CreatedAt|formatDate}}</template>
      </el-table-column>
      <el-table-column label="订单编号"
                       prop="orderId"
                       width="120"></el-table-column>

      <el-table-column label="用户昵称"
                       prop="SysUser.nickName"
                       width="120"></el-table-column>
      <el-table-column label="取货名称"
                       prop="SmartStorageProduct.productName"
                       width="120"></el-table-column>
      <el-table-column label="数量"
                       width="210">
        <template slot-scope="scope">
          <el-input-number v-model="scope.row.orderNumber"
                           id="ordernum"></el-input-number>
          <el-button @click="changeOrder(scope.row)"
                     size="mini"
                     :disabled="scope.row.orderStatus=='10'"
                     type="primary">修改</el-button>
        </template>

      </el-table-column>
      <el-table-column label="订单状态"
                       sortable
                       :formatter="formatStatus"
                       prop="orderStatus"
                       width="100"></el-table-column>
      <el-table-column label="操作"
                       width="400">
        <template slot-scope="scope">
          <el-button @click="passOrder(scope.row)"
                     size="mini"
                     :disabled="scope.row.orderStatus!='-1' && scope.row.orderStatus!='1'"
                     type="primary">审核通过</el-button>
          <el-button @click="passAllOrder(scope.row)"
                     size="mini"
                     :disabled="scope.row.orderStatus!='-1' && scope.row.orderStatus!='1'"
                     type="primary">全部审核通过</el-button>
          <el-popover placement="top"
                      v-model="orderCancelVisible[scope.$index]"
                      width="160">
            <p>确定取消该货品申请吗？</p>
            <div style="text-align: right; margin: 0">

              <el-button @click="deleteOrder(scope.row);orderCancelVisible[scope.$index]=false"
                         size="mini"
                         type="primary">确定</el-button>
            </div>
            <el-button slot="reference"
                       size="mini"
                       :disabled="scope.row.orderStatus=='10'"
                       type="danger">取消货品</el-button>
          </el-popover>
          <el-popover placement="top"
                      v-model="orderCancelAll[scope.$index]"
                      width="160">
            <p>确定取消该订单申请吗？</p>
            <div style="text-align: right; margin: 0">

              <el-button @click="deleteAllOrder(scope.row);orderCancelAll[scope.$index]=false"
                         size="mini"
                         type="primary">确定</el-button>
            </div>
            <el-button slot="reference"
                       size="mini"
                       :disabled="scope.row.orderStatus=='10'"
                       type="danger">取消全部订单</el-button>
          </el-popover>
        </template>
      </el-table-column>
    </el-table>
    <el-pagination :current-page="page"
                   :page-size="pageSize"
                   :page-sizes="[10,50,100]"
                   :style="{float:'right',padding:'20px'}"
                   :total="total"
                   @current-change="handleCurrentChange"
                   @size-change="handleSizeChange"
                   layout="total, sizes, prev, pager, next, jumper">
    </el-pagination>
  </div>
</template>
<script>
import {
  createSmartStorageOrder,
  deleteSmartStorageOrder,
  deleteSmartStorageOrderByIds,
  updateSmartStorageOrder,
  findSmartStorageOrder,
  getSmartStorageOrderList,
  getAllOrderList,
  updateSmartStorageOrderStatus,
} from '@/api/smartStorageOrder'
import smartStorageSystemStatus from '@/view/userkit/smartStorageSystemStatusAdmin'
import { formatTimeToStr } from '@/utils/data'
import infoList from '@/components/mixins/infoList'
import axios from 'axios'
export default {
  name: 'orderManage',
  mixins: [infoList],
  components: {
    ssss: smartStorageSystemStatus,
  },
  data() {
    return {
      listApi: getAllOrderList,
      orderCancelVisible: [],
      orderCancelAll: [],
      searchInfo: '',
    }
  },
  computed: {},
  filters: {
    formatDate: function (time) {
      if (time != null && time != '') {
        var date = new Date(time)
        return formatTimeToStr(date, 'yyyy-MM-dd hh:mm:ss')
      } else {
        return ''
      }
    },
  },
  methods: {
    downloadFile() {
      const formData = new FormData()
      //附带token
      formData.append('token', sessionStorage.getItem('token'))
      //附带blob请求头
      //也可以附带自己的参数
      formData.append('responseType', 'blob')
      axios({
        method: 'post',
        url: '/api/ssss/getStorageLog',
      }).then((res) => {
        let blob = new Blob(['\ufeff' + res.data], {
          //因为我实例传输的是csv格式的，按照需求改动
          type: 'text/csv,charset=UTF-8',
        })
        let a = document.createElement('a')
        // 兼容IE
        if (!!window.ActiveXObject || 'ActiveXObject' in window) {
          // IE
          window.navigator.msSaveBlob(blob, '预定名单.csv')
        } else {
          // 非IE
          a.setAttribute('download', '预定名单.csv')
        }
        //这边就是模拟个a标签，让他来点击，因为原版的a标签虽然可以实现，但是是为get方法，且不能携带token等信息
        a.href = window.URL.createObjectURL(blob)
        document.body.appendChild(a)
        a.click()
        URL.revokeObjectURL(a.href)
        document.body.removeChild(a)
      })
    },
    async deleteOrder(val) {
      let res

      res = await deleteSmartStorageOrder(val)
      if (res.code == 0) {
        this.$message({
          type: 'success',
          message: '取消成功',
        })
        this.getTableData()
      }
    },
    async deleteAllOrder(val) {
      let res
      val.orderStatus = 888
      res = await deleteSmartStorageOrder(val)
      if (res.code == 0) {
        this.$message({
          type: 'success',
          message: '取消成功',
        })
        this.getTableData()
      }
    },
    async passOrder(val) {
      let res
      val.orderStatus = 0
      res = await updateSmartStorageOrderStatus(val)
      if (res.code == 0) {
        this.$message({
          type: 'success',
          message: res.msg,
        })
        this.getTableData()
      }
    },
    async changeOrder(val) {
      let res
      val.orderStatus = 3
      res = await updateSmartStorageOrderStatus(val)
      if (res.code == 0) {
        this.$message({
          type: 'success',
          message: res.msg,
        })
        this.getTableData()
      }
    },
    async passAllOrder(val) {
      let res
      val.orderStatus = 999
      res = await updateSmartStorageOrderStatus(val)
      val.orderStatus = 0
      if (res.code == 0) {
        this.$message({
          type: 'success',
          message: res.msg,
        })

        this.getTableData()
      }
    },
    formatStatus(row, column) {
      let retstatus = ''
      switch (row.orderStatus) {
        case -1:
          retstatus = '等待一审'
          break
        case 0:
          retstatus = '审核完成'
          break
        case 1:
          retstatus = '等待二审'
          break

        case 10:
          retstatus = '订单完成'
          break
      }
      return retstatus
    },
    async init() {
      await this.getTableData()
    },
  },
  created() {
    this.init()
  },
}
</script>
<style>
#ordernum .el-input input {
  height: 40px;
}
</style>