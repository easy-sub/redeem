<template>
  <div class="demo-viewport">
    <!-- 步骤 1：顶部地址栏输入 one.google.com 回车打开 → 登录 Google 账号 → 点右上角头像确认 -->
    <div v-if="currentStep === 0" :key="`g-step-0-${playEpoch}`" class="demo-scene g-scene-step1">
      <div class="g-url-loading-cover" aria-hidden="true">
        <div class="g-url-load-bar"></div>
      </div>
      <!-- 阶段 A：Google 登录页 -->
      <div class="g1-login-stage">
        <div class="g1-login-card">
          <div class="g1-logo is-lg"><span class="g-blue">G</span><span class="g-red">o</span><span class="g-yellow">o</span><span class="g-blue">g</span><span class="g-green">l</span><span class="g-red">e</span></div>
          <div class="g1-login-title">登录你的 Google 账号</div>
          <div class="g1-login-field g1-email-field">
            <span class="g1-email-typing">alex@gmail.com</span>
          </div>
          <div class="g1-login-btn g1-login-submit">继续登录</div>
        </div>
      </div>

      <!-- 阶段 B：已登录的 Google One 首页 + 点击右上角头像确认 -->
      <div class="g1-logged-stage g-scene-one">
        <div class="g1-topbar">
          <div class="g1-logo"><span class="g-blue">G</span><span class="g-red">o</span><span class="g-yellow">o</span><span class="g-blue">g</span><span class="g-green">l</span><span class="g-red">e</span> <b>One</b></div>
          <div class="g1-top-right">
            <span class="g1-icon-dot">?</span>
            <span class="g1-icon-dot">⚙</span>
            <span class="g1-avatar g1-avatar-btn">A</span>
          </div>
        </div>

        <div class="g1-body">
          <div class="g1-sidebar">
            <span class="is-on">首页</span>
            <span>存储空间</span>
            <span>福利</span>
            <span>管理会员资格</span>
            <span>Google AI</span>
          </div>
          <div class="g1-main">
            <div class="g1-hello">您好，Alex</div>
            <div class="g1-plan-box">
              <span class="g1-plan-sub">当前账号状态</span>
              <strong>已登录 one.google.com</strong>
              <p>点击右上角头像，核对当前登录的是需要订阅的 Google 账号。</p>
            </div>
          </div>
        </div>

        <div class="g1-account-popover">
          <div class="g1-pop-head">
            <span class="g1-avatar is-lg">A</span>
            <div>
              <strong>Alex Chen</strong>
              <span>alex@gmail.com</span>
            </div>
          </div>
          <div class="g1-pop-status">✓ 已确认登录目标 Google 账号</div>
        </div>
      </div>
    </div>

    <!-- 步骤 2：payments.google.com/gp/w/home/settings 顶部地址栏输入回车进入 → 下滑到底部关闭支付资料 -->
    <div v-else-if="currentStep === 1" :key="`g-step-1-${playEpoch}`" class="demo-scene g-scene-payments">
      <div class="g-url-loading-cover" aria-hidden="true">
        <div class="g-url-load-bar"></div>
      </div>
      <div class="gp-topbar">
        <div class="g1-logo"><span class="g-blue">G</span><span class="g-red">o</span><span class="g-yellow">o</span><span class="g-blue">g</span><span class="g-green">l</span><span class="g-red">e</span> <b>付款中心</b></div>
        <div class="gp-nav">
          <span>活动</span>
          <span>支付方式</span>
          <span>订阅及服务</span>
          <span>地址</span>
          <span class="is-on">设置</span>
        </div>
      </div>

      <div class="gp-scroll-viewport">
        <div class="gp-scroll-content">
          <div class="gp-card gp-card-1">
            <div class="gp-card-title">支付资料</div>
            <div class="gp-row"><span>支付资料 ID</span><b>8673-6435-8746</b></div>
            <div class="gp-row"><span>国家/地区</span><b>美国 (US)</b></div>
            <div class="gp-row"><span>账号类型</span><b>个人</b></div>
          </div>
          <div class="gp-card gp-card-2">
            <div class="gp-card-title">隐私设置</div>
            <div class="gp-row"><span>与非 Google 公司共享付款资料信息</span><b>已开启</b></div>
            <div class="gp-row"><span>允许因营销所需共享个人信息</span><b>已关闭</b></div>
          </div>
          <div class="gp-card gp-card-3 gp-close-card">
            <div class="gp-card-title">支付资料状态</div>
            <span class="gp-close-link g2-close-link">关闭支付资料</span>
          </div>
        </div>
      </div>

      <!-- 居中定高模态框：保证指针精准对准下拉框与蓝色确认按钮 -->
      <div class="gp-modal-backdrop g2-modal">
        <div class="gp-modal">
          <div class="gp-modal-title">正在关闭您的付款资料</div>
          <p class="gp-modal-desc">请选择关闭原因后点击「关闭支付资料」（若无「其他」可翻译或任选一项）。</p>
          <div class="gp-select g2-select">
            <span class="gp-select-placeholder g2-sel-empty">您为何要关闭自己的支付资料？</span>
            <span class="gp-select-value g2-sel-chosen">其他</span>
            <span class="gp-select-arrow">▾</span>
          </div>
          <div class="gp-modal-actions">
            <span class="gp-btn-cancel">取消</span>
            <span class="gp-btn-confirm g2-confirm-btn">关闭支付资料</span>
          </div>
          <div class="gp-closed-toast g2-done-toast">✓ 支付资料已关闭</div>
        </div>
      </div>
    </div>

    <!-- 步骤 3：play.google.com/settings 顶部地址栏输入回车进入 → 勾选「仅在通过 play.google.com 安装应用时」并更新 -->
    <div v-else-if="currentStep === 2" :key="`g-step-2-${playEpoch}`" class="demo-scene g-scene-play">
      <div class="g-url-loading-cover" aria-hidden="true">
        <div class="g-url-load-bar"></div>
      </div>
      <div class="gplay-topbar">
        <div class="gplay-brand">
          <span class="gplay-tri">▶</span>
          <b>Google Play</b>
        </div>
        <div class="gplay-nav">
          <span>游戏</span>
          <span>应用</span>
          <span>图书</span>
          <span class="is-on">设置</span>
        </div>
      </div>

      <div class="gplay-body">
        <div class="gplay-card">
          <div class="gplay-section-title">验证偏好设置</div>
          <div class="gplay-sub">需要验证：</div>
          <div class="gplay-radio-row">
            <span class="gplay-radio-dot g3-dot-1"></span>
            <span>通过 play.google.com 购物和安装应用时</span>
          </div>
          <div class="gplay-radio-row g3-radio-target">
            <span class="gplay-radio-dot g3-dot-2"></span>
            <strong>仅在通过 play.google.com 安装应用时</strong>
          </div>
          <p class="gplay-note">选择后点击下方「更新」保存验证偏好设置。</p>
          <div class="gplay-footer-row">
            <span class="gplay-update-btn g3-update-btn">更新</span>
            <span class="gplay-saved-toast g3-saved-toast">✓ 验证偏好已更新</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 步骤 4：EasySub 验证 CDK → 直接进入第 2 步 → 点击下载工具并本地解压 -->
    <div v-else-if="currentStep === 3" :key="`g-step-3-${playEpoch}`" class="demo-scene g-scene-easysub">
      <div class="mock-es-header">
        <span class="mock-es-brand"><i>⚡</i> {{ brandName }}</span>
        <div class="mock-es-nav">
          <span class="is-on">订阅兑换</span>
          <span>查询 / 调换</span>
          <span>使用教程</span>
        </div>
      </div>
      <div class="mock-es-body g4-body-stack">
        <div class="mock-es-card g4-card-step1">
          <div class="mock-es-steps">
            <span class="is-current">1. 验证卡密</span>
            <span>2. 校验账号</span>
            <span>3. 确认兑换</span>
          </div>
          <div class="mock-es-row-between">
            <span class="mock-es-label">输入兑换卡密</span>
            <span class="mock-es-sub">Gemini 订阅兑换</span>
          </div>
          <div class="mock-es-input g4-input">
            <span class="mock-typing-code g4-typing">ESUB-8G2M-2026-GPRO</span>
          </div>
          <div class="mock-es-btn g4-btn">
            <span>验证并继续 →</span>
          </div>
        </div>

        <div class="mock-es-card g4-card-step2">
          <div class="mock-es-steps">
            <span class="is-done">✓ 卡密已验证</span>
            <span class="is-current">2. 校验账号</span>
            <span>3. 确认兑换</span>
          </div>
          <div class="mock-es-row-between">
            <span class="mock-es-label">如何获取 Google 账号凭证？</span>
            <span class="mock-verified-pill">✓ 卡密已验证</span>
          </div>
          <div class="g4-download-box">
            <span>
              1. 下载
              <em class="g4-dl-link g4-dl-zoom">{{ exporterToolName }}</em>
              并解压
            </span>
            <span>2. 打开 <code>chrome://extensions</code> 开启开发者模式，拖入解压后的文件夹完成安装</span>
          </div>
          <div class="mock-es-textarea is-placeholder">等待粘贴 Google 账号凭证 JSON…</div>
        </div>
      </div>

      <!-- Chrome 右上角下载完成与解压气泡（紧贴地址栏右侧下载图标下方） -->
      <div class="g4-chrome-dl-bubble g4-dl-bubble-anim">
        <div class="g4-dl-bubble-head">
          <span>Chrome 下载</span>
          <span class="g4-dl-bubble-ok">已完成</span>
        </div>
        <div class="g4-dl-bubble-file">📦 {{ exporterFileName }}</div>
        <div class="g4-dl-bubble-unzip">→ 解压为 <b>📁 {{ exporterFolderName }}</b> 文件夹</div>
      </div>
    </div>

    <!-- 步骤 5：chrome://extensions 顶部地址栏输入回车进入 → 开启开发者模式，拖入解压后的文件夹完成安装 -->
    <div v-else-if="currentStep === 4" :key="`g-step-4-${playEpoch}`" class="demo-scene g-scene-ext">
      <div class="g-url-loading-cover" aria-hidden="true">
        <div class="g-url-load-bar"></div>
      </div>
      <div class="gext-topbar">
        <div class="gext-title">扩展程序</div>
        <div class="gext-dev-toggle">
          <span>开发者模式</span>
          <span class="gext-switch g5-switch"><i class="g5-switch-knob"></i></span>
        </div>
      </div>

      <div class="gext-body">
        <div class="gext-dropzone g5-dropzone">
          <div class="gext-drop-hint">将刚解压的 <b>📁 {{ exporterFolderName }}</b> 文件夹拖放到此处安装</div>
        </div>

        <div class="gext-folder g5-folder" aria-hidden="true">
          <span class="gext-folder-icon">📁</span>
          <span>{{ exporterFolderName }}</span>
        </div>

        <div class="gext-installed-card g5-installed">
          <div class="gext-ext-icon">⚡</div>
          <div class="gext-ext-meta">
            <strong>{{ exporterToolName }} <em>v0.1.2</em></strong>
            <span>一键检测并导出 AI 订阅平台会话凭证</span>
          </div>
          <span class="gext-ext-status">✓ 已安装 · 工具栏已出现蓝色闪电</span>
        </div>
      </div>
    </div>

    <!-- 步骤 6：点击地址栏右侧蓝色闪电图标 → 弹出插件弹窗点击「复制 JSON」 -->
    <div v-else-if="currentStep === 5" :key="`g-step-5-${playEpoch}`" class="demo-scene g-scene-one">
      <div class="g1-topbar">
        <div class="g1-logo"><span class="g-blue">G</span><span class="g-red">o</span><span class="g-yellow">o</span><span class="g-blue">g</span><span class="g-green">l</span><span class="g-red">e</span> <b>One</b></div>
        <div class="g1-top-right">
          <span class="g1-avatar">A</span>
        </div>
      </div>
      <div class="g1-body is-dimmed">
        <div class="g1-sidebar">
          <span class="is-on">首页</span>
          <span>存储空间</span>
          <span>管理会员资格</span>
        </div>
        <div class="g1-main">
          <div class="g1-hello">您好，Alex</div>
        </div>
      </div>

      <div class="gext-popup g6-popup">
        <div class="gext-pop-head">
          <div class="gext-pop-logo">⚡</div>
          <div>
            <strong>{{ exporterToolName }}</strong>
            <span>一键检测并导出 AI 订阅平台会话凭证</span>
          </div>
        </div>
        <div class="gext-pop-platforms">
          <span><b>OpenAI</b><em>开发中</em></span>
          <span><b>Claude</b><em>开发中</em></span>
          <span><b>Grok</b><em>开发中</em></span>
          <span class="is-active"><b>Gemini</b><em>可用</em></span>
        </div>
        <div class="gext-pop-card">
          <div class="gext-pop-account">
            <strong>alex@gmail.com</strong>
            <em>u/0</em>
            <i class="is-current">当前使用</i>
          </div>
          <div class="gext-pop-check">● Play 与 Payments 状态正常，可导出</div>
          <div class="gext-pop-actions">
            <span class="gext-pop-copy g6-copy-btn">复制 JSON</span>
            <span class="gext-pop-dl">下载文件</span>
          </div>
        </div>
        <div class="gext-pop-copied g6-copied-toast">✓ 已复制 JSON（有效期 10 分钟，请尽快提交）</div>
      </div>
    </div>

    <!-- 步骤 7：切回 EasySub 粘贴 JSON 校验账号 → 确认兑换并等待完成 -->
    <div v-else-if="currentStep === 6" :key="`g-step-6-${playEpoch}`" class="demo-scene g-scene-easysub">
      <div class="mock-es-header">
        <span class="mock-es-brand"><i>⚡</i> {{ brandName }}</span>
        <div class="mock-es-nav">
          <span class="is-on">订阅兑换</span>
          <span>查询 / 调换</span>
          <span>使用教程</span>
        </div>
      </div>
      <div class="mock-es-body g7-body-stack">
        <div class="mock-es-card g7-card-token">
          <div class="mock-es-steps">
            <span class="is-done">✓ 卡密已验证</span>
            <span class="is-current">2. 校验账号</span>
            <span>3. 确认兑换</span>
          </div>
          <div class="mock-es-row-between">
            <span class="mock-es-label">Google 账号凭证</span>
            <span class="mock-es-chip">支持粘贴或拖入 JSON</span>
          </div>
          <div class="mock-es-textarea g7-textarea">
            <span class="mock-paste-badge g7-paste-kbd"><kbd>Ctrl / ⌘</kbd> + <kbd>V</kbd></span>
            <span class="mock-paste-text g7-paste">{"provider":"gemini","email":"alex@gmail.com","cookies":[...]}</span>
          </div>
          <div class="mock-es-btn g7-verify-btn">
            <span>校验账号 →</span>
          </div>
        </div>

        <div class="mock-es-card g7-card-order">
          <div class="mock-es-steps">
            <span class="is-done">✓ 卡密已验证</span>
            <span class="is-done">✓ 账号已校验</span>
            <span class="is-current">3. 确认兑换</span>
          </div>
          <div class="mock-confirm-rows">
            <div><span>订阅方案</span><strong>Google AI Pro</strong></div>
            <div><span>目标账号</span><strong>alex@gmail.com</strong></div>
          </div>
          <div class="mock-es-btn g7-confirm-btn">
            <span>确认兑换</span>
          </div>
          <div class="mock-order-progress g7-progress-box">
            <div class="mock-progress-track">
              <div class="mock-progress-bar g7-bar"></div>
            </div>
          </div>
          <div class="mock-done-pill g7-done">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" aria-hidden="true">
              <polyline points="20 6 9 17 4 12"></polyline>
            </svg>
            <span>兑换完成！Google AI 权益已下发</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 步骤 8：回到 one.google.com 刷新网页看到订阅生效 -->
    <div v-else :key="`g-step-7-${playEpoch}`" class="demo-scene g-scene-one">
      <div class="mock-reload-bar g8-load-bar" aria-hidden="true"></div>
      <div class="mock-reload-flash g8-flash" aria-hidden="true"></div>
      <div class="g1-topbar">
        <div class="g1-logo"><span class="g-blue">G</span><span class="g-red">o</span><span class="g-yellow">o</span><span class="g-blue">g</span><span class="g-green">l</span><span class="g-red">e</span> <b>One</b></div>
        <div class="g1-top-right">
          <span class="g8-status-dot">✓ 订阅已更新</span>
          <span class="g1-avatar">A</span>
        </div>
      </div>
      <div class="g1-body">
        <div class="g1-sidebar">
          <span class="is-on">首页</span>
          <span>存储空间</span>
          <span>福利</span>
          <span>管理会员资格</span>
          <span>Google AI</span>
        </div>
        <div class="g1-main">
          <div class="g8-active-card">
            <div class="g8-active-icon">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" aria-hidden="true">
                <polyline points="20 6 9 17 4 12"></polyline>
              </svg>
            </div>
            <strong>订阅已生效</strong>
            <div class="g8-active-plan">Google AI Pro · alex@gmail.com</div>
            <p>刷新 one.google.com 后即可看到当前方案已升级；如未更新，退出重新登录即可。</p>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Gemini 专属全局指针与点击涟漪层（所有坐标按定宽居中容器精准校准） -->
  <div :key="`g-cursor-${currentStep}-${playEpoch}`" class="demo-cursor-layer" aria-hidden="true">
    <template v-if="currentStep === 0">
      <span class="demo-ripple g1-ripple-email"></span>
      <span class="demo-ripple g1-ripple-login"></span>
      <span class="demo-ripple g1-ripple-avatar"></span>
      <span class="demo-ripple g1-ripple-addr"></span>
      <span class="demo-pointer g1-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 1">
      <span class="demo-ripple g2-ripple-link"></span>
      <span class="demo-ripple g2-ripple-sel"></span>
      <span class="demo-ripple g2-ripple-btn"></span>
      <span class="demo-ripple g2-ripple-addr"></span>
      <span class="demo-pointer g2-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 2">
      <span class="demo-ripple g3-ripple-radio"></span>
      <span class="demo-ripple g3-ripple-btn"></span>
      <span class="demo-ripple g3-ripple-tab"></span>
      <span class="demo-pointer g3-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 3">
      <span class="demo-ripple g4-ripple-1"></span>
      <span class="demo-ripple g4-ripple-2"></span>
      <span class="demo-ripple g4-ripple-dl"></span>
      <span class="demo-ripple g4-ripple-tab"></span>
      <span class="demo-pointer g4-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 4">
      <span class="demo-ripple g5-ripple-dev"></span>
      <span class="demo-ripple g5-ripple-tab"></span>
      <span class="demo-pointer g5-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 5">
      <span class="demo-ripple g6-ripple-bolt"></span>
      <span class="demo-ripple g6-ripple-copy"></span>
      <span class="demo-ripple g6-ripple-tab"></span>
      <span class="demo-pointer g6-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 6">
      <span class="demo-ripple g7-ripple-paste"></span>
      <span class="demo-ripple g7-ripple-verify"></span>
      <span class="demo-ripple g7-ripple-confirm"></span>
      <span class="demo-ripple g7-ripple-tab"></span>
      <span class="demo-pointer g7-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else>
      <span class="demo-ripple g8-ripple"></span>
      <span class="demo-pointer g8-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
  </div>
</template>

<script>
export default {
  name: 'GeminiTutorialScenes',
  props: {
    currentStep: {
      type: Number,
      default: 0
    },
    playEpoch: {
      type: Number,
      default: 0
    },
    brandName: {
      type: String,
      default: '订阅兑换'
    },
    exporterToolName: {
      type: String,
      default: '导出凭证工具'
    },
    exporterFileName: {
      type: String,
      default: 'easysub-exporter.zip'
    },
    exporterFolderName: {
      type: String,
      default: 'easysub-exporter'
    }
  }
}
</script>

<style scoped>
.demo-viewport {
  position: relative;
  height: 424px;
  overflow: hidden;
  background: #f5f8ff;
}

.demo-scene {
  position: relative;
  width: 100%;
  height: 100%;
  animation: gFadeIn 0.18s ease both;
}

.demo-cursor-layer {
  position: absolute;
  inset: 0;
  z-index: 30;
  pointer-events: none;
}

.demo-pointer {
  position: absolute;
  width: 24px;
  height: 24px;
  filter: drop-shadow(0 4px 8px rgba(23, 34, 53, 0.28));
}

.demo-pointer svg {
  display: block;
  width: 100%;
  height: 100%;
}

.demo-ripple {
  position: absolute;
  width: 34px;
  height: 34px;
  margin-left: -17px;
  margin-top: -17px;
  border: 2.5px solid #1a73e8;
  border-radius: 50%;
  background: rgba(26, 115, 232, 0.18);
  opacity: 0;
}

.g-blue { color: #4285f4; }
.g-red { color: #ea4335; }
.g-yellow { color: #fbbc05; }
.g-green { color: #34a853; }

/* 顶部地址栏输入网址 → 按 Enter 回车 → 加载条走满后页面淡入呈现（无多余弹窗） */
.g-url-loading-cover {
  position: absolute;
  inset: 0;
  z-index: 22;
  background: #f8faff;
  pointer-events: none;
  animation: gUrlCoverOut 1.45s ease forwards;
}

.g-url-load-bar {
  position: absolute;
  top: 0;
  left: 0;
  height: 3px;
  width: 0;
  background: #1a73e8;
  animation: gUrlLoadProgress 0.45s ease-out 1.0s forwards;
}

/* ===== 场景 1：Google 登录 → Google One 首页 + 右上角确认 ===== */
.g-scene-step1 {
  background: #fff;
}

.g1-login-stage {
  position: absolute;
  inset: 0;
  z-index: 5;
  display: grid;
  place-items: center;
  background: #f8faff;
  animation: g1HideLogin 6.4s ease forwards;
}

.g1-login-card {
  width: 360px;
  padding: 26px;
  border: 1px solid #d6e2f5;
  border-radius: 16px;
  background: #fff;
  box-shadow: 0 12px 30px rgba(23, 34, 53, 0.06);
  text-align: center;
}

.g1-logo {
  font-size: 16px;
  font-weight: 700;
  letter-spacing: -0.2px;
}

.g1-logo.is-lg {
  font-size: 22px;
  margin-bottom: 8px;
}

.g1-logo b {
  color: #5f6368;
  font-weight: 600;
}

.g1-login-title {
  margin-bottom: 16px;
  color: #46566d;
  font-size: 14px;
  font-weight: 550;
}

.g1-login-field {
  margin-bottom: 14px;
  padding: 11px 14px;
  border: 1.5px solid #cbd5e1;
  border-radius: 10px;
  background: #fafcff;
  text-align: left;
  font-size: 13px;
  color: #172235;
}

.g1-email-typing {
  display: inline-block;
  overflow: hidden;
  white-space: nowrap;
  border-right: 2px solid #1a73e8;
  max-width: fit-content;
}

.g1-login-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 42px;
  border-radius: 10px;
  background: #1a73e8;
  color: #fff;
  font-size: 14px;
  font-weight: 650;
}

.g1-logged-stage {
  position: absolute;
  inset: 0;
  z-index: 2;
  opacity: 0;
  animation: g1ShowLogged 6.4s ease forwards;
}

.g-scene-one {
  display: flex;
  flex-direction: column;
  background: #fff;
}

.g1-topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 52px;
  padding: 0 20px;
  border-bottom: 1px solid #e5eaf2;
  background: #fff;
}

.g1-top-right {
  display: flex;
  align-items: center;
  gap: 12px;
}

.g1-icon-dot {
  display: grid;
  place-items: center;
  width: 26px;
  height: 26px;
  border-radius: 50%;
  color: #5f6368;
  font-size: 13px;
}

.g1-avatar {
  display: grid;
  place-items: center;
  width: 30px;
  height: 30px;
  border: 2px solid #1a73e8;
  border-radius: 50%;
  background: #eaf2ff;
  color: #1557b0;
  font-size: 13px;
  font-weight: 700;
}

.g1-avatar.is-lg {
  width: 38px;
  height: 38px;
  font-size: 15px;
}

.g1-body {
  display: grid;
  grid-template-columns: 185px minmax(0, 1fr);
  flex: 1;
}

.g1-body.is-dimmed {
  opacity: 0.45;
}

.g1-sidebar {
  display: flex;
  flex-direction: column;
  gap: 6px;
  padding: 16px 12px;
  border-right: 1px solid #edf2fa;
  background: #f8faff;
}

.g1-sidebar span {
  padding: 8px 12px;
  border-radius: 999px;
  color: #46566d;
  font-size: 12.5px;
  font-weight: 550;
}

.g1-sidebar span.is-on {
  background: #d3e3fd;
  color: #0b57d0;
  font-weight: 650;
}

.g1-main {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 24px;
}

.g1-hello {
  color: #1f1f1f;
  font-size: 24px;
  font-weight: 600;
}

.g1-plan-box {
  width: min(380px, 100%);
  padding: 18px 20px;
  border: 1px solid #dce6f7;
  border-radius: 14px;
  background: #f8faff;
}

.g1-plan-sub {
  display: block;
  margin-bottom: 4px;
  color: #5f6368;
  font-size: 12px;
}

.g1-plan-box strong {
  display: block;
  margin-bottom: 6px;
  color: #172235;
  font-size: 16px;
}

.g1-plan-box p {
  margin: 0;
  color: #5c6d82;
  font-size: 12px;
  line-height: 1.6;
}

.g1-account-popover {
  position: absolute;
  right: 18px;
  top: 58px;
  width: 256px;
  padding: 16px;
  border: 1px solid #c7dcff;
  border-radius: 16px;
  background: #fff;
  box-shadow: 0 16px 36px rgba(26, 115, 232, 0.16);
  animation: gPopUp 0.35s cubic-bezier(0.22, 1, 0.36, 1) 4.15s both;
}

.g1-pop-head {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 10px;
}

.g1-pop-head strong {
  display: block;
  color: #172235;
  font-size: 13px;
}

.g1-pop-head span {
  color: #5f6368;
  font-size: 12px;
}

.g1-pop-status {
  padding: 7px 10px;
  border-radius: 9px;
  background: #eaf2ff;
  color: #1557b0;
  font-size: 12px;
  font-weight: 650;
}

/* ===== 场景 2：Google 付款中心关闭支付资料（定宽定高精准对齐） ===== */
.g-scene-payments {
  display: flex;
  flex-direction: column;
  background: #f8f9fa;
}

.gp-topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 52px;
  padding: 0 22px;
  background: #fff;
  border-bottom: 1px solid #e0e6ed;
}

.gp-nav {
  display: flex;
  gap: 16px;
  color: #5f6368;
  font-size: 12.5px;
}

.gp-nav .is-on {
  color: #1a73e8;
  font-weight: 650;
  border-bottom: 2px solid #1a73e8;
  padding-bottom: 4px;
}

.gp-scroll-viewport {
  flex: 1;
  overflow: hidden;
  padding: 16px 24px;
}

.gp-scroll-content {
  width: 540px;
  max-width: 100%;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  gap: 14px;
  animation: g2ScrollDown 7.4s cubic-bezier(0.25, 0.85, 0.3, 1) forwards;
}

.gp-card {
  padding: 16px 18px;
  border: 1px solid #dadce0;
  border-radius: 10px;
  background: #fff;
}

.gp-card-1 { height: 130px; }
.gp-card-2 { height: 110px; }
.gp-card-3 { height: 84px; }

.gp-card-title {
  margin-bottom: 10px;
  color: #202124;
  font-size: 14px;
  font-weight: 650;
}

.gp-row {
  display: flex;
  justify-content: space-between;
  padding: 5px 0;
  border-top: 1px solid #f1f3f4;
  font-size: 12px;
  color: #5f6368;
}

.gp-row b {
  color: #202124;
  font-weight: 600;
}

.gp-close-card {
  border-color: #c7dcff;
  background: #f8fbff;
}

.gp-close-link {
  display: inline-block;
  padding: 4px 8px;
  margin-left: -8px;
  border-radius: 6px;
  color: #1a73e8;
  font-size: 13px;
  font-weight: 650;
}

.gp-modal-backdrop {
  position: absolute;
  inset: 0;
  z-index: 12;
  display: grid;
  place-items: center;
  background: rgba(23, 34, 53, 0.42);
  opacity: 0;
  pointer-events: none;
}

.gp-modal {
  width: 440px;
  max-width: calc(100% - 32px);
  height: 244px;
  padding: 20px 24px;
  border-radius: 14px;
  background: #fff;
  box-shadow: 0 20px 50px rgba(23, 34, 53, 0.24);
  display: flex;
  flex-direction: column;
}

.gp-modal-title {
  height: 24px;
  margin-bottom: 8px;
  color: #202124;
  font-size: 16px;
  font-weight: 700;
}

.gp-modal-desc {
  height: 40px;
  margin: 0 0 12px;
  color: #5f6368;
  font-size: 12.5px;
  line-height: 1.55;
}

.gp-select {
  position: relative;
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 40px;
  margin-bottom: 14px;
  padding: 0 12px;
  border: 1.5px solid #cbd5e1;
  border-radius: 8px;
  background: #fafbfd;
  font-size: 13px;
}

.gp-select-placeholder { color: #8a99ad; }

.gp-select-value {
  position: absolute;
  left: 12px;
  color: #172235;
  font-weight: 650;
  opacity: 0;
}

.gp-modal-actions {
  display: flex;
  justify-content: flex-end;
  align-items: center;
  gap: 10px;
  height: 36px;
}

.gp-btn-cancel {
  padding: 7px 14px;
  color: #1a73e8;
  font-size: 13px;
  font-weight: 600;
}

.gp-btn-confirm {
  display: grid;
  place-items: center;
  width: 112px;
  height: 36px;
  border-radius: 7px;
  background: #1a73e8;
  color: #fff;
  font-size: 13px;
  font-weight: 650;
}

.gp-closed-toast {
  margin-top: 10px;
  padding: 6px 10px;
  border-radius: 8px;
  background: #eaf2ff;
  color: #1557b0;
  font-size: 12px;
  font-weight: 650;
  text-align: center;
}

/* ===== 场景 3：Google Play 设置（定宽定高精准对齐） ===== */
.g-scene-play {
  display: flex;
  flex-direction: column;
  background: #f8f9fa;
}

.gplay-topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 52px;
  padding: 0 22px;
  background: #fff;
  border-bottom: 1px solid #e0e6ed;
}

.gplay-brand {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #202124;
  font-size: 15px;
}

.gplay-tri { color: #1a73e8; font-size: 16px; }

.gplay-nav {
  display: flex;
  gap: 16px;
  color: #5f6368;
  font-size: 12.5px;
}

.gplay-nav .is-on { color: #1a73e8; font-weight: 650; }

.gplay-body {
  display: grid;
  flex: 1;
  place-items: center;
  padding: 20px 24px;
}

.gplay-card {
  width: 520px;
  max-width: 100%;
  height: 264px;
  padding: 22px 24px;
  border: 1px solid #dadce0;
  border-radius: 14px;
  background: #fff;
  box-shadow: 0 10px 26px rgba(23, 34, 53, 0.05);
}

.gplay-section-title {
  margin-bottom: 8px;
  color: #202124;
  font-size: 16px;
  font-weight: 700;
}

.gplay-sub {
  margin-bottom: 10px;
  color: #5f6368;
  font-size: 12.5px;
}

.gplay-radio-row {
  display: flex;
  align-items: center;
  gap: 10px;
  height: 42px;
  margin-bottom: 10px;
  padding: 0 12px;
  border: 1.5px solid #e2e8f0;
  border-radius: 10px;
  color: #202124;
  font-size: 13px;
}

.gplay-radio-dot {
  width: 16px;
  height: 16px;
  border: 2px solid #9aa0a6;
  border-radius: 50%;
  flex-shrink: 0;
}

.gplay-note {
  margin: 10px 0 12px;
  color: #5f6368;
  font-size: 12px;
}

.gplay-footer-row {
  display: flex;
  align-items: center;
  gap: 12px;
}

.gplay-update-btn {
  display: grid;
  place-items: center;
  width: 72px;
  height: 36px;
  border-radius: 8px;
  background: #cbd5e1;
  color: #fff;
  font-size: 13px;
  font-weight: 650;
}

.gplay-saved-toast {
  padding: 5px 12px;
  border-radius: 999px;
  background: #eaf2ff;
  color: #1557b0;
  font-size: 12px;
  font-weight: 650;
}

/* ===== 场景 4 & 7：EasySub（Gemini 蓝色主题） ===== */
.g-scene-easysub {
  display: flex;
  flex-direction: column;
  background: #f5f8ff;
}

.mock-es-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 44px;
  padding: 0 22px;
  background: #fff;
  border-bottom: 1px solid #d6e2f5;
}

.mock-es-brand {
  display: flex;
  align-items: center;
  gap: 7px;
  color: #172235;
  font-size: 14px;
  font-weight: 700;
}

.mock-es-brand i {
  display: grid;
  place-items: center;
  width: 22px;
  height: 22px;
  border-radius: 6px;
  background: #1a73e8;
  color: #fff;
  font-style: normal;
  font-size: 12px;
}

.mock-es-nav {
  display: flex;
  gap: 14px;
  color: #64748b;
  font-size: 12px;
  font-weight: 500;
}

.mock-es-nav .is-on { color: #1a73e8; font-weight: 650; }

.mock-es-body {
  position: relative;
  display: grid;
  flex: 1;
  place-items: center;
  padding: 16px 24px;
}

.g4-body-stack .mock-es-card,
.g7-body-stack .mock-es-card {
  grid-area: 1 / 1;
}

.mock-es-card {
  width: 520px;
  max-width: 100%;
  padding: 20px 24px;
  border: 1px solid #d6e2f5;
  border-radius: 16px;
  background: #fff;
  box-shadow: 0 12px 30px rgba(23, 34, 53, 0.06);
}

.mock-es-steps {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 8px;
  margin-bottom: 14px;
}

.mock-es-steps span {
  padding: 5px 8px;
  border-radius: 8px;
  background: #eaf0fb;
  color: #6d7f99;
  font-size: 12px;
  font-weight: 600;
  text-align: center;
}

.mock-es-steps span.is-current {
  background: #eaf2ff;
  color: #1557b0;
  border: 1px solid #c7dcff;
}

.mock-es-steps span.is-done { background: #1a73e8; color: #fff; }

.mock-es-row-between {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  margin-bottom: 8px;
}

.mock-es-label { color: #172235; font-size: 13px; font-weight: 650; }
.mock-es-sub { color: #6d7f99; font-size: 12px; }

.mock-es-chip,
.mock-verified-pill {
  padding: 2px 9px;
  border-radius: 999px;
  background: #eaf2ff;
  color: #1557b0;
  font-size: 11px;
  font-weight: 650;
}

.g4-download-box {
  display: flex;
  flex-direction: column;
  gap: 6px;
  margin-bottom: 10px;
  padding: 10px 12px;
  border: 1px solid #c7dcff;
  border-radius: 10px;
  background: #eaf2ff;
  color: #1557b0;
  font-size: 12px;
  line-height: 1.55;
}

.g4-download-box code {
  padding: 1px 5px;
  border-radius: 4px;
  background: #fff;
  font-size: 11.5px;
}

.g4-dl-link {
  display: inline-block;
  font-style: normal;
  font-weight: 700;
  text-decoration: underline;
  padding: 1px 6px;
  border-radius: 6px;
  color: #1a73e8;
  transform-origin: center;
}

.g4-chrome-dl-bubble {
  position: absolute;
  right: 14px;
  top: 8px;
  z-index: 15;
  width: 264px;
  padding: 11px 13px;
  border: 1px solid #c7dcff;
  border-radius: 12px;
  background: #fff;
  box-shadow: 0 14px 32px rgba(23, 34, 53, 0.18);
}

.g4-dl-bubble-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 6px;
  color: #5f6368;
  font-size: 11px;
  font-weight: 600;
}

.g4-dl-bubble-ok {
  padding: 1px 7px;
  border-radius: 999px;
  background: #eaf2ff;
  color: #1557b0;
}

.g4-dl-bubble-file {
  margin-bottom: 5px;
  color: #172235;
  font-size: 12.5px;
  font-weight: 650;
}

.g4-dl-bubble-unzip {
  padding: 5px 8px;
  border-radius: 7px;
  background: #f4f8ff;
  color: #1557b0;
  font-size: 11.5px;
}

.mock-es-input,
.mock-es-textarea {
  position: relative;
  margin-bottom: 12px;
  padding: 11px 13px;
  border: 1.5px solid #cbd5e1;
  border-radius: 10px;
  background: #fafcff;
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
  font-size: 13px;
  color: #172235;
}

.mock-es-textarea {
  min-height: 60px;
  font-size: 12px;
  line-height: 1.5;
  word-break: break-all;
}

.mock-es-textarea.is-placeholder {
  min-height: 44px;
  color: #94a3b8;
  border-color: #d6e2f5;
  margin-bottom: 0;
}

.mock-typing-code {
  display: inline-block;
  overflow: hidden;
  white-space: nowrap;
  border-right: 2px solid #1a73e8;
  max-width: fit-content;
}

.mock-paste-badge {
  position: absolute;
  right: 10px;
  top: 8px;
  padding: 2px 7px;
  border-radius: 6px;
  background: #172235;
  color: #fff;
  font-size: 10px;
  opacity: 0;
}

.mock-es-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 40px;
  padding: 0 16px;
  border-radius: 10px;
  background: #1a73e8;
  color: #fff;
  font-size: 13px;
  font-weight: 650;
}

.mock-confirm-rows {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 12px;
  padding: 10px 12px;
  border-radius: 10px;
  background: #f5f8ff;
  font-size: 13px;
}

.mock-confirm-rows > div { display: flex; justify-content: space-between; }
.mock-confirm-rows span { color: #5c6d82; }
.mock-confirm-rows strong { color: #172235; }

.mock-order-progress { margin-top: 12px; }

.mock-progress-track {
  height: 8px;
  overflow: hidden;
  border-radius: 999px;
  background: #e2eaf5;
}

.mock-progress-bar {
  height: 100%;
  width: 0;
  border-radius: 999px;
  background: #1a73e8;
}

.mock-done-pill {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 7px;
  margin-top: 12px;
  padding: 9px 14px;
  border: 1px solid #c7dcff;
  border-radius: 10px;
  background: #eaf2ff;
  color: #1557b0;
  font-size: 13px;
  font-weight: 650;
}

.mock-done-pill svg { width: 16px; height: 16px; }

/* ===== 场景 5：chrome://extensions 安装扩展 ===== */
.g-scene-ext {
  display: flex;
  flex-direction: column;
  background: #f8f9fa;
}

.gext-topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 54px;
  padding: 0 24px;
  background: #fff;
  border-bottom: 1px solid #dadce0;
}

.gext-title { color: #202124; font-size: 16px; font-weight: 650; }

.gext-dev-toggle {
  display: flex;
  align-items: center;
  gap: 10px;
  color: #202124;
  font-size: 13px;
  font-weight: 600;
}

.gext-switch {
  position: relative;
  display: inline-block;
  width: 38px;
  height: 22px;
  border-radius: 999px;
  background: #cbd5e1;
}

.gext-switch i {
  position: absolute;
  left: 3px;
  top: 3px;
  width: 16px;
  height: 16px;
  border-radius: 50%;
  background: #fff;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.25);
}

.gext-body {
  position: relative;
  display: flex;
  flex: 1;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  padding: 20px 24px;
}

.gext-dropzone {
  width: min(500px, 100%);
  padding: 28px 20px;
  border: 2px dashed #93c5fd;
  border-radius: 14px;
  background: #eff6ff;
  text-align: center;
  color: #1e40af;
  font-size: 13px;
}

.gext-folder {
  position: absolute;
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 9px 14px;
  border: 1px solid #93c5fd;
  border-radius: 10px;
  background: #fff;
  color: #172235;
  font-size: 12.5px;
  font-weight: 650;
  box-shadow: 0 12px 26px rgba(26, 115, 232, 0.2);
}

.gext-installed-card {
  display: flex;
  align-items: center;
  gap: 12px;
  width: min(500px, 100%);
  padding: 14px 16px;
  border: 1px solid #c7dcff;
  border-radius: 12px;
  background: #fff;
  box-shadow: 0 10px 24px rgba(26, 115, 232, 0.1);
}

.gext-ext-icon {
  display: grid;
  place-items: center;
  width: 38px;
  height: 38px;
  border-radius: 10px;
  background: #1a73e8;
  color: #fff;
  font-size: 18px;
  flex-shrink: 0;
}

.gext-ext-meta { flex: 1; min-width: 0; }
.gext-ext-meta strong { display: block; color: #172235; font-size: 13.5px; }
.gext-ext-meta em { font-style: normal; color: #6d7f99; font-size: 11px; }
.gext-ext-meta span { color: #5c6d82; font-size: 12px; }

.gext-ext-status {
  padding: 4px 10px;
  border-radius: 999px;
  background: #eaf2ff;
  color: #1557b0;
  font-size: 11px;
  font-weight: 650;
  flex-shrink: 0;
}

/* ===== 场景 6：插件弹窗（定高对齐复制按钮） ===== */
.gext-popup {
  position: absolute;
  right: 16px;
  top: 10px;
  z-index: 12;
  width: 340px;
  padding: 16px;
  border: 1px solid #c7dcff;
  border-radius: 16px;
  background: #f8fbff;
  box-shadow: 0 20px 44px rgba(23, 34, 53, 0.22);
}

.gext-pop-head {
  display: flex;
  align-items: center;
  gap: 10px;
  height: 36px;
  margin-bottom: 12px;
}

.gext-pop-logo {
  display: grid;
  place-items: center;
  width: 34px;
  height: 34px;
  border-radius: 10px;
  background: #1a73e8;
  color: #fff;
  font-size: 16px;
}

.gext-pop-head strong { display: block; color: #172235; font-size: 14px; }
.gext-pop-head span { color: #5c6d82; font-size: 11px; }

.gext-pop-platforms {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 5px;
  height: 44px;
  margin-bottom: 12px;
  padding: 4px;
  border-radius: 10px;
  background: #fff;
  border: 1px solid #e2ebf8;
}

.gext-pop-platforms span {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 1px;
  border-radius: 7px;
  color: #5c6d82;
  line-height: 1.2;
}

.gext-pop-platforms b {
  font-size: 11px;
  font-weight: 700;
}

.gext-pop-platforms em {
  font-style: normal;
  font-size: 9.5px;
  color: #8a99ad;
}

.gext-pop-platforms span.is-active {
  background: #1a73e8;
  color: #fff;
}

.gext-pop-platforms span.is-active em {
  color: rgba(255, 255, 255, 0.9);
}

.gext-pop-card {
  padding: 12px;
  border: 1px solid #c7dcff;
  border-radius: 12px;
  background: #fff;
}

.gext-pop-account {
  display: flex;
  align-items: center;
  gap: 6px;
  height: 20px;
  margin-bottom: 6px;
  font-size: 12.5px;
}

.gext-pop-account em {
  font-style: normal;
  padding: 1px 6px;
  border-radius: 999px;
  background: #eaf2ff;
  color: #1557b0;
  font-size: 10px;
  font-weight: 700;
}

.gext-pop-account i.is-current {
  font-style: normal;
  padding: 1px 6px;
  border-radius: 999px;
  background: #ecfaf4;
  color: #097a58;
  font-size: 10px;
  font-weight: 650;
}

.gext-pop-check {
  height: 18px;
  margin-bottom: 10px;
  color: #1a73e8;
  font-size: 11.5px;
  font-weight: 600;
}

.gext-pop-actions {
  display: grid;
  grid-template-columns: 1fr auto;
  gap: 8px;
}

.gext-pop-copy {
  display: grid;
  place-items: center;
  height: 36px;
  border-radius: 9px;
  background: #1a73e8;
  color: #fff;
  font-size: 12.5px;
  font-weight: 650;
}

.gext-pop-dl {
  display: grid;
  place-items: center;
  padding: 0 11px;
  height: 36px;
  border: 1px solid #d6e2f5;
  border-radius: 9px;
  color: #46566d;
  font-size: 12px;
}

.gext-pop-copied {
  margin-top: 10px;
  padding: 7px 10px;
  border-radius: 8px;
  background: #eaf2ff;
  color: #1557b0;
  font-size: 11.5px;
  font-weight: 650;
  text-align: center;
}

/* ===== 场景 8：刷新生效 ===== */
.mock-reload-bar {
  position: absolute;
  top: 0;
  left: 0;
  z-index: 16;
  height: 3px;
  width: 0;
  background: #1a73e8;
}

.mock-reload-flash {
  position: absolute;
  inset: 0;
  z-index: 14;
  background: #fff;
  opacity: 0;
  pointer-events: none;
}

.g8-status-dot {
  color: #1a73e8;
  font-size: 12px;
  font-weight: 650;
  animation: gPopUp 0.4s ease 1.45s both;
}

.g8-active-card {
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
  width: min(400px, 100%);
  padding: 26px 24px;
  border: 1px solid #c7dcff;
  border-radius: 18px;
  background: #eaf2ff;
  box-shadow: 0 14px 32px rgba(26, 115, 232, 0.12);
  animation: gPopUp 0.45s cubic-bezier(0.22, 1, 0.36, 1) 1.6s both;
}

.g8-active-icon {
  display: grid;
  place-items: center;
  width: 48px;
  height: 48px;
  margin-bottom: 12px;
  border-radius: 50%;
  background: #1a73e8;
  color: #fff;
}

.g8-active-icon svg { width: 24px; height: 24px; }
.g8-active-card strong { margin-bottom: 6px; color: #172235; font-size: 20px; }

.g8-active-plan {
  margin-bottom: 10px;
  padding: 4px 12px;
  border-radius: 999px;
  background: #fff;
  color: #1557b0;
  font-size: 13px;
  font-weight: 650;
}

.g8-active-card p { margin: 0; color: #46566d; font-size: 12.5px; line-height: 1.6; }

/* ===== 8 步精准对齐的时间轴动效 ===== */
/* Step 1 (6.4s)：地址栏输入 one.google.com 回车打开 → 登录 Google → 点右上角头像 → 移向地址栏衔接第 2 步 */
.g1-pointer { animation: g1Pointer 6.4s cubic-bezier(0.25, 0.9, 0.3, 1) both; }
.g1-ripple-email { left: 50%; top: 296px; animation: gRipple 0.5s ease-out 1.5s both; }
.g1-ripple-login { left: 50%; top: 352px; animation: gRipple 0.5s ease-out 2.65s both; }
.g1-ripple-avatar { left: calc(100% - 35px); top: 112px; animation: gRipple 0.55s ease-out 3.95s both; }
.g1-ripple-addr { left: 320px; top: 63px; animation: gRipple 0.5s ease-out 5.95s both; }
.g1-email-field { animation: g1InputFocus 6.4s ease both; }
.g1-email-typing { animation: gTypeGmail 1s steps(14, end) 1.6s both; }
.g1-login-submit { animation: gBtnPress 0.35s ease 2.65s 1; }

/* Step 2 (7.4s)：输入付款中心网址回车进入 → 滚动到底部精准点「关闭支付资料」→ 弹窗精准选「其他」→ 精准点蓝色确认 → 移向地址栏 */
.g2-pointer { animation: g2Pointer 7.4s cubic-bezier(0.25, 0.9, 0.3, 1) both; }
.g2-ripple-link { left: calc(50% - 210px); top: 364px; animation: gRipple 0.55s ease-out 2.65s both; }
.g2-ripple-sel { left: 50%; top: 298px; animation: gRipple 0.55s ease-out 3.9s both; }
.g2-ripple-btn { left: calc(50% + 140px); top: 352px; animation: gRipple 0.55s ease-out 5.05s both; }
.g2-ripple-addr { left: 320px; top: 63px; animation: gRipple 0.5s ease-out 6.9s both; }
.g2-close-link { animation: gBtnPress 0.35s ease 2.65s 1; }
.g2-modal { animation: g2ShowModal 7.4s ease forwards; }
.g2-select { animation: g2FocusSelect 7.4s ease forwards; }
.g2-sel-empty { animation: g2HideEmpty 7.4s ease forwards; }
.g2-sel-chosen { animation: g2ShowChosen 7.4s ease forwards; }
.g2-confirm-btn { animation: gBtnPress 0.35s ease 5.05s 1; }
.g2-done-toast { animation: gPopUp 0.4s ease 5.35s both; }

/* Step 3 (6.2s)：输入 Play 设置网址回车进入 → 精准勾选「仅在通过 play.google.com 安装应用时」→ 精准点「更新」→ 点顶部 EasySub 标签 */
.g3-pointer { animation: g3Pointer 6.2s cubic-bezier(0.25, 0.9, 0.3, 1) both; }
.g3-ripple-radio { left: calc(50% - 80px); top: 320px; animation: gRipple 0.55s ease-out 2.05s both; }
.g3-ripple-btn { left: calc(50% - 200px); top: 404px; animation: gRipple 0.55s ease-out 3.25s both; }
.g3-ripple-tab { left: 372px; top: 24px; animation: gRipple 0.55s ease-out 5.7s both; }
.g3-dot-1 { animation: g3Dot1Off 6.2s ease forwards; }
.g3-dot-2 { animation: g3Dot2On 6.2s ease forwards; }
.g3-radio-target { animation: g3RowSelect 6.2s ease forwards; }
.g3-update-btn { animation: g3UpdateBtn 6.2s ease forwards; }
.g3-saved-toast { animation: gPopUp 0.4s ease 3.55s both; }

/* Step 4 (6.2s)：输入 CDK 验证 → 切入第 2 步 → 放大突出点击下载链接 → Chrome 右上角弹出下载与解压气泡 → 点顶部扩展程序标签 */
.g4-pointer { animation: g4Pointer 6.2s cubic-bezier(0.25, 0.9, 0.3, 1) both; }
.g4-ripple-1 { left: 50%; top: 326px; animation: gRipple 0.5s ease-out 0.5s both; }
.g4-ripple-2 { left: 50%; top: 379px; animation: gRipple 0.5s ease-out 1.85s both; }
.g4-ripple-dl { left: calc(50% - 115px); top: 310px; animation: gRipple 0.55s ease-out 3.1s both; }
.g4-ripple-tab { left: 250px; top: 24px; animation: gRipple 0.55s ease-out 5.7s both; }
.g4-input { animation: gInputFocus 6.2s ease both; }
.g4-typing { animation: gTypeCode 1.15s steps(19, end) 0.6s both; }
.g4-btn { animation: gBtnPress 0.35s ease 1.85s 1; }
.g4-card-step1 { animation: g4Hide1 6.2s ease forwards; }
.g4-card-step2 { animation: g4Show2 6.2s ease forwards; }
.g4-dl-zoom { animation: g4LinkZoom 6.2s ease forwards; }
.g4-dl-bubble-anim { animation: gPopUp 0.45s cubic-bezier(0.22, 1, 0.36, 1) 3.4s both; }

/* Step 5 (6.6s)：输入 chrome://extensions 回车进入 → 开启开发者模式 → 拖入解压文件夹 → 生成已安装卡片 → 点顶部 Google 标签 */
.g5-pointer { animation: g5Pointer 6.6s cubic-bezier(0.25, 0.9, 0.3, 1) both; }
.g5-ripple-dev { left: calc(100% - 43px); top: 113px; animation: gRipple 0.55s ease-out 1.85s both; }
.g5-ripple-tab { left: 128px; top: 24px; animation: gRipple 0.55s ease-out 6.1s both; }
.g5-switch { animation: g5SwitchOn 6.6s ease forwards; }
.g5-switch-knob { animation: g5KnobSlide 6.6s ease forwards; }
.g5-dropzone { animation: g5DropzoneGlow 6.6s ease forwards; }
.g5-folder { animation: g5FolderDrag 6.6s cubic-bezier(0.25, 0.9, 0.3, 1) forwards; }
.g5-installed { animation: gPopUp 0.45s cubic-bezier(0.22, 1, 0.36, 1) 4.1s both; }

/* Step 6 (5.8s)：精准点击地址栏右侧蓝色闪电 → 弹出插件窗口 → 精准点击「复制 JSON」→ 点顶部 EasySub 标签 */
.g6-pointer { animation: g6Pointer 5.8s cubic-bezier(0.25, 0.9, 0.3, 1) both; }
.g6-ripple-bolt { left: calc(100% - 28px); top: 63px; animation: gRipple 0.55s ease-out 0.75s both; }
.g6-ripple-copy { left: calc(100% - 220px); top: 290px; animation: gRipple 0.55s ease-out 2.55s both; }
.g6-ripple-tab { left: 372px; top: 24px; animation: gRipple 0.55s ease-out 5.3s both; }
.g6-popup { animation: gPopUp 0.4s cubic-bezier(0.22, 1, 0.36, 1) 0.95s both; }
.g6-copy-btn { animation: gBtnPress 0.4s ease 2.55s 1; }
.g6-copied-toast { animation: gPopUp 0.4s ease 2.85s both; }

/* Step 7 (5.6s)：精准点输入框粘贴 JSON → 精准点校验账号 → 精准点确认兑换 → 点顶部 Google 标签 */
.g7-pointer { animation: g7Pointer 5.6s cubic-bezier(0.25, 0.9, 0.3, 1) both; }
.g7-ripple-paste { left: 50%; top: 328px; animation: gRipple 0.5s ease-out 0.55s both; }
.g7-ripple-verify { left: 50%; top: 390px; animation: gRipple 0.5s ease-out 1.65s both; }
.g7-ripple-confirm { left: 50%; top: 349px; animation: gRipple 0.5s ease-out 2.85s both; }
.g7-ripple-tab { left: 128px; top: 24px; animation: gRipple 0.55s ease-out 5.15s both; }
.g7-textarea { animation: gInputFocus 5.6s ease both; }
.g7-paste-kbd { animation: gFlashBadge 0.85s ease 0.65s both; }
.g7-paste { animation: gPopUp 0.3s ease 0.75s both; }
.g7-verify-btn { animation: gBtnPress 0.35s ease 1.65s 1; }
.g7-card-token { animation: g7HideToken 5.6s ease forwards; }
.g7-card-order { animation: g7ShowOrder 5.6s ease forwards; }
.g7-confirm-btn { animation: gBtnPress 0.35s ease 2.85s 1; }
.g7-progress-box { animation: gPopUp 0.25s ease 3.05s both; }
.g7-bar { animation: gFillBar 1.25s cubic-bezier(0.22, 1, 0.36, 1) 3.15s forwards; }
.g7-done { animation: gPopUp 0.35s ease 4.35s both; }

/* Step 8 (4.8s)：点地址栏刷新按钮 → 重载生效 */
.g8-pointer { animation: g8Pointer 4.8s cubic-bezier(0.25, 0.9, 0.3, 1) both; }
.g8-ripple { left: 62px; top: 63px; animation: gRipple 0.6s ease-out 0.6s both; }
.g8-load-bar { animation: g8LoadBar 0.9s ease-out 0.7s both; }
.g8-flash { animation: gReloadFlash 0.55s ease 1.1s 1; }

/* ===== Keyframes ===== */
@keyframes gFadeIn { from { opacity: 0.75; } to { opacity: 1; } }
@keyframes gRipple { 0% { transform: scale(0.35); opacity: 0.9; } 100% { transform: scale(1.75); opacity: 0; } }
@keyframes gPopUp { from { opacity: 0; transform: translateY(8px) scale(0.97); } to { opacity: 1; transform: translateY(0) scale(1); } }
@keyframes gBtnPress { 0%, 100% { transform: scale(1); } 45% { transform: scale(0.95); } }
@keyframes gTypeGmail { from { width: 0; } to { width: 14ch; } }
@keyframes gTypeCode { from { width: 0; } to { width: 19ch; } }
@keyframes gFillBar { from { width: 6%; } to { width: 100%; } }
@keyframes gFlashBadge { 0% { opacity: 0; } 25%, 75% { opacity: 1; } 100% { opacity: 0; } }
@keyframes gReloadFlash { 0%, 100% { opacity: 0; } 45% { opacity: 0.78; } }
@keyframes gInputFocus { 0%, 8% { border-color: #cbd5e1; box-shadow: none; } 12%, 100% { border-color: #1a73e8; box-shadow: 0 0 0 3px rgba(26, 115, 232, 0.16); } }

@keyframes g1HideLogin { 0%, 45% { opacity: 1; } 51%, 100% { opacity: 0; pointer-events: none; } }
@keyframes g1ShowLogged { 0%, 47% { opacity: 0; } 53%, 100% { opacity: 1; } }
@keyframes g1InputFocus { 0%, 22% { border-color: #cbd5e1; box-shadow: none; } 26%, 100% { border-color: #1a73e8; box-shadow: 0 0 0 3px rgba(26, 115, 232, 0.16); } }

@keyframes g1Pointer {
  0%, 19% { left: 320px; top: 63px; opacity: 1; }
  23% { left: 50%; top: 296px; transform: scale(1); }
  25% { left: 50%; top: 296px; transform: scale(0.85); }
  28% { left: 50%; top: 296px; transform: scale(1); }
  37% { left: 50%; top: 296px; }
  41% { left: 50%; top: 352px; transform: scale(1); }
  44% { left: 50%; top: 352px; transform: scale(0.85); }
  47% { left: 50%; top: 352px; transform: scale(1); }
  61% { left: calc(100% - 35px); top: 112px; transform: scale(1); }
  64% { left: calc(100% - 35px); top: 112px; transform: scale(0.85); }
  68% { left: calc(100% - 35px); top: 112px; transform: scale(1); }
  82% { left: calc(100% - 35px); top: 112px; }
  92% { left: 320px; top: 63px; transform: scale(1); }
  96% { left: 320px; top: 63px; transform: scale(0.85); }
  100% { left: 320px; top: 63px; transform: scale(1); }
}

@keyframes gUrlCoverOut {
  0%, 82% { opacity: 1; }
  100% { opacity: 0; pointer-events: none; }
}
@keyframes gUrlLoadProgress { from { width: 0%; } to { width: 100%; } }

@keyframes g2ScrollDown {
  0%, 22% { transform: translateY(0); }
  34%, 100% { transform: translateY(-110px); }
}

@keyframes g2ShowModal { 0%, 38% { opacity: 0; } 43%, 100% { opacity: 1; } }
@keyframes g2FocusSelect { 0%, 52% { border-color: #cbd5e1; } 56%, 100% { border-color: #1a73e8; box-shadow: 0 0 0 3px rgba(26, 115, 232, 0.14); } }
@keyframes g2HideEmpty { 0%, 53% { opacity: 1; } 57%, 100% { opacity: 0; } }
@keyframes g2ShowChosen { 0%, 54% { opacity: 0; } 58%, 100% { opacity: 1; } }

@keyframes g2Pointer {
  0%, 20% { left: 320px; top: 63px; opacity: 1; }
  35% { left: calc(50% - 210px); top: 364px; transform: scale(1); }
  38% { left: calc(50% - 210px); top: 364px; transform: scale(0.85); }
  41% { left: calc(50% - 210px); top: 364px; transform: scale(1); }
  52% { left: 50%; top: 298px; transform: scale(1); }
  55% { left: 50%; top: 298px; transform: scale(0.85); }
  58% { left: 50%; top: 298px; transform: scale(1); }
  67% { left: calc(50% + 140px); top: 352px; transform: scale(1); }
  70% { left: calc(50% + 140px); top: 352px; transform: scale(0.85); }
  73% { left: calc(50% + 140px); top: 352px; transform: scale(1); }
  84% { left: calc(50% + 140px); top: 352px; }
  93% { left: 320px; top: 63px; transform: scale(1); }
  96% { left: 320px; top: 63px; transform: scale(0.85); }
  100% { left: 320px; top: 63px; transform: scale(1); }
}

@keyframes g3Dot1Off {
  0%, 32% { border-color: #1a73e8; box-shadow: inset 0 0 0 3px #fff; background: #1a73e8; }
  36%, 100% { border-color: #9aa0a6; box-shadow: none; background: transparent; }
}
@keyframes g3Dot2On {
  0%, 32% { border-color: #9aa0a6; box-shadow: none; background: transparent; }
  36%, 100% { border-color: #1a73e8; box-shadow: inset 0 0 0 3px #fff; background: #1a73e8; }
}
@keyframes g3RowSelect {
  0%, 32% { border-color: #e2e8f0; background: #fff; }
  36%, 100% { border-color: #1a73e8; background: #eaf2ff; }
}
@keyframes g3UpdateBtn {
  0%, 34% { background: #cbd5e1; transform: scale(1); }
  39%, 50% { background: #1a73e8; transform: scale(1); }
  54% { background: #1557b0; transform: scale(0.95); }
  58%, 100% { background: #1a73e8; transform: scale(1); }
}

@keyframes g3Pointer {
  0%, 22% { left: 320px; top: 63px; opacity: 1; }
  32% { left: calc(50% - 80px); top: 320px; transform: scale(1); }
  35% { left: calc(50% - 80px); top: 320px; transform: scale(0.85); }
  39% { left: calc(50% - 80px); top: 320px; transform: scale(1); }
  51% { left: calc(50% - 200px); top: 404px; transform: scale(1); }
  54% { left: calc(50% - 200px); top: 404px; transform: scale(0.85); }
  58% { left: calc(50% - 200px); top: 404px; transform: scale(1); }
  80% { left: calc(50% - 200px); top: 404px; }
  92% { left: 372px; top: 24px; transform: scale(1); }
  95% { left: 372px; top: 24px; transform: scale(0.85); }
  100% { left: 372px; top: 24px; transform: scale(1); }
}

@keyframes g4Hide1 { 0%, 34% { opacity: 1; } 40%, 100% { opacity: 0; pointer-events: none; } }
@keyframes g4Show2 { 0%, 36% { opacity: 0; pointer-events: none; } 42%, 100% { opacity: 1; } }

@keyframes g4LinkZoom {
  0%, 42% { background: transparent; color: #1a73e8; transform: scale(1); }
  48% { background: #1a73e8; color: #fff; transform: scale(1.16); box-shadow: 0 4px 12px rgba(26, 115, 232, 0.35); }
  53% { background: #1557b0; color: #fff; transform: scale(1.06); }
  60%, 100% { background: #1a73e8; color: #fff; transform: scale(1.1); }
}

@keyframes g4Pointer {
  0% { left: 372px; top: 24px; opacity: 1; }
  8% { left: 50%; top: 326px; transform: scale(1); }
  10% { left: 50%; top: 326px; transform: scale(0.85); }
  13% { left: 50%; top: 326px; transform: scale(1); }
  26% { left: 50%; top: 326px; }
  30% { left: 50%; top: 379px; transform: scale(1); }
  33% { left: 50%; top: 379px; transform: scale(0.85); }
  36% { left: 50%; top: 379px; transform: scale(1); }
  49% { left: calc(50% - 115px); top: 310px; transform: scale(1); }
  52% { left: calc(50% - 115px); top: 310px; transform: scale(0.85); }
  56% { left: calc(50% - 115px); top: 310px; transform: scale(1); }
  78% { left: calc(50% - 115px); top: 310px; }
  91% { left: 250px; top: 24px; transform: scale(1); }
  95% { left: 250px; top: 24px; transform: scale(0.85); }
  100% { left: 250px; top: 24px; transform: scale(1); }
}

@keyframes g5SwitchOn { 0%, 27% { background: #cbd5e1; } 31%, 100% { background: #1a73e8; } }
@keyframes g5KnobSlide { 0%, 27% { transform: translateX(0); } 31%, 100% { transform: translateX(16px); } }
@keyframes g5DropzoneGlow {
  0%, 44% { border-color: #cbd5e1; background: #f8fafc; }
  53%, 65% { border-color: #1a73e8; background: #dbeafe; }
  69%, 100% { border-color: #c7dcff; background: #eff6ff; }
}
@keyframes g5FolderDrag {
  0%, 35% { right: 40px; bottom: 24px; opacity: 0; transform: scale(0.95); }
  41% { right: 40px; bottom: 24px; opacity: 1; transform: scale(1); }
  60% { right: 42%; bottom: 180px; opacity: 1; transform: scale(1.04); }
  66%, 100% { right: 42%; bottom: 180px; opacity: 0; transform: scale(0.85); }
}

@keyframes g5Pointer {
  0%, 20% { left: 250px; top: 24px; opacity: 1; }
  27% { left: calc(100% - 43px); top: 113px; transform: scale(1); }
  30% { left: calc(100% - 43px); top: 113px; transform: scale(0.85); }
  34% { left: calc(100% - 43px); top: 113px; transform: scale(1); }
  41% { left: 82%; top: 430px; }
  60% { left: 50%; top: 280px; }
  81% { left: 50%; top: 280px; }
  92% { left: 128px; top: 24px; transform: scale(1); }
  95% { left: 128px; top: 24px; transform: scale(0.85); }
  100% { left: 128px; top: 24px; transform: scale(1); }
}

@keyframes g6Pointer {
  0% { left: 128px; top: 24px; opacity: 1; }
  12% { left: calc(100% - 28px); top: 63px; transform: scale(1); }
  15% { left: calc(100% - 28px); top: 63px; transform: scale(0.85); }
  19% { left: calc(100% - 28px); top: 63px; transform: scale(1); }
  43% { left: calc(100% - 220px); top: 290px; transform: scale(1); }
  46% { left: calc(100% - 220px); top: 290px; transform: scale(0.85); }
  50% { left: calc(100% - 220px); top: 290px; transform: scale(1); }
  78% { left: calc(100% - 220px); top: 290px; }
  91% { left: 372px; top: 24px; transform: scale(1); }
  94% { left: 372px; top: 24px; transform: scale(0.85); }
  100% { left: 372px; top: 24px; transform: scale(1); }
}

@keyframes g7HideToken { 0%, 34% { opacity: 1; } 40%, 100% { opacity: 0; pointer-events: none; } }
@keyframes g7ShowOrder { 0%, 36% { opacity: 0; pointer-events: none; } 42%, 100% { opacity: 1; } }

@keyframes g7Pointer {
  0% { left: 372px; top: 24px; opacity: 1; }
  9% { left: 50%; top: 328px; transform: scale(1); }
  11% { left: 50%; top: 328px; transform: scale(0.85); }
  14% { left: 50%; top: 328px; transform: scale(1); }
  28% { left: 50%; top: 390px; transform: scale(1); }
  31% { left: 50%; top: 390px; transform: scale(0.85); }
  34% { left: 50%; top: 390px; transform: scale(1); }
  50% { left: 50%; top: 349px; transform: scale(1); }
  53% { left: 50%; top: 349px; transform: scale(0.85); }
  56% { left: 50%; top: 349px; transform: scale(1); }
  82% { left: 50%; top: 349px; }
  91% { left: 128px; top: 24px; transform: scale(1); }
  95% { left: 128px; top: 24px; transform: scale(0.85); }
  100% { left: 128px; top: 24px; transform: scale(1); }
}

@keyframes g8LoadBar { 0% { width: 0%; opacity: 1; } 85% { width: 100%; opacity: 1; } 100% { width: 100%; opacity: 0; } }

@keyframes g8Pointer {
  0% { left: 128px; top: 24px; opacity: 1; }
  12% { left: 62px; top: 63px; transform: scale(1); }
  15% { left: 62px; top: 63px; transform: scale(0.85); }
  19% { left: 62px; top: 63px; transform: scale(1); }
  45% { left: 56%; top: 260px; opacity: 0.9; }
  100% { left: 56%; top: 260px; opacity: 0.85; }
}

@media (max-width: 760px) {
  .demo-cursor-layer,
  .g1-sidebar,
  .gp-nav,
  .gplay-nav,
  .mock-es-nav,
  .gext-folder {
    display: none;
  }

  .demo-viewport {
    height: auto;
    min-height: 320px;
  }

  .g1-body {
    grid-template-columns: 1fr;
  }

  .g1-account-popover,
  .gext-popup {
    position: static;
    width: 100%;
    margin: 10px 0 0;
  }
}
</style>
