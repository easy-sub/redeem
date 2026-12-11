<template>
  <div class="demo-viewport">
    <!-- 步骤 1：地址栏输入 claude.ai 回车打开 → 登录 -->
    <div v-if="currentStep === 0" :key="`c-step-0-${playEpoch}`" class="demo-scene scene-login">
      <div class="url-loading-cover" aria-hidden="true"><div class="url-load-bar"></div></div>
      <div class="s1-login-stage">
        <div class="mock-login-card s1-login-card">
          <div class="mock-login-logo">Claude</div>
          <div class="mock-login-title">登录你的账号</div>
          <div class="mock-login-field s1-email-field">
            <span class="mock-login-typing s1-email-typing">alex@example.com</span>
          </div>
          <div class="mock-login-btn s1-login-btn">继续登录</div>
        </div>
      </div>

      <div class="s1-logged-stage scene-app">
        <div class="mock-sidebar">
          <div class="mock-sidebar-top">
            <div class="mock-new-chat"><span>＋ 新对话</span></div>
            <div class="mock-history-list">
              <span class="mock-history-item w-80"></span>
              <span class="mock-history-item w-65"></span>
              <span class="mock-history-item w-75"></span>
            </div>
          </div>
          <div class="mock-account-card s1-account-ready">
            <span class="mock-avatar">A</span>
            <div class="mock-account-meta">
              <strong>alex@example.com</strong>
              <span class="mock-logged-tag">已登录</span>
            </div>
          </div>
        </div>
        <div class="mock-chat-main">
          <div class="mock-chat-topbar">
            <span class="mock-model-pill">Claude ▾</span>
            <span class="mock-status-dot">✓ 已登录 claude.ai</span>
          </div>
          <div class="mock-chat-center">
            <div class="mock-chat-logo">今天想一起做点什么？</div>
            <div class="mock-chat-input">
              <span>给 Claude 发送消息…</span>
              <span class="mock-send-dot">↑</span>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 步骤 2：输入并校验卡密 → 直接切入第 2 步界面 -->
    <div v-else-if="currentStep === 1" :key="`c-step-1-${playEpoch}`" class="demo-scene scene-easysub">
      <div class="mock-es-header">
        <span class="mock-es-brand"><i>⚡</i> {{ brandName }}</span>
        <div class="mock-es-nav">
          <span class="is-on">订阅兑换</span>
          <span>查询 / 调换</span>
          <span>使用教程</span>
        </div>
      </div>
      <div class="mock-es-body s2-body-stack">
        <div class="mock-es-card s2-card-step1">
          <div class="mock-es-steps">
            <span class="is-current">1. 验证卡密</span>
            <span>2. 校验账号</span>
            <span>3. 确认兑换</span>
          </div>
          <div class="mock-es-row-between">
            <span class="mock-es-label">输入兑换卡密</span>
            <span class="mock-es-sub">Claude 订阅兑换</span>
          </div>
          <div class="mock-es-input s2-input">
            <span class="mock-typing-code s2-typing">ESUB-7C3P-2026-PRO</span>
          </div>
          <div class="mock-es-btn s2-btn"><span>验证并继续 →</span></div>
        </div>

        <div class="mock-es-card s2-card-step2">
          <div class="mock-es-steps">
            <span class="is-done">✓ 卡密已验证</span>
            <span class="is-current">2. 校验账号</span>
            <span>3. 确认兑换</span>
          </div>
          <div class="mock-es-row-between">
            <span class="mock-es-label">如何获取 sessionKey？</span>
            <span class="mock-verified-pill">✓ 卡密已验证</span>
          </div>
          <div class="mock-guide-callout">
            在 claude.ai 打开开发者工具 → 应用 → Cookie，复制 sessionKey 的值粘贴到下方。
          </div>
          <div class="mock-es-textarea is-placeholder">等待粘贴 sessionKey…</div>
          <div class="mock-es-btn is-muted"><span>校验账号 →</span></div>
        </div>
      </div>
    </div>

    <!-- 步骤 3：按 F12 从右侧呼出开发者工具 → 应用 → Cookie → 复制 sessionKey -->
    <div v-else-if="currentStep === 2" :key="`c-step-2-${playEpoch}`" class="demo-scene scene-devtools-host">
      <div class="scene-app c3-bg-app">
        <div class="mock-sidebar">
          <div class="mock-sidebar-top">
            <div class="mock-new-chat"><span>＋ 新对话</span></div>
            <div class="mock-history-list">
              <span class="mock-history-item w-80"></span>
              <span class="mock-history-item w-65"></span>
            </div>
          </div>
          <div class="mock-account-card">
            <span class="mock-avatar">A</span>
            <div class="mock-account-meta">
              <strong>alex@example.com</strong>
              <span class="mock-logged-tag">已登录</span>
            </div>
          </div>
        </div>
        <div class="mock-chat-main">
          <div class="mock-chat-topbar">
            <span class="mock-model-pill">Claude ▾</span>
            <span class="mock-status-dot">✓ 已登录 claude.ai</span>
          </div>
          <div class="mock-chat-center">
            <div class="mock-chat-logo">今天想一起做点什么？</div>
          </div>
        </div>
      </div>

      <div class="c3-f12-overlay" aria-hidden="true">
        <div class="c3-f12-badge">
          <span>按下</span>
          <kbd>F12</kbd>
          <span class="c3-f12-or">或</span>
          <kbd>⌘</kbd>+<kbd>⌥</kbd>+<kbd>I</kbd>
          <span>打开开发者工具</span>
        </div>
      </div>

      <div class="dt-drawer c3-dt-drawer">
        <div class="dt-topbar">
          <div class="dt-tabs">
            <span>元素</span>
            <span>控制台</span>
            <span>网络</span>
            <span class="dt-tab-app c3-tab-app">应用</span>
            <span>安全</span>
          </div>
          <span class="dt-shortcut-badge"><kbd>F12</kbd> 开发者工具</span>
        </div>

        <div class="dt-body">
          <div class="dt-sidebar">
            <div class="dt-group-title">存储</div>
            <div class="dt-tree-item">▸ 本地存储空间</div>
            <div class="dt-tree-item">▸ 会话存储空间</div>
            <div class="dt-tree-item is-open">▾ Cookie</div>
            <div class="dt-tree-sub c3-cookie-origin">https://claude.ai</div>
            <div class="dt-tree-sub muted">https://a.claude.ai</div>
          </div>

          <div class="dt-main">
            <div class="dt-table">
              <div class="dt-table-head">
                <span>名称</span>
                <span>值</span>
                <span>网域</span>
              </div>
              <div class="dt-table-row">
                <span>ajs_anonymous_id</span>
                <span>claudeai.v1.a53516f0-2486...</span>
                <span>.claude.ai</span>
              </div>
              <div class="dt-table-row">
                <span>cf_clearance</span>
                <span>L_Y_Ro5__PnTtzx8ym4XDnr4...</span>
                <span>.claude.ai</span>
              </div>
              <div class="dt-table-row">
                <span>lastActiveOrg</span>
                <span>a6501e99-1cb8-4221-8bb6...</span>
                <span>.claude.ai</span>
              </div>
              <div class="dt-table-row dt-row-target c3-row-key">
                <span>sessionKey</span>
                <span>sk-ant-sid02-qMBHGuAwSrO...</span>
                <span>.claude.ai</span>
              </div>
              <div class="dt-table-row">
                <span>sessionKeyLC</span>
                <span>1782799615098</span>
                <span>.claude.ai</span>
              </div>
            </div>

            <div class="dt-value-panel">
              <div class="dt-value-head">
                <span>Cookie Value</span>
                <span class="dt-copy-pill c3-copy-pill">✓ 已复制 sessionKey</span>
              </div>
              <div class="dt-value-box c3-value-box">
                sk-ant-sid02-qMBHGuAwSrO-28m8I9xK4vP1wN7cL0qR5tY2uE6aZ3bM-Tiq1ge6o-kRNbBRgbBHKyUTd7mn5g-3ho_M
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 步骤 4：粘贴 sessionKey 并校验账号 -->
    <div v-else-if="currentStep === 3" :key="`c-step-3-${playEpoch}`" class="demo-scene scene-easysub">
      <div class="mock-es-header">
        <span class="mock-es-brand"><i>⚡</i> {{ brandName }}</span>
        <div class="mock-es-nav">
          <span class="is-on">订阅兑换</span>
          <span>查询 / 调换</span>
          <span>使用教程</span>
        </div>
      </div>
      <div class="mock-es-body">
        <div class="mock-es-card">
          <div class="mock-es-steps">
            <span class="is-done">✓ 卡密已验证</span>
            <span class="is-current">2. 校验账号</span>
            <span>3. 确认兑换</span>
          </div>
          <div class="mock-es-row-between">
            <span class="mock-es-label">sessionKey</span>
            <span class="mock-es-chip">以 sk-ant-sid02- 开头</span>
          </div>
          <div class="mock-es-textarea s4-textarea">
            <span class="mock-paste-badge s4-paste-kbd"><kbd>Ctrl / ⌘</kbd> + <kbd>V</kbd></span>
            <span class="mock-paste-text s4-paste">sk-ant-sid02-qMBHGuAwSrO-28m8I9xK4vP1wN7cL0qR5tY2uE6aZ3bM-Tiq1ge6o-3ho_M</span>
          </div>
          <div class="mock-es-btn s4-btn"><span>校验账号 →</span></div>
          <div class="mock-result-card s4-result">
            <div><span>账号邮箱</span><strong>alex@example.com</strong></div>
            <div><span>校验结果</span><strong class="text-ok">账号有效 · 可兑换 ✓</strong></div>
          </div>
        </div>
      </div>
    </div>

    <!-- 步骤 5：确认兑换并等待完成 -->
    <div v-else-if="currentStep === 4" :key="`c-step-4-${playEpoch}`" class="demo-scene scene-easysub">
      <div class="mock-es-header">
        <span class="mock-es-brand"><i>⚡</i> {{ brandName }}</span>
        <div class="mock-es-nav">
          <span class="is-on">订阅兑换</span>
          <span>查询 / 调换</span>
          <span>使用教程</span>
        </div>
      </div>
      <div class="mock-es-body">
        <div class="mock-es-card">
          <div class="mock-es-steps">
            <span class="is-done">✓ 卡密已验证</span>
            <span class="is-done">✓ 账号已校验</span>
            <span class="is-current">3. 确认兑换</span>
          </div>
          <div class="mock-confirm-rows">
            <div><span>订阅方案</span><strong>Claude Pro</strong></div>
            <div><span>目标账号</span><strong>alex@example.com</strong></div>
          </div>
          <div class="mock-es-btn s5-btn"><span>确认兑换</span></div>
          <div class="mock-order-progress s5-progress-box">
            <div class="mock-progress-meta">
              <span>正在为你开通权益…</span>
              <span class="mock-stage-chips">
                <em class="s5-chip-1">校验 ✓</em>
                <em class="s5-chip-2">下单 ✓</em>
                <em class="s5-chip-3">到账 ✓</em>
              </span>
            </div>
            <div class="mock-progress-track">
              <div class="mock-progress-bar s5-bar"></div>
            </div>
          </div>
          <div class="mock-done-pill s5-done">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" aria-hidden="true">
              <polyline points="20 6 9 17 4 12"></polyline>
            </svg>
            <span>兑换完成！权益已下发至 alex@example.com</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 步骤 6：刷新网页看到订阅生效 -->
    <div v-else :key="`c-step-5-${playEpoch}`" class="demo-scene scene-app">
      <div class="mock-reload-bar s6-load-bar" aria-hidden="true"></div>
      <div class="mock-reload-flash s6-flash" aria-hidden="true"></div>
      <div class="mock-sidebar">
        <div class="mock-sidebar-top">
          <div class="mock-new-chat"><span>＋ 新对话</span></div>
          <div class="mock-history-list">
            <span class="mock-history-item w-80"></span>
            <span class="mock-history-item w-65"></span>
            <span class="mock-history-item w-75"></span>
          </div>
        </div>
        <div class="mock-account-card s6-account-card">
          <span class="mock-avatar">A</span>
          <div class="mock-account-meta">
            <strong>alex@example.com</strong>
            <span class="mock-plan-tag is-plus s6-plus-tag">Pro · 已生效</span>
          </div>
        </div>
      </div>
      <div class="mock-chat-main">
        <div class="mock-chat-topbar">
          <span class="mock-model-pill s6-model-pill">Claude Pro ▾</span>
          <span class="mock-status-dot s6-status-dot">✓ 订阅已更新</span>
        </div>
        <div class="mock-chat-center">
          <div class="mock-active-card s6-active-card">
            <div class="mock-active-icon">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" aria-hidden="true">
                <polyline points="20 6 9 17 4 12"></polyline>
              </svg>
            </div>
            <strong>订阅已生效</strong>
            <div class="mock-active-plan">Claude Pro · alex@example.com</div>
            <p>刷新网页后即可看到最新订阅状态；如仍未更新，退出重新登录即可。</p>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- 全局指针层（2 标签页：Claude / EasySub） -->
  <div :key="`c-cursor-${currentStep}-${playEpoch}`" class="demo-cursor-layer" aria-hidden="true">
    <template v-if="currentStep === 0">
      <span class="demo-ripple s1-ripple-1"></span>
      <span class="demo-ripple s1-ripple-2"></span>
      <span class="demo-ripple c1-ripple-tab"></span>
      <span class="demo-pointer c1-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 1">
      <span class="demo-ripple s2-ripple-1"></span>
      <span class="demo-ripple s2-ripple-2"></span>
      <span class="demo-ripple c2-ripple-tab"></span>
      <span class="demo-pointer c2-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 2">
      <span class="demo-ripple c3-ripple-app"></span>
      <span class="demo-ripple c3-ripple-origin"></span>
      <span class="demo-ripple c3-ripple-key"></span>
      <span class="demo-ripple c3-ripple-val"></span>
      <span class="demo-ripple c3-ripple-tab"></span>
      <span class="demo-pointer c3-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 3">
      <span class="demo-ripple s4-ripple-1"></span>
      <span class="demo-ripple s4-ripple-2"></span>
      <span class="demo-pointer c4-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 4">
      <span class="demo-ripple s5-ripple"></span>
      <span class="demo-ripple s5-ripple-tab"></span>
      <span class="demo-pointer s5-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else>
      <span class="demo-ripple s6-ripple"></span>
      <span class="demo-pointer s6-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
  </div>
</template>

<script>
export default {
  name: 'ClaudeTutorialScenes',
  props: {
    currentStep: { type: Number, default: 0 },
    playEpoch: { type: Number, default: 0 },
    brandName: { type: String, default: '订阅兑换' }
  }
}
</script>

<style scoped>
@import './standardTutorialScenes.css';
</style>
