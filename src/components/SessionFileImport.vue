<template>
  <div class="session-file-import" :aria-busy="importing" @dragenter="handleDragOver" @dragover="handleDragOver" @dragleave="handleDragLeave" @drop="handleDrop">
    <slot :dragging="dragging" />
    <div class="session-import-actions">
      <input ref="sessionFile" type="file" accept=".txt,.json,.md,.rtf,.trf,.doc,.docx" aria-label="导入 Session 文件" :disabled="disabled || importing" @change="importSession">
      <button type="button" class="session-import-button" :disabled="disabled || importing" @click="$refs.sessionFile.click()">{{ importing ? '正在读取…' : '导入文本 / Word 文件' }}</button>
      <span>支持 TXT、JSON、MD、RTF/TRF、DOC、DOCX，最大 5 MB；仅在本地读取。</span>
      <p v-if="notice" role="status">{{ notice }}</p>
    </div>
  </div>
</template>

<script>
import { createSessionImportTask } from '../utils/sessionImportTask'

export default {
  name: 'SessionFileImport',
  props: { disabled: Boolean },
  emits: ['imported', 'error', 'busy'],
  data() {
    return { importing: false, dragging: false, notice: '', importTask: null, importVersion: 0 }
  },
  beforeUnmount() {
    this.importVersion++
    this.importTask?.cancel()
  },
  methods: {
    handleDragOver(event) {
      if (!Array.from(event.dataTransfer?.types || []).includes('Files')) return
      event.preventDefault()
      this.dragging = !this.disabled && !this.importing
      event.dataTransfer.dropEffect = this.dragging ? 'copy' : 'none'
    },
    handleDragLeave(event) {
      if (!event.currentTarget.contains(event.relatedTarget)) this.dragging = false
    },
    async handleDrop(event) {
      this.dragging = false
      const transfer = event.dataTransfer
      if (!Array.from(transfer?.types || []).includes('Files') && !transfer?.files?.length) return
      event.preventDefault()
      if (this.disabled || this.importing) return
      if (transfer.files.length !== 1) {
        this.notice = ''
        this.$emit('error', '请一次拖入一个文件，不支持多个文件或文件夹')
        return
      }
      await this.loadSessionFile(transfer.files[0])
    },
    async importSession(event) {
      const input = event.target
      const file = input.files?.[0]
      input.value = ''
      await this.loadSessionFile(file)
    },
    // loadSessionFile 只提取凭据，查询仍由页面原有按钮触发；离开页面后丢弃结果。
    async loadSessionFile(file) {
      if (!file || this.disabled || this.importing) return
      const version = ++this.importVersion
      this.importing = true
      this.notice = ''
      this.$emit('busy', true)
      this.$emit('error', '')
      try {
        this.importTask = createSessionImportTask(file)
        const session = await this.importTask.promise
        if (version !== this.importVersion) return
        this.$emit('imported', session)
        this.notice = '已提取一份 Session，请确认账号后点击查询。'
      } catch (error) {
        if (version === this.importVersion) this.$emit('error', error.message || '文件导入失败，请重新保存后重试')
      } finally {
        if (version === this.importVersion) {
          this.importing = false
          this.importTask = null
          this.$emit('busy', false)
        }
      }
    }
  }
}
</script>

<style scoped>
.session-import-actions { display: flex; flex-wrap: wrap; align-items: center; gap: 8px; margin-top: 10px; color: var(--ui-label-secondary); font-size: 12px; line-height: 1.6; }
.session-import-actions input { display: none; }
.session-import-button { min-height: 36px; padding: 7px 12px; border: 1px solid var(--ui-separator); border-radius: 7px; background: var(--ui-card); color: var(--ui-label); font-size: 12px; cursor: pointer; }
.session-import-button:hover:not(:disabled) { border-color: var(--ui-blue); color: var(--ui-blue); }
.session-import-button:disabled { opacity: .5; cursor: not-allowed; }
.session-import-actions p { flex-basis: 100%; margin: 0; }
.session-file-import :deep(textarea.is-dragging) { border-color: var(--ui-blue); background: var(--ui-fill); outline: 2px dashed var(--ui-blue); outline-offset: 3px; }
</style>
