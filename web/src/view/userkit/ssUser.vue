<template>
  <div>

    <el-table :data="tableData"
              id="tiptable"
              @selection-change="handleSelectionChange"
              border
              ref="multipleTable"
              stripe
              tooltip-effect="dark">
      <el-table-column label=""
                       width="120">
        <!-- <el-progress type="circle"
                     slot-scope="scope"
                     :percentage="getProgress(scope.row.systemStatus)"
                     :status="getProgressStatus(scope.row.systemStatus)"></el-progress> -->
        <div slot-scope="scope">
          <img src="@/assets/allow.png"
               v-show=getProgressStatus(scope.row.systemStatus)
               width="100">
          <img src="@/assets/forbidden.png"
               v-show=!getProgressStatus(scope.row.systemStatus)
               width="100">
        </div>
      </el-table-column>
      <el-table-column label="系统状态"
                       width="180">
        <template slot-scope="scope">

          {{getProgressText(scope.row.systemStatus)}}
        </template>
      </el-table-column>
      <el-table-column label="提示"
                       width="380">
        <template slot-scope="scope">
          {{scope.row.comments}}
        </template>
      </el-table-column>
    </el-table>

  </div>
</template>

<script>
import {
  createSmartStorageSystemStatus,
  deleteSmartStorageSystemStatus,
  deleteSmartStorageSystemStatusByIds,
  updateSmartStorageSystemStatus,
  findSmartStorageSystemStatus,
  getSmartStorageSystemStatusList,
} from '@/api/smartStorageSystemStatus' //  此处请自行替换地址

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

    formatBoolean: function (bool) {
      if (bool != null) {
        return bool ? '是' : '否'
      } else {
        return ''
      }
    },
  },
  methods: {
    getProgress(code) {
      let message = 0
      switch (code) {
        case 101:
          message = 100
          break
        case 304:
          message = 60
          break

        default:
          message = 30
          break
      }
      return message
    },
    getProgressStatus(code) {
      let message = true
      switch (code) {
        case 101:
          message = true
          break
        case 304:
          message = true
          break
        default:
          message = false
          break
      }
      return message
    },
    getProgressText(code) {
      let message = ''
      switch (code) {
        case 101:
          message = '正常'
          break
        case 304:
          message = '请取货物'
          break
        default:
          message = '系统运行中，请勿操作'
          break
      }
      return message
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
#tiptable .cell {
  text-align: center;
  font-size: 30px;
  line-height: 30px;
}
</style>