<template>
  <div>
    <el-row>
      <el-popover placement="top"
                  width="160">
        <p>确定管理员操作吗？</p>
        <div style="text-align: right; margin: 0">

          <el-button size="mini"
                     @click="forceAdmin()"
                     type="primary">确定</el-button>
        </div>
        <el-button slot="reference"
                   size="mini"
                   type="danger">管理状态</el-button>
      </el-popover>
      <el-popover placement="top"
                  width="160">
        <p>确定强制开门吗？</p>
        <div style="text-align: right; margin: 0">

          <el-button size="mini"
                     @click="forceOpenDoor()"
                     type="primary">确定</el-button>
        </div>
        <el-button slot="reference"
                   size="mini"
                   type="danger">强制开门</el-button>
      </el-popover>
      <el-popover placement="top"
                  width="160">
        <p>确定强制关门吗？</p>
        <div style="text-align: right; margin: 0">

          <el-button size="mini"
                     @click="forceCloseDoor()"
                     type="primary">确定</el-button>
        </div>
        <el-button slot="reference"
                   size="mini"
                   type="danger">强制关门</el-button>
      </el-popover>
      <el-popover placement="top"
                  width="160">
        <p>确定强制重置吗？</p>
        <div style="text-align: right; margin: 0">

          <el-button size="mini"
                     @click="forceReset()"
                     type="primary">确定</el-button>
        </div>
        <el-button slot="reference"
                   size="mini"
                   type="danger">重置状态</el-button>
      </el-popover>
      <!-- <el-popover placement="top"
                  width="160">
        <p>确定货物检测吗？</p>
        <div style="text-align: right; margin: 0">

          <el-button size="mini"
                     @click="forceCheck()"
                     type="primary">确定</el-button>
        </div>
        <el-button slot="reference"
                   size="mini"
                   type="danger">货物检测</el-button>
      </el-popover> -->

    </el-row>
    <el-table :data="tableData"
              @selection-change="handleSelectionChange"
              border
              ref="multipleTable"
              stripe
              tooltip-effect="dark">

      <el-table-column label="系统状态"
                       width="180">
        <template slot-scope="scope">
          {{scope.row.comments2}}
        </template>
      </el-table-column>
      <el-table-column label="提示">
        <template slot-scope="scope">{{scope.row.comments}}</template>
      </el-table-column>

    </el-table>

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
import {
  createSmartStorageSystemStatus,
  deleteSmartStorageSystemStatus,
  deleteSmartStorageSystemStatusByIds,
  updateSmartStorageSystemStatus,
  findSmartStorageSystemStatus,
  getSmartStorageSystemStatusList,
} from '@/api/smartStorageSystemStatus' //  此处请自行替换地址
import { getSmartStorageSystemStatusListList } from '@/api/smartStorageSystemStatusList'
import { formatTimeToStr } from '@/utils/data'
import infoList from '@/components/mixins/infoList'

export default {
  name: 'SmartStorageSystemStatus',
  mixins: [infoList],

  data() {
    return {
      listApi: getSmartStorageSystemStatusList,
      dialogFormVisible: false,
      visible: false,
      type: '',
      deleteVisible: false,

      multipleSelection: [],
      formData: {
        systemStatus: null,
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
    // formatStatus: function (data) {
    //   return data
    // },
    formatBoolean: function (bool) {
      if (bool != null) {
        return bool ? '是' : '否'
      } else {
        return ''
      }
    },
  },
  methods: {
    forceAdmin() {
      Message({ showClose: true, message: '管理状态', type: 'info' })
      findSmartStorageCurrentOrder({ orderId: 'forceAdmin' })
    },
    forceOpenDoor() {
      Message({ showClose: true, message: '强制开门', type: 'info' })
      findSmartStorageCurrentOrder({ orderId: 'forceOpenDoor' })
    },
    forceCloseDoor() {
      Message({ showClose: true, message: '强制关门', type: 'info' })
      findSmartStorageCurrentOrder({ orderId: 'forceCloseDoor' })
    },
    forceReset() {
      Message({ showClose: true, message: '重置系统状态', type: 'info' })
      findSmartStorageCurrentOrder({ orderId: 'forceReset' })
    },
    forceCheck() {
      Message({ showClose: true, message: '货物检测', type: 'info' })
      findSmartStorageCurrentOrder({ orderId: 'forceCheck' })
    },
    DDDD() {
      setInterval(
        this.onSubmit, //刷新页面
        6000
      )
    }, //这就是 一分钟
    //条件搜索前端看此方法
    onSubmit() {
      this.page = 1
      this.pageSize = 10
      this.getTableData()
    },
    handleSelectionChange(val) {
      this.multipleSelection = val
    },
    async onDelete() {
      let ids = []
      this.multipleSelection &&
        this.multipleSelection.map((item) => {
          ids.push(item.ID)
        })
      const res = await deleteSmartStorageSystemStatusByIds({ ids })
      if (res.code == 0) {
        this.$message({
          type: 'success',
          message: '删除成功',
        })
        this.deleteVisible = false
        this.getTableData()
      }
    },
    async updateSmartStorageSystemStatus(row) {
      const res = await findSmartStorageSystemStatus({ ID: row.ID })
      this.type = 'update'
      if (res.code == 0) {
        this.formData = res.data.ressss
        this.dialogFormVisible = true
      }
    },
    closeDialog() {
      this.dialogFormVisible = false
      this.formData = {
        systemStatus: null,
      }
    },
    async deleteSmartStorageSystemStatus(row) {
      this.visible = false
      const res = await deleteSmartStorageSystemStatus({ ID: row.ID })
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
          res = await createSmartStorageSystemStatus(this.formData)
          break
        case 'update':
          res = await updateSmartStorageSystemStatus(this.formData)
          break
        default:
          res = await createSmartStorageSystemStatus(this.formData)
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

    this.DDDD()
  },
}
</script>

<style>
.yellow {
  color: coral;
}
</style>