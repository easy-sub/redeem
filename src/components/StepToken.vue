<template>
  <div class="step-token">
    <form class="ui-card card-main" @submit.prevent="validateToken">
      <div class="card-icon-row">
        <div class="card-icon">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <circle cx="9" cy="8" r="4"></circle>
            <path d="M3 21v-1a6 6 0 0 1 6-6h1"></path>
            <path d="m15 18 2 2 4-5"></path>
            <path d="M16 11.5h5"></path>
          </svg>
        </div>
        <div>
          <div class="card-title">{{ isGrok ? '输入 Grok SSO' : isGemini ? '输入 Google 账号凭证' : isClaude ? '输入 Claude sessionKey' : '输入会话数据' }}</div>
          <div class="card-desc">{{ isGrok ? '粘贴 Grok 账号的 SSO Cookie' : isGemini ? '粘贴或拖入扩展导出的 Google 账号凭证 JSON' : isClaude ? '粘贴 Claude 账号的 sessionKey' : '粘贴 ChatGPT 账号的 session JSON' }}</div>
        </div>
      </div>

      <div class="ui-callout is-info token-guide">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="12" cy="12" r="10"></circle>
          <line x1="12" y1="16" x2="12" y2="12"></line>
          <line x1="12" y1="8" x2="12.01" y2="8"></line>
        </svg>
        <div>
          <div class="ui-callout-title">{{ isGrok ? '如何获取 Grok SSO？' : isGemini ? '如何获取 Google 账号凭证？' : isClaude ? '如何获取 sessionKey？' : '如何获取 Token 数据？' }}</div>
          <ol v-if="isGrok" class="guide-steps">
            <li>打开 <a href="https://grok.com" target="_blank" rel="noopener noreferrer">grok.com</a> 登录需兑换的 Grok 账号</li>
            <li>在浏览器开发者工具的 Cookie 中复制 <span class="inline-code">sso</span> 的值，也支持 Cookie JSON 或 sso=TOKEN</li>
          </ol>
          <ol v-else-if="isGemini" class="guide-steps">
            <li>下载 <a :href="exporterDownloadUrl" :download="exporterFileName">{{ exporterToolName }}</a> 并解压，打开 <span class="inline-code">chrome://extensions</span> 开启开发者模式，拖入解压后的文件夹完成安装</li>
            <li>登录需兑换的 Google 账号，点击工具栏蓝色闪电图标完成检测（异常时按提示刷新）</li>
            <li>点击「复制 JSON」粘贴到下方，或将下载的 JSON 拖入（凭证有效期 10 分钟，请尽快提交）</li>
          </ol>
          <ol v-else-if="!isClaude" class="guide-steps">
            <li>打开 <a href="https://chatgpt.com" target="_blank" rel="noopener noreferrer">chatgpt.com</a> 登录需兑换的 ChatGPT 账号</li>
            <li>访问 <a href="https://chatgpt.com/api/auth/session" target="_blank" rel="noopener noreferrer">chatgpt.com/api/auth/session</a>，复制页面中的全部 JSON 数据</li>
          </ol>
          <ol v-else class="guide-steps">
            <li>打开 <a href="https://claude.ai" target="_blank" rel="noopener noreferrer">claude.ai</a> 登录需兑换的 Claude 账号</li>
            <li>在浏览器开发者工具的 Cookie 中复制 <span class="inline-code">sessionKey</span> 的值</li>
          </ol>
        </div>
      </div>

      <div v-if="provider === 'openai'" class="session-import">
        <input ref="sessionFile" class="session-file-input" type="file" accept=".txt,.json,.md,.rtf,.trf,.doc,.docx" aria-label="导入 Session 文件" :disabled="loading || importing" @change="importSession">
        <button type="button" class="session-import-button" :disabled="loading || importing" @click="$refs.sessionFile.click()">{{ importing ? '正在读取…' : '导入文本 / Word 文件' }}</button>
        <span class="import-hint">支持 TXT、JSON、MD、RTF/TRF、DOC、DOCX，最大 5 MB；仅在本地读取。</span>
        <p v-if="importNotice" class="import-notice" role="status">{{ importNotice }}</p>
      </div>
      <div
        class="input-group"
        @dragenter="handleSessionDragOver"
        @dragover="handleSessionDragOver"
        @dragleave="handleSessionDragLeave"
        @drop="handleSessionDrop"
      >
        <textarea
          id="token"
          v-model="token"
          :disabled="importing || loading"
          @input="importNotice = ''"
          :aria-label="isGrok ? 'Grok SSO' : isGemini ? 'Google 账号凭证' : isClaude ? 'Claude sessionKey' : 'Session JSON'"
          :placeholder="tokenPlaceholder"
          class="ui-textarea"
          :class="{ 'has-error': error, 'is-dragging': draggingSession }"
          autocomplete="off"
          autocapitalize="off"
          spellcheck="false"
          rows="4"
        ></textarea>
        <div v-if="error" class="ui-error-text">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <circle cx="12" cy="12" r="10"></circle>
            <line x1="12" y1="8" x2="12" y2="12"></line>
            <line x1="12" y1="16" x2="12.01" y2="16"></line>
          </svg>
          <span>{{ error }}</span>
          <button v-if="errorURL" type="button" class="copy-error-button" :title="copyErrorTitle" :aria-label="copyErrorTitle" @click="copyErrorURL">
            <Check v-if="copyErrorStatus === 'success'" :size="15" aria-hidden="true" />
            <Copy v-else :size="15" aria-hidden="true" />
          </button>
        </div>
      </div>

      <button
        type="submit"
        class="btn-filled"
        :disabled="!token.trim() || loading || importing"
      >
        <span v-if="loading" class="ui-spinner"></span>
        {{ loading ? '验证中…' : '校验并继续' }}
      </button>
    </form>

    <template v-if="tokenInfo">
      <div class="ui-card ui-list token-info">
        <div class="ui-row">
          <span class="ui-row-label">{{ isClaude ? '账号邮箱' : '邮箱' }}</span>
          <span class="ui-row-value">{{ tokenInfo.email }}</span>
        </div>
        <div v-if="isClaude && tokenInfo.accountName" class="ui-row">
          <span class="ui-row-label">个人组织</span>
          <span class="ui-row-value">{{ tokenInfo.accountName }}</span>
        </div>
        <div v-if="!isClaude" class="ui-row">
          <span class="ui-row-label">昵称</span>
          <span class="ui-row-value">{{ tokenInfo.name }}</span>
        </div>
        <div class="ui-row">
          <span class="ui-row-label">账号类型</span>
          <span class="ui-row-value">{{ formatAccountType(tokenInfo.accountType) }}</span>
        </div>
        <div v-if="tokenInfo.subscriptionPlan" class="ui-row">
          <span class="ui-row-label">订阅方案</span>
          <span class="ui-row-value">{{ formatSubscriptionPlan(tokenInfo.subscriptionPlan) }}</span>
        </div>
        <div class="ui-row">
          <span class="ui-row-label">订阅状态</span>
          <span class="ui-row-value">{{ formatSubscriptionStatus(tokenInfo) }}</span>
        </div>
        <div v-if="!isClaude" class="ui-row">
          <span class="ui-row-label">支付渠道</span>
          <span class="ui-row-value">{{ formatPaymentChannel(tokenInfo.purchaseOriginPlatform) }}</span>
        </div>
        <div v-if="tokenInfo.billingPeriod" class="ui-row">
          <span class="ui-row-label">计费周期</span>
          <span class="ui-row-value">{{ formatBillingPeriod(tokenInfo.billingPeriod) }}</span>
        </div>
        <div class="ui-row">
          <span class="ui-row-label">到期时间</span>
          <span class="ui-row-value">{{ formatExpiresAt(tokenInfo.expiresAt) }}</span>
        </div>
        <div v-if="tokenInfo.renewsAt" class="ui-row">
          <span class="ui-row-label">续费时间</span>
          <span class="ui-row-value">{{ formatExpiresAt(tokenInfo.renewsAt) }}</span>
        </div>
      </div>
    </template>
  </div>
</template>

<script>
import { Check, Copy } from '@lucide/vue'
import { validateToken } from '../services/api'
import { extractErrorURL } from '../utils/errorUrl'
import { createSessionImportTask } from '../utils/sessionImportTask'
import { siteConfig } from '../config/site'

export default {
  name: 'StepToken',
  emits: ['validated', 'card-verified'],
  components: { Check, Copy },
  props: {
    provider: {
      type: String,
      default: 'openai'
    },
    cardCode: {
      type: String,
      default: ''
    },
    cardInfo: {
      type: Object,
      default: null
    },
    requestNonce: {
      type: String,
      default: ''
    }
  },
  data() {
    return {
      token: '',
      tokenInfo: null,
      error: '',
      loading: false,
      importing: false,
      draggingSession: false,
      importVersion: 0,
      importTask: null,
      importNotice: '',
      copyErrorStatus: '',
      copyErrorTimer: null
    }
  },
  computed: {
    isGrok() { return this.provider === 'grok' },
    isGemini() { return String(this.provider || '').toLowerCase() === 'gemini' },
    isClaude() {
      return String(this.provider || '').toLowerCase() === 'claude'
    },
    exporterToolName() {
      const brand = String(siteConfig.brandName || '').trim()
      return brand ? `${brand}导出凭证工具` : '导出凭证工具'
    },
    exporterFileName() {
      return String(siteConfig.geminiExporterFile || '').trim() || 'easysub-exporter.zip'
    },
    exporterDownloadUrl() {
      return `/downloads/${this.exporterFileName}`
    },
    tokenPlaceholder() {
      return this.isGrok ? '粘贴 Grok sso Cookie 的值、sso=TOKEN 或 Cookie JSON' : this.isGemini ? `粘贴或拖入 ${this.exporterToolName} 导出的 JSON 凭证…` : this.isClaude ? '粘贴 Claude sessionKey' : '粘贴完整的 Session JSON，或拖拽文件到此处…'
    },
    copyErrorTitle() {
      if (this.copyErrorStatus === 'success') return '已复制网址'
      if (this.copyErrorStatus === 'error') return '复制失败，请重试'
      return '复制网址'
    },
    errorURL() {
      return extractErrorURL(this.error)
    }
  },
  beforeUnmount() {
    this.importVersion++
    this.importTask?.cancel()
    this.resetCopyErrorStatus()
  },
  methods: {
    // handleSessionDragOver 接管 ChatGPT 与 Gemini 的文件拖拽，保留普通文本拖拽的浏览器行为。
    handleSessionDragOver(event) {
      const isGemini = String(this.provider || '').toLowerCase() === 'gemini'
      if ((this.provider !== 'openai' && !isGemini) || !Array.from(event.dataTransfer?.types || []).includes('Files')) return
      event.preventDefault()
      this.draggingSession = !this.loading && !this.importing
      event.dataTransfer.dropEffect = this.draggingSession ? 'copy' : 'none'
    },
    // handleSessionDragLeave 仅在离开整个输入区域时取消高亮，避免子元素间移动闪烁。
    handleSessionDragLeave(event) {
      if (!event.currentTarget.contains(event.relatedTarget)) this.draggingSession = false
    },
    // handleSessionDrop 拒绝多文件和文件夹，单文件复用导入流程，不自动校验。
    async handleSessionDrop(event) {
      this.draggingSession = false
      const isGemini = String(this.provider || '').toLowerCase() === 'gemini'
      if (this.provider !== 'openai' && !isGemini) return
      const transfer = event.dataTransfer
      if (!Array.from(transfer?.types || []).includes('Files') && !transfer?.files?.length) return
      event.preventDefault()
      if (this.loading || this.importing) return
      if (transfer.files.length !== 1) {
        this.error = '请一次拖入一个文件，不支持多个文件或文件夹'
        this.importNotice = ''
        return
      }
      if (isGemini) {
        await this.loadGeminiCookieFile(transfer.files[0])
        return
      }
      await this.loadSessionFile(transfer.files[0])
    },
    // loadGeminiCookieFile 本地读取扩展导出的 JSON 凭证文件，不自动校验。
    async loadGeminiCookieFile(file) {
      if (!file || String(this.provider || '').toLowerCase() !== 'gemini' || this.loading || this.importing) return
      if (file.size > 5 * 1024 * 1024) {
        this.error = '凭证文件过大，请拖入扩展导出的 JSON 文件'
        return
      }
      const version = ++this.importVersion
      this.importing = true
      this.error = ''
      this.resetCopyErrorStatus()
      try {
        const text = (await file.text()).trim()
        const parsed = JSON.parse(text)
        const cookies = Array.isArray(parsed) ? parsed : parsed?.cookies
        if (!Array.isArray(cookies) || cookies.length === 0) {
          throw new Error('文件中未找到有效的 Google Cookie 列表')
        }
        if (version !== this.importVersion || String(this.provider || '').toLowerCase() !== 'gemini') return
        this.token = text
        this.tokenInfo = null
      } catch (error) {
        if (version === this.importVersion) {
          this.error = error instanceof SyntaxError ? 'JSON 格式无效，请拖入扩展导出的凭证文件' : (error?.message || '读取凭证文件失败')
        }
      } finally {
        if (version === this.importVersion) this.importing = false
      }
    },
    // importSession 读取选择器文件并清空选择状态，允许重复选择同一文件重试。
    async importSession(event) {
      const input = event.target
      const file = input.files?.[0]
      input.value = ''
      await this.loadSessionFile(file)
    },
    // loadSessionFile 统一处理点击与拖拽导入，失败保留原输入，离开后丢弃异步结果。
    async loadSessionFile(file) {
      if (!file || this.provider !== 'openai' || this.loading || this.importing) return
      const version = ++this.importVersion
      this.importing = true
      this.error = ''
      this.importNotice = ''
      this.resetCopyErrorStatus()
      try {
        this.importTask = createSessionImportTask(file)
        const session = await this.importTask.promise
        if (version !== this.importVersion || this.provider !== 'openai') return
        this.token = session
        this.tokenInfo = null
        this.importNotice = '已提取一份 Session，请确认账号后点击「校验账号」。'
      } catch (error) {
        if (version === this.importVersion) this.error = error.message || '文件导入失败，请重新保存后重试'
      } finally {
        if (version === this.importVersion) {
          this.importing = false
          this.importTask = null
        }
      }
    },
    async copyErrorURL() {
      if (!this.errorURL) return
      try {
        await navigator.clipboard.writeText(this.errorURL)
        this.copyErrorStatus = 'success'
        clearTimeout(this.copyErrorTimer)
        this.copyErrorTimer = setTimeout(() => { this.copyErrorStatus = '' }, 1600)
      } catch {
        this.copyErrorStatus = 'error'
      }
    },
    resetCopyErrorStatus() {
      if (this.copyErrorTimer) clearTimeout(this.copyErrorTimer)
      this.copyErrorTimer = null
      this.copyErrorStatus = ''
    },
    async validateToken() {
      if (this.loading || this.importing || !this.token.trim()) return
      this.loading = true
      this.error = ''
      this.resetCopyErrorStatus()
      this.tokenInfo = null

      try {
        const response = await validateToken(
          this.token,
          this.provider,
          this.cardCode,
          this.cardInfo && this.cardInfo.activationToken,
          this.requestNonce,
          (cardInfo) => this.$emit('card-verified', cardInfo)
        )

        if (response.code === 200) {
          this.tokenInfo = response.data
          this.$emit('validated', { token: response.data.redeemToken, tokenInfo: response.data })
        } else {
          this.error = response.message || '账号校验失败，请重新提交'
        }
      } catch {
        this.error = '账号校验失败，请重新提交'
      } finally {
        this.loading = false
      }
    },
    formatAccountType(type) {
      const types = {
        'free': 'Free',
        'go': 'Go',
        'prolite': 'Pro 100',
        'pro': 'Pro 200',
        'promax': 'Pro 500',
        'plus': 'Plus',
        'team': 'Team',
        'self_serve_business_usage_based': 'Business Usage',
        'enterprise': '企业版',
        'claude': 'Claude',
        'unknown': '未知',
        'grok_plus': 'Plus',
        'grok_premium': 'Premium',
        'grok_super': 'Super',
        'grok_ultra': 'Ultra',
        'gemini': 'Gemini',
        'google_one': 'Google One',

      }
      return types[type] || type
    },
    formatSubscriptionPlan(plan) {
      const plans = {
        'chatgptfreeplan': 'ChatGPT Free',
        'grok_plus': 'Plus',
        'grok_premium': 'Premium',
        'grok_super': 'Super',
        'grok_ultra': 'Ultra',
        'gemini': 'Gemini',
        'google_one': 'Google One',

        'chatgptfreeworkspaceplan': 'ChatGPT Free Workspace',
        'chatgptgoplan': 'ChatGPT Go',
        'chatgpt2pro20x': 'ChatGPT Pro 200',
        'chatgptplusplan': 'ChatGPT Plus',
        'chatgptprolite': 'ChatGPT Pro 100',
        'chatgptproliteplan': 'ChatGPT Pro 100',
        'chatgptpro': 'ChatGPT Pro 200',
        'chatgptpromax': 'ChatGPT Pro 500',
        'chatgptproplan': 'ChatGPT Pro 200',
        'chatgptteamplan': 'ChatGPT Team',
        'chatgptbusinessplan': 'ChatGPT Team',
        'chatgptenterpriseplan': 'ChatGPT Enterprise'
      }
      const normalized = String(plan || '').trim().toLowerCase()
      return plans[normalized] || plan || '-'
    },
    formatSubscriptionStatus(info) {
      if (!info) return '-'
      if (info.cancelsAt) return '已取消续费'
      if (info.hasActiveSubscription) return '当前有效'
      return '无当前有效订阅'
    },
    formatPaymentChannel(value) {
      const raw = String(value || '').trim()
      if (!raw) return '-'
      const normalized = raw.toLowerCase()
      const channels = {
        'chatgpt_mobile_ios': 'iOS',
        'mobile_ios': 'iOS',
        'ios': 'iOS',
        'chatgpt_web': 'Web',
        'web': 'Web',
        'chatgpt_mobile_android': 'Android',
        'mobile_android': 'Android',
        'android': 'Android'
      }
      if (channels[normalized]) return channels[normalized]
      if (normalized.includes('ios')) return 'iOS'
      if (normalized.includes('android')) return 'Android'
      if (normalized.includes('web')) return 'Web'
      return raw
    },
    formatBillingPeriod(value) {
      const periods = {
        monthly: '月付',
        yearly: '年付',
        annual: '年付'
      }
      const normalized = String(value || '').trim().toLowerCase()
      return periods[normalized] || value || '-'
    },
    formatExpiresAt(value) {
      if (!value) return '-'
      const date = new Date(value)
      if (Number.isNaN(date.getTime())) return '-'
      const parts = new Intl.DateTimeFormat('zh-CN', {
        timeZone: 'Asia/Shanghai',
        year: 'numeric',
        month: '2-digit',
        day: '2-digit',
        hour: '2-digit',
        minute: '2-digit',
        second: '2-digit',
        hour12: false
      }).formatToParts(date).reduce((acc, part) => {
        if (part.type !== 'literal') acc[part.type] = part.value
        return acc
      }, {})
      return `${parts.year}-${parts.month}-${parts.day} ${parts.hour}:${parts.minute}:${parts.second}`
    }
  }
}
</script>

<style scoped>
.card-main {
  padding: 20px 18px;
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.card-icon-row {
  display: flex;
  align-items: center;
  gap: 12px;
}

.card-icon {
  width: 38px;
  height: 38px;
  border-radius: 8px;
  background: #eef5ff;
  color: var(--ui-blue);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.card-icon svg {
  width: 20px;
  height: 20px;
}

.card-title {
  font-size: 18px;
  font-weight: 600;
}

.card-desc {
  margin-top: 2px;
  font-size: 14px;
  color: var(--ui-label-secondary);
}

.guide-steps {
  margin: 4px 0 0 18px;
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.guide-steps a {
  color: #165dff;
  text-decoration: none;
  font-weight: 500;
  word-break: break-all;
}

.inline-code {
  font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
  font-size: 0.95em;
  color: var(--ui-label);
}

.guide-steps a:active {
  opacity: 0.5;
}

.input-group {
  display: flex;
  flex-direction: column;
}

.token-info {
  margin-top: 12px;
  animation: fadeIn 0.35s ease;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(8px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@media (max-width: 600px) {
  .card-main {
    padding: 16px 14px;
  }
}
.ui-textarea.is-dragging { border-color: var(--ui-blue); background: var(--ui-fill); outline: 2px dashed var(--ui-blue); outline-offset: 3px; }
.session-import { display: flex; flex-wrap: wrap; align-items: center; gap: 8px; }
.session-file-input { display: none; }
.session-import-button { padding: 7px 12px; border: 1px solid var(--ui-separator); border-radius: 7px; background: var(--ui-card); color: var(--ui-label); font-size: 12px; }
.import-hint, .import-notice { color: var(--ui-label-secondary); font-size: 12px; line-height: 1.6; }
.import-notice { flex-basis: 100%; margin: 0; }
</style>
