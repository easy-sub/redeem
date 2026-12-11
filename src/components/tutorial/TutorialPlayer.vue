<template>
  <div
    class="tutorial-player"
    :class="[`tutorial-player-${provider}`, { 'is-paused': !playing && !finished }]"
    :style="{ '--step-duration': `${currentStepDuration}ms` }"
  >
    <div class="player-stage" aria-live="polite">
      <div class="player-browser">
        <div class="player-chrome">
          <div class="player-traffic" aria-hidden="true">
            <span></span>
            <span></span>
            <span></span>
          </div>
          <div class="player-tabs" role="presentation">
            <div
              v-for="tab in browserTabs"
              :key="tab.id"
              class="player-tab"
              :class="{
                'is-active': currentStepData.tab === tab.id,
                'is-next-target': currentStepData.nextTab === tab.id
              }"
            >
              <span class="player-tab-dot" :class="`dot-${tab.id}`"></span>
              <span class="player-tab-label">{{ tab.label }}</span>
            </div>
          </div>
        </div>

        <div class="player-addressbar">
          <div class="player-nav-arrows" aria-hidden="true">
            <span>‹</span>
            <span>›</span>
          </div>
          <div
            :key="`refresh-${currentStep}-${playEpoch}`"
            class="player-refresh-icon"
            :class="{ 'is-refresh-target': currentStep === steps.length - 1 }"
            aria-hidden="true"
          >
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M21 12a9 9 0 1 1-2.64-6.36"></path>
              <polyline points="21 3 21 9 15 9"></polyline>
            </svg>
          </div>
          <div
            :key="`url-${provider}-${currentStep}-${playEpoch}`"
            class="player-url-pill"
            :class="{ 'is-url-highlight': !currentStepData.typeUrl, 'is-url-typing-bar': currentStepData.typeUrl }"
          >
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true">
              <rect x="4" y="11" width="16" height="9" rx="2"></rect>
              <path d="M8 11V8a4 4 0 0 1 8 0v3"></path>
            </svg>
            <span class="player-url-wrap">
              <span class="player-url-text">{{ displayedUrl }}</span>
              <span v-if="isTypingUrl" class="player-url-caret" aria-hidden="true"></span>
            </span>
            <span v-if="currentStepData.typeUrl" class="player-enter-key" aria-hidden="true">Enter ↵</span>
            <button
              type="button"
              class="player-url-copy"
              :class="{ 'is-copied': copiedUrl === currentStepData.url }"
              :aria-label="`复制网址 ${currentStepData.url}`"
              @click="copyCurrentUrl"
            >
              {{ copiedUrl === currentStepData.url ? '✓ 已复制' : '复制网址' }}
            </button>
          </div>
          <span class="player-stage-tag">{{ currentStepData.badge }}</span>
          <span
            v-if="provider === 'gemini' && currentStep === 3"
            :key="`dl-icon-${playEpoch}`"
            class="player-ext-dl"
            title="Chrome 下载"
            aria-hidden="true"
          >↓</span>
          <span
            v-if="provider === 'gemini' && currentStep >= 4"
            :key="`bolt-${currentStep}-${playEpoch}`"
            class="player-ext-bolt"
            :class="{ 'is-bolt-active': currentStep === 5 }"
            :title="exporterToolName"
            aria-hidden="true"
          >⚡</span>
        </div>

        <component
          :is="sceneComponent"
          :current-step="currentStep"
          :play-epoch="playEpoch"
          :brand-name="siteBrandName"
          :exporter-tool-name="exporterToolName"
          :exporter-file-name="exporterFileName"
          :exporter-folder-name="exporterFolderName"
        />
      </div>
    </div>

    <div class="player-footer">
      <div
        class="player-segments"
        role="tablist"
        aria-label="教程步骤"
        :style="{ gridTemplateColumns: `repeat(${steps.length}, 1fr)` }"
      >
        <button
          v-for="(step, index) in steps"
          :key="step.title"
          type="button"
          role="tab"
          class="player-segment"
          :class="{
            'is-done': index < currentStep || (index === currentStep && finished),
            'is-playing': index === currentStep && !finished
          }"
          :aria-selected="index === currentStep"
          :aria-label="`第 ${index + 1} 步：${step.title}`"
          @click="selectStep(index)"
        >
          <span class="player-segment-track">
            <span
              :key="index === currentStep ? `fill-${provider}-${currentStep}-${playEpoch}` : `idle-${index}`"
              class="player-segment-fill"
            ></span>
          </span>
        </button>
      </div>

      <div class="player-caption-row">
        <div class="player-caption">
          <div class="player-caption-head">
            <span class="player-step-index">{{ currentStep + 1 }} / {{ steps.length }}</span>
            <h3>{{ currentStepData.title }}</h3>
          </div>
          <p>{{ currentStepData.desc }}</p>
        </div>

        <div class="player-actions">
          <button
            type="button"
            class="player-ctrl-btn"
            :disabled="currentStep === 0"
            @click="prevStep"
          >
            上一步
          </button>
          <button
            type="button"
            class="player-ctrl-btn is-primary"
            @click="togglePlay"
          >
            {{ playButtonLabel }}
          </button>
          <button
            type="button"
            class="player-ctrl-btn"
            :disabled="currentStep === steps.length - 1"
            @click="nextStep"
          >
            下一步
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import OpenAITutorialScenes from './OpenAITutorialScenes.vue'
import ClaudeTutorialScenes from './ClaudeTutorialScenes.vue'
import GrokTutorialScenes from './GrokTutorialScenes.vue'
import GeminiTutorialScenes from './GeminiTutorialScenes.vue'
import { siteConfig } from '../../config/site'

const STEP_DURATION_MS = 4800

const getSiteOrigin = () => {
  if (typeof window === 'undefined' || !window.location?.origin) return ''
  return window.location.origin.replace(/\/+$/, '')
}

const getSiteBrandName = () => String(siteConfig.brandName || '').trim() || '订阅兑换'

const getExporterToolName = () => {
  const brand = String(siteConfig.brandName || '').trim()
  return brand ? `${brand}导出凭证工具` : '导出凭证工具'
}

const getExporterFileName = () => String(siteConfig.geminiExporterFile || '').trim() || 'easysub-exporter.zip'

const getExporterFolderName = () => {
  const fileName = getExporterFileName()
  return fileName.replace(/\.zip$/i, '') || fileName
}

// 按 OpenAI → Claude → Grok → Gemini 顺序维护标签页与步骤配置。
const buildBrowserTabsByProvider = (brandName) => ({
  openai: [
    { id: 'chatgpt', label: 'ChatGPT' },
    { id: 'session', label: 'session' },
    { id: 'easysub', label: brandName }
  ],
  claude: [
    { id: 'claude', label: 'Claude' },
    { id: 'easysub', label: brandName }
  ],
  grok: [
    { id: 'grok', label: 'Grok' },
    { id: 'easysub', label: brandName }
  ],
  gemini: [
    { id: 'google', label: 'Google' },
    { id: 'extensions', label: '扩展程序' },
    { id: 'easysub', label: brandName }
  ]
})

export const buildTutorialSteps = (siteOrigin, brandName, exporterToolName) => {
  const siteUrl = (path) => (siteOrigin ? `${siteOrigin}${path}` : path)
  return {
    openai: [
      {
        tab: 'chatgpt',
        nextTab: 'easysub',
        url: 'https://chatgpt.com',
        typeUrl: true,
        badge: '站外登录',
        durationMs: 5800,
        title: '登录 ChatGPT 账号',
        desc: '先在浏览器输入或复制 https://chatgpt.com 回车打开，登录你需要订阅的账号并保持登录状态。'
      },
      {
        tab: 'easysub',
        nextTab: 'session',
        url: siteUrl('/openai'),
        badge: '第 1 步',
        title: '输入并校验卡密',
        desc: `切到 ${brandName} 粘贴购买的 CDK 卡密，点击「验证并继续」确认订阅方案可用。`
      },
      {
        tab: 'session',
        nextTab: 'easysub',
        url: 'https://chatgpt.com/api/auth/session',
        typeUrl: true,
        badge: '获取凭证',
        durationMs: 5800,
        title: '全选并复制 Session JSON',
        desc: '输入或复制 chatgpt.com/api/auth/session 回车打开，按 Ctrl+A / ⌘A 全选并 Ctrl+C / ⌘C 复制页面完整 JSON。'
      },
      {
        tab: 'easysub',
        nextTab: null,
        url: siteUrl('/openai'),
        badge: '第 2 步',
        title: '粘贴并校验目标账号',
        desc: `切回 ${brandName} 按 Ctrl+V / ⌘V 粘贴 Session JSON（也支持直接导入文本或 Word 文件），点击「校验账号」。`
      },
      {
        tab: 'easysub',
        nextTab: 'chatgpt',
        url: siteUrl('/openai'),
        badge: '第 3 步',
        title: '确认兑换并等待完成',
        desc: '核对订阅方案和邮箱无误后点击「确认兑换」，保持页面等待进度完成即可。'
      },
      {
        tab: 'chatgpt',
        nextTab: null,
        url: 'https://chatgpt.com',
        badge: '刷新生效',
        title: '刷新网页看到订阅生效',
        desc: '回到 chatgpt.com 点击浏览器刷新网页（或重新登录），即可看到订阅权益已生效。'
      }
    ],
    claude: [
      {
        tab: 'claude',
        nextTab: 'easysub',
        url: 'https://claude.ai',
        typeUrl: true,
        badge: '站外登录',
        durationMs: 5800,
        title: '登录 Claude 账号',
        desc: '先在浏览器输入或复制 https://claude.ai 回车打开，登录你需要订阅的账号并保持登录状态。'
      },
      {
        tab: 'easysub',
        nextTab: 'claude',
        url: siteUrl('/claude'),
        badge: '第 1 步',
        title: '输入并校验卡密',
        desc: `切到 ${brandName} 粘贴购买的 CDK 卡密，点击「验证并继续」确认订阅方案可用。`
      },
      {
        tab: 'claude',
        nextTab: 'easysub',
        url: 'https://claude.ai',
        badge: '获取 Cookie',
        durationMs: 7200,
        title: '按 F12 从 Cookie 复制 sessionKey',
        desc: '在 claude.ai 按 F12 打开右侧开发者工具 → 切到「应用」→ 展开 Cookie 选 https://claude.ai → 点 sessionKey，复制下方完整值。'
      },
      {
        tab: 'easysub',
        nextTab: null,
        url: siteUrl('/claude'),
        badge: '第 2 步',
        title: '粘贴 sessionKey 并校验账号',
        desc: `切回 ${brandName} 按 Ctrl+V / ⌘V 粘贴刚才复制的 sessionKey，点击「校验账号」。`
      },
      {
        tab: 'easysub',
        nextTab: 'claude',
        url: siteUrl('/claude'),
        badge: '第 3 步',
        title: '确认兑换并等待完成',
        desc: '核对订阅方案和邮箱无误后点击「确认兑换」，保持页面等待进度完成即可。'
      },
      {
        tab: 'claude',
        nextTab: null,
        url: 'https://claude.ai',
        badge: '刷新生效',
        title: '刷新网页看到订阅生效',
        desc: '回到 claude.ai 点击浏览器刷新网页（或重新登录），即可看到订阅权益已生效。'
      }
    ],
    grok: [
      {
        tab: 'grok',
        nextTab: 'easysub',
        url: 'https://grok.com',
        typeUrl: true,
        badge: '站外登录',
        durationMs: 5800,
        title: '登录 Grok 账号',
        desc: '先在浏览器输入或复制 https://grok.com 回车打开，登录你需要订阅的账号并保持登录状态。'
      },
      {
        tab: 'easysub',
        nextTab: 'grok',
        url: siteUrl('/grok'),
        badge: '第 1 步',
        title: '输入并校验卡密',
        desc: `切到 ${brandName} 粘贴购买的 CDK 卡密，点击「验证并继续」确认订阅方案可用。`
      },
      {
        tab: 'grok',
        nextTab: 'easysub',
        url: 'https://grok.com',
        badge: '获取 Cookie',
        durationMs: 7200,
        title: '按 F12 从 Cookie 复制 sso',
        desc: '在 grok.com 按 F12 打开右侧开发者工具 → 切到「应用」→ 展开 Cookie 选 https://grok.com → 点 sso，复制下方完整值。'
      },
      {
        tab: 'easysub',
        nextTab: null,
        url: siteUrl('/grok'),
        badge: '第 2 步',
        title: '粘贴 Grok SSO 并校验账号',
        desc: `切回 ${brandName} 按 Ctrl+V / ⌘V 粘贴刚才复制的 sso 值，点击「校验账号」。`
      },
      {
        tab: 'easysub',
        nextTab: 'grok',
        url: siteUrl('/grok'),
        badge: '第 3 步',
        title: '确认兑换并等待完成',
        desc: '核对订阅方案和邮箱无误后点击「确认兑换」，保持页面等待进度完成即可。'
      },
      {
        tab: 'grok',
        nextTab: null,
        url: 'https://grok.com',
        badge: '刷新生效',
        title: '刷新网页看到订阅生效',
        desc: '回到 grok.com 点击浏览器刷新网页（或重新登录），即可看到订阅权益已生效。'
      }
    ],
    gemini: [
      {
        tab: 'google',
        nextTab: null,
        url: 'https://one.google.com',
        typeUrl: true,
        badge: '登录确认',
        durationMs: 6400,
        title: '登录 one.google.com 并确认账号',
        desc: '先在地址栏输入或复制 https://one.google.com 回车打开，登录目标 Google 账号并点右上角头像确认已登录。'
      },
      {
        tab: 'google',
        nextTab: null,
        url: 'https://payments.google.com/gp/w/home/settings',
        typeUrl: true,
        badge: '关闭资料',
        durationMs: 7400,
        title: '关闭旧支付资料',
        desc: '输入或复制上方付款中心网址回车进入，滑到底部点击「关闭支付资料」→ 原因选「其他」（无此项可翻译或任选一项）→ 确认关闭。'
      },
      {
        tab: 'google',
        nextTab: 'easysub',
        url: 'https://play.google.com/settings',
        typeUrl: true,
        badge: 'Play 设置',
        durationMs: 6200,
        title: '调整 Play 验证偏好',
        desc: '输入或复制 https://play.google.com/settings 回车进入，勾选「仅在通过 play.google.com 安装应用时」，点击「更新」保存。'
      },
      {
        tab: 'easysub',
        nextTab: 'extensions',
        url: siteUrl('/gemini'),
        badge: '下载解压',
        durationMs: 6200,
        title: '验证卡密并下载解压工具',
        desc: `切到 ${brandName} 输入 CDK 点击「验证并继续」进入第 2 步，点击下载「${exporterToolName} (.zip)」并在本地解压出文件夹。`
      },
      {
        tab: 'extensions',
        nextTab: 'google',
        url: 'chrome://extensions',
        typeUrl: true,
        badge: '安装插件',
        durationMs: 6600,
        title: `安装 ${exporterToolName}`,
        desc: '在地址栏输入或复制 chrome://extensions 回车进入，开启右上角「开发者模式」，将刚解压的文件夹拖入页面完成安装。'
      },
      {
        tab: 'google',
        nextTab: 'easysub',
        url: 'https://one.google.com',
        badge: '导出凭证',
        durationMs: 5800,
        title: '点击蓝色闪电复制 JSON',
        desc: '回到 Google 页面点击工具栏蓝色闪电图标完成检测（异常时按提示刷新），点击「复制 JSON」或下载文件（有效期 10 分钟，请尽快提交）。'
      },
      {
        tab: 'easysub',
        nextTab: 'google',
        url: siteUrl('/gemini'),
        badge: '第 2~3 步',
        durationMs: 5600,
        title: '粘贴凭证校验并确认兑换',
        desc: `切回 ${brandName} 粘贴或拖入 JSON 点击「校验账号」，核对无误后点击「确认兑换」等待完成。`
      },
      {
        tab: 'google',
        nextTab: null,
        url: 'https://one.google.com',
        badge: '刷新生效',
        durationMs: 4800,
        title: '刷新网页看到订阅生效',
        desc: '回到 one.google.com 点击浏览器刷新网页（或重新登录），即可看到 Google AI 订阅权益已生效。'
      }
    ]
  }
}

const SCENE_COMPONENTS = {
  openai: 'OpenAITutorialScenes',
  claude: 'ClaudeTutorialScenes',
  grok: 'GrokTutorialScenes',
  gemini: 'GeminiTutorialScenes'
}

const prefersReducedMotion = () => {
  if (typeof window === 'undefined' || typeof window.matchMedia !== 'function') return false
  return window.matchMedia('(prefers-reduced-motion: reduce)').matches
}

export default {
  name: 'TutorialPlayer',
  components: {
    OpenAITutorialScenes,
    ClaudeTutorialScenes,
    GrokTutorialScenes,
    GeminiTutorialScenes
  },
  props: {
    provider: {
      type: String,
      default: 'openai'
    }
  },
  data() {
    return {
      currentStep: 0,
      playing: !prefersReducedMotion(),
      finished: false,
      playEpoch: 0,
      timerId: null,
      stepStartedAt: 0,
      remainingMs: STEP_DURATION_MS,
      copiedUrl: '',
      copyResetTimerId: null,
      typedUrlLength: 0,
      urlTypeTimerId: null
    }
  },
  computed: {
    siteOrigin() {
      return getSiteOrigin()
    },
    siteBrandName() {
      return getSiteBrandName()
    },
    exporterToolName() {
      return getExporterToolName()
    },
    exporterFileName() {
      return getExporterFileName()
    },
    exporterFolderName() {
      return getExporterFolderName()
    },
    sceneComponent() {
      return SCENE_COMPONENTS[this.provider] || SCENE_COMPONENTS.openai
    },
    browserTabs() {
      const tabsByProvider = buildBrowserTabsByProvider(this.siteBrandName)
      return tabsByProvider[this.provider] || tabsByProvider.openai
    },
    steps() {
      const allSteps = buildTutorialSteps(this.siteOrigin, this.siteBrandName, this.exporterToolName)
      return allSteps[this.provider] || allSteps.openai
    },
    currentStepData() {
      return this.steps[this.currentStep] || this.steps[0]
    },
    currentStepDuration() {
      return this.currentStepData.durationMs || STEP_DURATION_MS
    },
    displayedUrl() {
      const url = this.currentStepData?.url || ''
      if (!this.currentStepData?.typeUrl || prefersReducedMotion()) return url
      return url.slice(0, this.typedUrlLength)
    },
    isTypingUrl() {
      const url = this.currentStepData?.url || ''
      return Boolean(this.currentStepData?.typeUrl && !prefersReducedMotion() && this.typedUrlLength < url.length)
    },
    playButtonLabel() {
      if (this.finished) return '重播'
      return this.playing ? '暂停' : '继续播放'
    }
  },
  watch: {
    provider() {
      this.restart(!prefersReducedMotion())
    }
  },
  mounted() {
    window.addEventListener('keydown', this.handleKeydown)
    this.startUrlTyping(true)
    if (this.playing) this.scheduleNext(this.currentStepDuration)
  },
  beforeUnmount() {
    window.removeEventListener('keydown', this.handleKeydown)
    this.clearTimer()
    this.clearUrlTypingTimer()
    if (this.copyResetTimerId !== null) clearTimeout(this.copyResetTimerId)
  },
  methods: {
    clearTimer() {
      if (this.timerId !== null) {
        clearTimeout(this.timerId)
        this.timerId = null
      }
    },
    clearUrlTypingTimer() {
      if (this.urlTypeTimerId !== null) {
        clearInterval(this.urlTypeTimerId)
        this.urlTypeTimerId = null
      }
    },
    startUrlTyping(reset = true) {
      this.clearUrlTypingTimer()
      const url = this.currentStepData?.url || ''
      if (!this.currentStepData?.typeUrl || prefersReducedMotion()) {
        this.typedUrlLength = url.length
        return
      }
      if (reset) this.typedUrlLength = 0
      if (!this.playing || this.typedUrlLength >= url.length) return
      const intervalMs = Math.max(18, Math.floor(1000 / Math.max(url.length, 1)))
      this.urlTypeTimerId = setInterval(() => {
        if (this.typedUrlLength < url.length) {
          this.typedUrlLength += 1
        } else {
          this.clearUrlTypingTimer()
        }
      }, intervalMs)
    },
    scheduleNext(delay = this.currentStepDuration) {
      this.clearTimer()
      if (!this.playing) return
      const wait = Math.max(50, delay)
      this.remainingMs = wait
      this.stepStartedAt = Date.now()
      this.timerId = setTimeout(() => {
        if (this.currentStep < this.steps.length - 1) {
          this.currentStep += 1
          this.playEpoch += 1
          this.startUrlTyping(true)
          this.scheduleNext(this.currentStepDuration)
        } else {
          this.playing = false
          this.finished = true
          this.remainingMs = 0
          this.clearTimer()
          this.clearUrlTypingTimer()
        }
      }, wait)
    },
    restart(autoPlay = true) {
      this.clearTimer()
      this.currentStep = 0
      this.finished = false
      this.playing = autoPlay
      this.remainingMs = this.currentStepDuration
      this.playEpoch += 1
      this.startUrlTyping(true)
      if (autoPlay) this.scheduleNext(this.currentStepDuration)
    },
    selectStep(index) {
      if (index < 0 || index >= this.steps.length) return
      this.clearTimer()
      this.currentStep = index
      this.finished = false
      this.remainingMs = this.currentStepDuration
      this.playEpoch += 1
      this.startUrlTyping(true)
      if (this.playing) this.scheduleNext(this.currentStepDuration)
    },
    prevStep() {
      if (this.currentStep > 0) this.selectStep(this.currentStep - 1)
    },
    nextStep() {
      if (this.currentStep < this.steps.length - 1) this.selectStep(this.currentStep + 1)
    },
    togglePlay() {
      if (this.finished) {
        this.restart(true)
        return
      }
      if (this.playing) {
        const elapsed = this.stepStartedAt ? Date.now() - this.stepStartedAt : 0
        this.remainingMs = Math.max(50, this.remainingMs - elapsed)
        this.playing = false
        this.clearTimer()
        this.clearUrlTypingTimer()
      } else {
        this.playing = true
        this.startUrlTyping(false)
        this.scheduleNext(this.remainingMs > 50 ? this.remainingMs : this.currentStepDuration)
      }
    },
    async copyCurrentUrl() {
      const url = this.currentStepData?.url
      if (!url) return
      try {
        if (typeof navigator !== 'undefined' && navigator.clipboard?.writeText) {
          await navigator.clipboard.writeText(url)
        } else if (typeof document !== 'undefined') {
          const input = document.createElement('textarea')
          input.value = url
          input.style.position = 'fixed'
          input.style.opacity = '0'
          document.body.appendChild(input)
          input.select()
          document.execCommand('copy')
          document.body.removeChild(input)
        }
        this.copiedUrl = url
        if (this.copyResetTimerId !== null) clearTimeout(this.copyResetTimerId)
        this.copyResetTimerId = setTimeout(() => {
          this.copiedUrl = ''
          this.copyResetTimerId = null
        }, 1800)
      } catch (error) {
        // 剪贴板权限受限时静默忽略，不影响教程播放。
      }
    },
    handleKeydown(event) {
      if (event.key === 'ArrowLeft') {
        event.preventDefault()
        this.prevStep()
      } else if (event.key === 'ArrowRight') {
        event.preventDefault()
        this.nextStep()
      }
    }
  }
}
</script>

<style scoped>
.tutorial-player {
  --demo-accent: #0bb884;
  --demo-accent-dark: #097a58;
  --demo-accent-soft: #ecfaf4;
  --demo-accent-border: #b8e8d4;
  --demo-accent-ring: rgba(11, 184, 132, 0.18);
  --demo-stage-bg: #eef5f2;
  --demo-stage-glow: rgba(11, 184, 132, 0.16);
  --demo-chrome-bg: #e7efec;
  --demo-chrome-border: #d1dfd9;
  --demo-sidebar-bg: #f0f4f3;
  display: flex;
  flex-direction: column;
  background: #fff;
}

.tutorial-player-claude {
  --demo-accent: #b65a3c;
  --demo-accent-dark: #8e4128;
  --demo-accent-soft: #fbefe6;
  --demo-accent-border: #e8cdbd;
  --demo-accent-ring: rgba(182, 90, 60, 0.18);
  --demo-stage-bg: #f5efe7;
  --demo-stage-glow: rgba(182, 90, 60, 0.14);
  --demo-chrome-bg: #eee5da;
  --demo-chrome-border: #dfd3c6;
  --demo-sidebar-bg: #f6f1ea;
  --demo-dt-accent: #e07855;
  --demo-dt-accent-bg: rgba(182, 90, 60, 0.28);
  --demo-dt-pill-bg: #b65a3c;
}

.tutorial-player-grok {
  --demo-accent: #27272a;
  --demo-accent-dark: #18181b;
  --demo-accent-soft: #f4f4f5;
  --demo-accent-border: #d4d4d8;
  --demo-accent-ring: rgba(39, 39, 42, 0.16);
  --demo-stage-bg: #f1f2f4;
  --demo-stage-glow: rgba(39, 39, 42, 0.08);
  --demo-chrome-bg: #e8eaed;
  --demo-chrome-border: #d4d4d8;
  --demo-sidebar-bg: #f4f4f5;
  --demo-dt-accent: #60a5fa;
  --demo-dt-accent-bg: rgba(59, 130, 246, 0.26);
  --demo-dt-pill-bg: #3b82f6;
}

.tutorial-player-gemini {
  --demo-accent: #1a73e8;
  --demo-accent-dark: #1557b0;
  --demo-accent-soft: #eaf2ff;
  --demo-accent-border: #c7dcff;
  --demo-accent-ring: rgba(26, 115, 232, 0.18);
  --demo-stage-bg: #edf3fc;
  --demo-stage-glow: rgba(26, 115, 232, 0.14);
  --demo-chrome-bg: #e3ecf9;
  --demo-chrome-border: #c9d9f2;
  --demo-sidebar-bg: #f4f8ff;
}

.tutorial-player.is-paused *,
.tutorial-player.is-paused :deep(*) {
  animation-play-state: paused !important;
}

.player-stage {
  padding: 20px 24px 18px;
  background:
    radial-gradient(circle at 88% 12%, var(--demo-stage-glow), transparent 44%),
    radial-gradient(circle at 10% 92%, var(--demo-stage-glow), transparent 44%),
    var(--demo-stage-bg);
}

.player-browser {
  position: relative;
  overflow: hidden;
  border: 1px solid var(--demo-chrome-border);
  border-radius: 16px;
  background: #fff;
  box-shadow: 0 18px 46px rgba(19, 43, 37, 0.12);
}

.player-chrome {
  display: flex;
  align-items: flex-end;
  gap: 14px;
  height: 40px;
  padding: 10px 14px 0;
  background: var(--demo-chrome-bg);
  border-bottom: 1px solid var(--demo-chrome-border);
}

.player-traffic {
  display: flex;
  gap: 6px;
  width: 42px;
  padding-bottom: 11px;
  flex-shrink: 0;
}

.player-traffic span { width: 10px; height: 10px; border-radius: 50%; }
.player-traffic span:nth-child(1) { background: #f2746b; }
.player-traffic span:nth-child(2) { background: #f3bf4f; }
.player-traffic span:nth-child(3) { background: #5bc269; }

.player-tabs { display: flex; gap: 6px; min-width: 0; flex: 1; }

.player-tab {
  display: flex;
  align-items: center;
  gap: 7px;
  width: 116px;
  height: 30px;
  padding: 0 12px;
  border-radius: 9px 9px 0 0;
  color: #5a6d66;
  font-size: 12px;
  font-weight: 500;
  transition: background-color 0.2s ease, color 0.2s ease;
}

.player-tab.is-active {
  background: #fff;
  color: #172235;
  font-weight: 650;
  box-shadow: 0 -1px 0 var(--demo-chrome-border), -1px 0 0 var(--demo-chrome-border), 1px 0 0 var(--demo-chrome-border);
}

.player-tab.is-next-target {
  animation: playerTabHint var(--step-duration, 4800ms) ease both;
}

.player-tab-dot { width: 8px; height: 8px; border-radius: 50%; flex-shrink: 0; }
.player-tab-dot.dot-chatgpt { background: #10a37f; }
.player-tab-dot.dot-claude { background: #b65a3c; }
.player-tab-dot.dot-grok { background: #27272a; }
.player-tab-dot.dot-google { background: #4285f4; }
.player-tab-dot.dot-extensions { background: #64748b; }
.player-tab-dot.dot-session { background: #64748b; }
.player-tab-dot.dot-easysub { background: var(--demo-accent); }
.player-tab-label { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }

.player-addressbar {
  display: flex;
  align-items: center;
  gap: 8px;
  height: 46px;
  padding: 0 14px;
  background: #fff;
  border-bottom: 1px solid #e4ece8;
}

.player-nav-arrows {
  display: flex;
  gap: 6px;
  width: 26px;
  color: #9aa9bd;
  font-size: 15px;
  font-weight: 700;
  line-height: 1;
  flex-shrink: 0;
}

.player-refresh-icon {
  display: grid;
  place-items: center;
  width: 28px;
  height: 28px;
  border-radius: 8px;
  color: #64748b;
  flex-shrink: 0;
}

.player-refresh-icon svg { width: 15px; height: 15px; }

.player-refresh-icon.is-refresh-target {
  color: var(--demo-accent);
  background: var(--demo-accent-soft);
  box-shadow: 0 0 0 3px var(--demo-accent-ring);
  animation: playerSpinOnce 0.85s ease-out 0.65s 1;
}

.player-url-pill {
  display: flex;
  align-items: center;
  gap: 7px;
  flex: 1;
  min-width: 0;
  padding: 4px 6px 4px 12px;
  border: 1.5px solid transparent;
  border-radius: 9px;
  background: #f3f7f5;
  color: #46566d;
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
  font-size: 12px;
}

.player-url-pill.is-url-highlight { animation: playerUrlFlash 1.2s ease both; }
.player-url-pill.is-url-typing-bar { animation: playerUrlTypingBar 1.55s ease both; }
.player-url-pill svg { width: 13px; height: 13px; color: var(--demo-accent); flex-shrink: 0; }

.player-url-wrap {
  display: flex;
  align-items: center;
  flex: 1;
  min-width: 0;
  overflow: hidden;
}

.player-url-text {
  display: inline-block;
  max-width: 100%;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  color: #172235;
  font-weight: 600;
}

.player-url-caret {
  display: inline-block;
  width: 2px;
  height: 14px;
  margin-left: 1px;
  background: var(--demo-accent);
  flex-shrink: 0;
  animation: playerCaretBlink 0.6s steps(2, start) infinite;
}

.player-enter-key {
  padding: 2px 7px;
  border: 1px solid var(--demo-accent);
  border-bottom-width: 2px;
  border-radius: 5px;
  background: var(--demo-accent);
  color: #fff;
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
  font-size: 10.5px;
  font-weight: 700;
  flex-shrink: 0;
  opacity: 0;
  animation: playerEnterPress 0.65s ease 1.05s both;
}

.player-url-copy {
  margin-left: auto;
  padding: 3px 9px;
  border: 1px solid var(--demo-accent-border);
  border-radius: 6px;
  background: #fff;
  color: var(--demo-accent-dark);
  font-family: Inter, -apple-system, BlinkMacSystemFont, 'PingFang SC', sans-serif;
  font-size: 11px;
  font-weight: 650;
  flex-shrink: 0;
  transition: background-color 0.15s ease, color 0.15s ease;
}

.player-url-copy:hover { background: var(--demo-accent-soft); }
.player-url-copy.is-copied { border-color: var(--demo-accent); background: var(--demo-accent); color: #fff; }

.player-stage-tag {
  padding: 4px 10px;
  border-radius: 999px;
  background: var(--demo-accent-soft);
  color: var(--demo-accent-dark);
  font-size: 11px;
  font-weight: 650;
  flex-shrink: 0;
}

.player-ext-dl {
  display: grid;
  place-items: center;
  width: 28px;
  height: 28px;
  border: 1.5px solid #1a73e8;
  border-radius: 50%;
  background: #eaf2ff;
  color: #1a73e8;
  font-size: 13px;
  font-weight: 800;
  flex-shrink: 0;
  animation: playerDlPop 0.45s cubic-bezier(0.22, 1, 0.36, 1) 3.3s both;
}

.player-ext-bolt {
  display: grid;
  place-items: center;
  width: 28px;
  height: 28px;
  border-radius: 8px;
  background: #1a73e8;
  color: #fff;
  font-size: 14px;
  flex-shrink: 0;
  box-shadow: 0 2px 8px rgba(26, 115, 232, 0.35);
}

.player-ext-bolt.is-bolt-active { box-shadow: 0 0 0 4px rgba(26, 115, 232, 0.25); }

.player-footer {
  padding: 16px 24px 20px;
  border-top: 1px solid var(--ui-separator);
  background: #fff;
}

.player-segments { display: grid; gap: 8px; margin-bottom: 12px; }

.player-segment {
  display: flex;
  align-items: center;
  height: 18px;
  padding: 0;
  border: 0;
  background: transparent;
}

.player-segment-track {
  display: block;
  width: 100%;
  height: 6px;
  overflow: hidden;
  border-radius: 999px;
  background: #e4ebf2;
}

.player-segment-fill {
  display: block;
  height: 100%;
  width: 0;
  border-radius: 999px;
  background: var(--demo-accent);
}

.player-segment.is-done .player-segment-fill { width: 100%; }

.player-segment.is-playing .player-segment-fill {
  animation: playerSegmentProgress var(--step-duration, 4800ms) linear forwards;
}

.player-caption-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 18px;
}

.player-caption { min-width: 0; flex: 1; }
.player-caption-head { display: flex; align-items: center; gap: 8px; margin-bottom: 4px; }

.player-step-index {
  padding: 2px 8px;
  border-radius: 999px;
  background: var(--demo-accent-soft);
  color: var(--demo-accent-dark);
  font-size: 11px;
  font-weight: 700;
  flex-shrink: 0;
}

.player-caption h3 { margin: 0; color: var(--ui-label); font-size: 16px; font-weight: 650; }
.player-caption p { margin: 0; color: var(--ui-label-secondary); font-size: 13px; line-height: 1.6; }
.player-actions { display: flex; align-items: center; gap: 8px; flex-shrink: 0; }

.player-ctrl-btn {
  min-height: 38px;
  padding: 0 14px;
  border: 1px solid var(--ui-separator);
  border-radius: 9px;
  background: #fff;
  color: var(--ui-label);
  font-size: 13px;
  font-weight: 600;
  transition: background-color 0.15s ease, border-color 0.15s ease;
}

.player-ctrl-btn:hover:not(:disabled) { background: var(--ui-fill); }
.player-ctrl-btn:disabled { opacity: 0.45; }

.player-ctrl-btn.is-primary {
  border-color: var(--demo-accent);
  background: var(--demo-accent);
  color: #fff;
}

.player-ctrl-btn.is-primary:hover:not(:disabled) {
  background: var(--demo-accent-dark);
  border-color: var(--demo-accent-dark);
}

@keyframes playerTabHint {
  0%, 82% { background: transparent; color: #5a6d66; }
  90%, 100% { background: rgba(255, 255, 255, 0.72); color: #172235; }
}

@keyframes playerSegmentProgress { from { width: 0%; } to { width: 100%; } }
@keyframes playerSpinOnce { from { transform: rotate(0deg); } to { transform: rotate(360deg); } }

@keyframes playerUrlFlash {
  0% { border-color: var(--demo-accent); background: var(--demo-accent-soft); box-shadow: 0 0 0 3px var(--demo-accent-ring); }
  70% { border-color: var(--demo-accent-border); background: var(--demo-accent-soft); box-shadow: 0 0 0 1px var(--demo-accent-ring); }
  100% { border-color: transparent; background: #f3f7f5; box-shadow: none; }
}

@keyframes playerUrlTypingBar {
  0%, 82% { border-color: var(--demo-accent); background: #fff; box-shadow: 0 0 0 3px var(--demo-accent-ring); }
  100% { border-color: transparent; background: #f3f7f5; box-shadow: none; }
}

@keyframes playerCaretBlink { 0%, 49% { opacity: 1; } 50%, 100% { opacity: 0; } }

@keyframes playerEnterPress {
  0% { opacity: 0; transform: scale(0.9); }
  25% { opacity: 1; transform: scale(1); }
  55% { opacity: 1; transform: scale(0.9); }
  85% { opacity: 1; transform: scale(1); }
  100% { opacity: 0; transform: scale(0.95); }
}

@keyframes playerDlPop { from { opacity: 0; transform: scale(0.5); } to { opacity: 1; transform: scale(1); } }

@media (max-width: 760px) {
  .player-stage { padding: 14px 12px 12px; }
  .player-tab { width: auto; flex: 1; padding: 0 8px; }
  .player-stage-tag, .player-nav-arrows { display: none; }
  .player-footer { padding: 14px 16px 16px; }
  .player-caption-row { flex-direction: column; align-items: stretch; gap: 12px; }
  .player-actions { display: grid; grid-template-columns: repeat(3, 1fr); }
}
</style>
