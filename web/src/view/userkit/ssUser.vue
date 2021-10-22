<template>
  <div>
    <audio preload
           :src=warnmusic
           id="warnmu"
           controls="controls"
           hidden></audio>
    <audio preload
           :src=succmusic
           id="succmu"
           controls="controls"
           hidden></audio>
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
        <template slot-scope="scope">
          <img :src=getProgressStatus(scope.row.systemStatus)
               width="100">
        </template>
      </el-table-column>
      <el-table-column label="系统状态"
                       width="220">
        <template slot-scope="scope">
          {{getProgressText(scope.row.systemStatus)}}
        </template>
      </el-table-column>
      <el-table-column label="提示">
        <template slot-scope="scope"
                  class="eqw">
          <span class="redfont">{{getProcessComment(scope.row.comments)}}</span>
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
import forbidden from '@/assets/forbidden.png'
import allow from '@/assets/allow.png'
import warnmusic from '@/assets/warn.mp3'
import succmusic from '@/assets/succ.mp3'
export default {
  name: 'SmartStorageSystemStatus',
  mixins: [infoList],

  data() {
    return {
      warnmusic: warnmusic,
      succmusic: succmusic,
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
    getProgressStatus(code) {
      let message = allow
      switch (code) {
        case 101:
          message = allow
          break
        case 304:
          message = allow
          break
        case 311:
          message = allow
          break
        default:
          message = forbidden
          break
      }
      return message
    },
    getProgressText(code) {
      let message = '系统运行中，请勿操作'
      var succaudio = document.getElementById('succmu')
      if (code == 101) {
        return '正常'
      } else if (code == 304) {
        return '请取货物'
      } else if (Math.floor(code / 100) == 2) {
        return '管理员理货'
      } else if (code == 306) {
        return '数量错误'
      } else if (code == 102) {
        return '上一用户取货后数量异常，请联系管理员'
      } else if (code == 311) {
        succaudio.play()
        return '货物取完，请快速通过自动门'
      }

      return message
    },
    getProcessComment(comment) {
      var warnaudio = document.getElementById('warnmu')
      if (comment != '') {
        warnaudio.play()
      } else {
      }
      return comment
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
  font-size: 40px;
  line-height: 40px;
  text-overflow: unset;
}
.redfont {
  color: darkred;
}
</style>