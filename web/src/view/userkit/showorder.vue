<template>
  <div>

    <el-container>
      <el-aside width="280px">
        <div><img src="@/assets/logo_login.png"
               id="logo"></div>
        <div id="title">办公用品智能领用系统</div>
        <div id="title2">管理员电话 1338888888</div>
      </el-aside>

      <el-container>
        <el-header height="100">
          <ssss></ssss>
        </el-header>
        <el-main>

          <el-table :data="tableData"
                    id="orderList"
                    @selection-change="handleSelectionChange"
                    border
                    ref="multipleTable"
                    stripe
                    style="width: 100%"
                    tooltip-effect="dark">

            <el-table-column label="订单编号"
                             prop="orderId"></el-table-column>

            <el-table-column label="用户名"
                             prop="nickName"></el-table-column>

            <el-table-column label="货品名称"
                             prop="productName"></el-table-column>
            <el-table-column label="货架号">
              <template slot-scope="scope">
                {{removeCom(scope.row.cabinetList)}}
              </template>
            </el-table-column>
            <el-table-column label="预定数"
                             prop="orderNumber"></el-table-column>

          </el-table>

        </el-main>
      </el-container>
    </el-container>
  </div>

</template>

<script>
import { Message, Loading } from 'element-ui'
import {
  createSmartStorageCurrentOrder,
  deleteSmartStorageCurrentOrder,
  deleteSmartStorageCurrentOrderByIds,
  updateSmartStorageCurrentOrder,
  findSmartStorageCurrentOrder,
  getSmartStorageCurrentOrderList,
} from '@/api/smartStorageCurrentOrder' //  此处请自行替换地址
import { formatTimeToStr } from '@/utils/data'
import infoList from '@/components/mixins/infoList'
import smartStorageSystemStatus from '@/view/userkit/ssUser'

export default {
  name: 'SmartStorageCurrentOrder',
  mixins: [infoList],
  components: {
    ssss: smartStorageSystemStatus,
  },
  data() {
    return {
      listApi: getSmartStorageCurrentOrderList,
      dialogFormVisible: false,
      visible: false,
      type: '',
      pageAllSize: 10,
      deleteVisible: false,
      multipleSelection: [],
      formData: {
        orderId: null,
        userId: null,
        productId: null,
        productName: null,
        cabinetList: null,
        orderNumber: null,
        orderStatus: null,
      },
    }
  },
  filters: {
    formatDate: function (time) {
      if (time != null && time != '') {
        var date = new Date(time)
        return formatTimeToStr(date, 'yyyy-MM-dd hh:mm:ss')
      } else {
        return ''
      }
    },
    formatBoolean: function (bool) {
      if (bool != null) {
        return bool ? '是' : '否'
      } else {
        return ''
      }
    },
  },
  methods: {
    removeCom(text) {
      return text.replace(/com1-/gi, '')
    },
    DDDD() {
      setInterval(
        this.getNextPage, //刷新页面
        6000
      )
    }, //这就是 一分钟
    getNextPage() {
      let totalPage = Math.ceil(this.total / this.pageAllSize)
      if (totalPage <= this.page) {
        this.page = 1
        this.pageSize = this.pageAllSize
        this.getTableData()
      } else {
        this.page = this.page + 1
        this.pageSize = this.pageAllSize
        this.getTableData()
      }
    },
    onSubmit() {
      this.page = 1
      this.pageSize = this.pageAllSize
      this.getTableData()
    },

    handleSelectionChange(val) {
      this.multipleSelection = val
    },
    async onDelete() {
      const ids = []
      this.multipleSelection &&
        this.multipleSelection.map((item) => {
          ids.push(item.ID)
        })
      const res = await deleteSmartStorageCurrentOrderByIds({ ids })
      if (res.code == 0) {
        this.$message({
          type: 'success',
          message: '删除成功',
        })
        this.deleteVisible = false
        this.getTableData()
      }
    },
    async updateSmartStorageCurrentOrder(row) {
      const res = await findSmartStorageCurrentOrder({ ID: row.ID })
      this.type = 'update'
      if (res.code == 0) {
        this.formData = res.data.resmartStorageCurrentOrder
        this.dialogFormVisible = true
      }
    },
    closeDialog() {
      this.dialogFormVisible = false
      this.formData = {
        orderId: null,
        userId: null,
        productId: null,
        orderNumber: null,
        orderStatus: null,
      }
    },
    async deleteSmartStorageCurrentOrder(row) {
      this.visible = false
      const res = await deleteSmartStorageCurrentOrder({ ID: row.ID })
      if (res.code == 0) {
        this.$message({
          type: 'success',
          message: '删除成功',
        })
        this.getTableData()
      }
    },
    async enterDialog() {
      let res
      switch (this.type) {
        case 'create':
          res = await createSmartStorageCurrentOrder(this.formData)
          break
        case 'update':
          res = await updateSmartStorageCurrentOrder(this.formData)
          break
        default:
          res = await createSmartStorageCurrentOrder(this.formData)
          break
      }
      if (res.code == 0) {
        this.$message({
          type: 'success',
          message: '创建/更改成功',
        })
        this.closeDialog()
        this.getTableData()
      }
    },
    openDialog() {
      this.type = 'create'
      this.dialogFormVisible = true
    },
  },
  created() {
    this.getTableData()

    // audio.play()
    this.DDDD()
    document.onkeydown = function (event) {
      var e = event || window.event || arguments.callee.caller.arguments[0]
      if (e.keyCode == 49) {
        Message({ showClose: true, message: '开门', type: 'info' })
        findSmartStorageCurrentOrder({ orderId: 'opendoor' })
      }
      if (e.keyCode == 67) {
        Message({ showClose: true, message: '关门', type: 'info' })
        findSmartStorageCurrentOrder({ orderId: 'forceCloseDoor' })
      }
      if (e.keyCode == 70) {
        Message({ showClose: true, message: '强制开门', type: 'info' })
        findSmartStorageCurrentOrder({ orderId: 'forceOpenDoor' })
      }
    }
  },
}
</script>

<style>
#orderList .cell {
  font-size: 40px;
  line-height: 40px;
}
#title {
  line-height: 35px;
  color: #fff;
  font-size: 35px;
}
#title2 {
  line-height: 40px;
  margin-top: 70px;
  color: #fff;
  font-size: 35px;
}
#logo {
  width: 100px;
  background-color: white;
  border-radius: 100px;
}
.el-header,
.el-footer {
  background-color: #e9eef3;
  color: var(--el-text-color-primary);
  text-align: center;
  margin-left: 280px;
  /* line-height: 60px; */
}
.el-aside {
  background-color: #d3dce6;
  color: var(--el-text-color-primary);
  text-align: center;
  line-height: 280px;
}

.el-main {
  background-color: #e9eef3;
  color: var(--el-text-color-primary);
  text-align: center;

  margin-left: 280px;
}

body > .el-container {
  margin-bottom: 40px;
}
</style>