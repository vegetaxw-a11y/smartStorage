<template>
  <div>

    <el-table :data="tableDataSS"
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
      tableDataSS: null,
      searchInfoSS: {},
      pageSS: 1,
      pageSizeSS: 10,
      totalSS: null,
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
    forceOpenDoor() {},
    forceReset() {},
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
      this.getTableDataSS()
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
        this.getTableDataSS()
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
        this.getTableDataSS()
      }
    },
    async getTableDataSS(
      page = this.pageSS,
      pageSize = this.pageSS
    ) {
      const table = await getSmartStorageSystemStatusList({
        page,
        pageSize,
        ...this.searchInfoSS,
      })
      this.tableDataSS = table.data.list
      this.totalSS = table.data.total
      this.pageSS = table.data.page
      this.pageSizeSS = table.data.pageSize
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
        this.getTableDataSS()
      }
    },
    openDialog() {
      this.type = 'create'
      this.dialogFormVisible = true
    },
  },
  created() {
    this.getTableDataSS()

    this.DDDD()
  },
}
</script>

<style>
.yellow {
  color: coral;
}
</style>