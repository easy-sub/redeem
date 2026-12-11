<template>
  <div class="demo-viewport">
    <!-- 步骤 1：地址栏输入 chatgpt.com 回车打开 → 登录 -->
    <div v-if="currentStep === 0" :key="`o-step-0-${playEpoch}`" class="demo-scene scene-login">
      <div class="url-loading-cover" aria-hidden="true"><div class="url-load-bar"></div></div>
      <div class="s1-login-stage">
        <div class="mock-login-card s1-login-card">
          <div class="mock-login-logo">ChatGPT</div>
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
            <span class="mock-model-pill">ChatGPT ▾</span>
            <span class="mock-status-dot">✓ 已登录 chatgpt.com</span>
          </div>
          <div class="mock-chat-center">
            <div class="mock-chat-logo">有什么可以帮忙的？</div>
            <div class="mock-chat-input">
              <span>给 ChatGPT 发送消息…</span>
              <span class="mock-send-dot">↑</span>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 步骤 2：输入并校验卡密 → 直接切入第 2 步界面 -->
    <div v-else-if="currentStep === 1" :key="`o-step-1-${playEpoch}`" class="demo-scene scene-easysub">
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
            <span class="mock-es-sub">ChatGPT 订阅兑换</span>
          </div>
          <div class="mock-es-input s2-input">
            <span class="mock-typing-code s2-typing">ESUB-9K4M-2026-PLUS</span>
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
            <span class="mock-es-label">如何获取 Token 数据？</span>
            <span class="mock-verified-pill">✓ 卡密已验证</span>
          </div>
          <div class="mock-guide-callout">
            访问 chatgpt.com/api/auth/session，复制页面中的全部 JSON 数据并粘贴到下方。
          </div>
          <div class="mock-es-textarea is-placeholder">等待粘贴 Session JSON…</div>
          <div class="mock-es-btn is-muted"><span>校验账号 →</span></div>
        </div>
      </div>
    </div>

    <!-- 步骤 3：地址栏输入 chatgpt.com/api/auth/session 回车打开 → 全屏原始 session JSON 页面 -->
    <div v-else-if="currentStep === 2" :key="`o-step-2-${playEpoch}`" class="demo-scene scene-session-full">
      <div class="url-loading-cover" aria-hidden="true"><div class="url-load-bar"></div></div>
      <div class="mock-session-header">
        <div class="mock-session-meta">
          <span class="mock-session-badge">原始 JSON 页面</span>
          <span>chatgpt.com/api/auth/session</span>
        </div>
        <div class="mock-kbd-bar">
          <span class="mock-kbd-pill s3-kbd-a"><kbd>Ctrl / ⌘</kbd> + <kbd>A</kbd> 全选</span>
          <span class="mock-kbd-pill s3-kbd-c"><kbd>Ctrl / ⌘</kbd> + <kbd>C</kbd> 复制</span>
        </div>
      </div>

      <div class="mock-session-canvas">
        <pre class="mock-json-full s3-code">{
  "user": {
    "id": "user-8a9f21c0e4b7",
    "name": "Alex Chen",
    "email": "alex@example.com",
    "image": "https://lh3.googleusercontent.com/a/default-user",
    "idp": "auth0",
    "mfa": false
  },
  "expires": "2027-01-11T08:00:00.000Z",
  "accessToken": "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCIsImtpZCI6Ik0xTXpSVVUyUXpnek1UWTJSVGMzUkVaRlJVVTNSelUzUWtaQlJrTkVSVU0zTkRjeU1URTRSQSJ9.eyJzdWIiOiJhdXRoMHx1c2VyLThhOWYyMWMwZTRiNyIsImV4cCI6MTc5OTY1NDQwMH0...",
  "authProvider": "openai",
  "sessionToken": "eyJhbGciOiJkaXIiLCJlbmMiOiJBMjU2R0NNIn0..9fK2mP8qL4xR1vW7..."
}</pre>
        <div class="mock-copy-banner s3-toast">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" aria-hidden="true">
            <polyline points="20 6 9 17 4 12"></polyline>
          </svg>
          <span>已全选并复制完整 Session JSON，切回 {{ brandName }} 粘贴</span>
        </div>
      </div>
    </div>

    <!-- 步骤 4：粘贴 Session JSON 并校验账号 -->
    <div v-else-if="currentStep === 3" :key="`o-step-3-${playEpoch}`" class="demo-scene scene-easysub">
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
            <span class="mock-es-label">Session JSON</span>
            <span class="mock-es-chip">也支持导入文本 / Word 文件</span>
          </div>
          <div class="mock-es-textarea s4-textarea">
            <span class="mock-paste-badge s4-paste-kbd"><kbd>Ctrl / ⌘</kbd> + <kbd>V</kbd></span>
            <span class="mock-paste-text s4-paste">{"user":{"email":"alex@example.com"},"accessToken":"eyJhbGciOiJSUzI1NiIs..."}</span>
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
    <div v-else-if="currentStep === 4" :key="`o-step-4-${playEpoch}`" class="demo-scene scene-easysub">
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
            <div><span>订阅方案</span><strong>ChatGPT Plus</strong></div>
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
    <div v-else :key="`o-step-5-${playEpoch}`" class="demo-scene scene-app">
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
            <span class="mock-plan-tag is-plus s6-plus-tag">Plus · 已生效</span>
          </div>
        </div>
      </div>
      <div class="mock-chat-main">
        <div class="mock-chat-topbar">
          <span class="mock-model-pill s6-model-pill">ChatGPT Plus ▾</span>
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
            <div class="mock-active-plan">ChatGPT Plus · alex@example.com</div>
            <p>刷新网页后即可看到最新订阅状态；如仍未更新，退出重新登录即可。</p>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- 全局指针层（3 标签页：ChatGPT / session / EasySub） -->
  <div :key="`o-cursor-${currentStep}-${playEpoch}`" class="demo-cursor-layer" aria-hidden="true">
    <template v-if="currentStep === 0">
      <span class="demo-ripple s1-ripple-1"></span>
      <span class="demo-ripple s1-ripple-2"></span>
      <span class="demo-ripple s1-ripple-tab"></span>
      <span class="demo-pointer s1-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 1">
      <span class="demo-ripple s2-ripple-1"></span>
      <span class="demo-ripple s2-ripple-2"></span>
      <span class="demo-ripple s2-ripple-tab"></span>
      <span class="demo-pointer s2-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 2">
      <span class="demo-ripple s3-ripple"></span>
      <span class="demo-ripple s3-ripple-tab"></span>
      <span class="demo-pointer s3-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
    </template>
    <template v-else-if="currentStep === 3">
      <span class="demo-ripple s4-ripple-1"></span>
      <span class="demo-ripple s4-ripple-2"></span>
      <span class="demo-pointer s4-pointer"><svg viewBox="0 0 24 24" fill="none"><path d="M5 3.5L18.5 11.2L12.6 13.1L10.3 19.2L5 3.5Z" fill="#172235" stroke="#fff" stroke-width="1.8" stroke-linejoin="round" /></svg></span>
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
  name: 'OpenAITutorialScenes',
  props: {
    currentStep: { type: Number, default: 0 },
    playEpoch: { type: Number, default: 0 },
    brandName: { type: String, default: '订阅兑换' }
  }
}
</script>

<style scoped>
@import './standardTutorialScenes.css';

/* OpenAI 专属：全屏原始 session JSON 页面与步骤 3 动画 */
.scene-session-full {
  display: flex;
  flex-direction: column;
  background: #131d2d;
  color: #e2e8f0;
}

.mock-session-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  padding: 12px 20px;
  background: #1b293f;
  border-bottom: 1px solid #283a56;
}

.mock-session-meta {
  display: flex;
  align-items: center;
  gap: 10px;
  color: #9fb0c7;
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
  font-size: 13px;
}

.mock-session-badge {
  padding: 3px 9px;
  border-radius: 6px;
  background: rgba(11, 184, 132, 0.2);
  color: #5eead4;
  font-size: 11px;
  font-weight: 650;
}

.mock-kbd-bar { display: flex; align-items: center; gap: 8px; }

.mock-kbd-pill {
  padding: 5px 11px;
  border: 1px solid #334a6b;
  border-radius: 8px;
  background: #22334d;
  color: #cbd5e1;
  font-size: 12px;
  font-weight: 600;
}

.mock-session-canvas {
  position: relative;
  display: flex;
  flex: 1;
  flex-direction: column;
  justify-content: space-between;
  padding: 18px 22px 16px;
}

.mock-json-full {
  margin: 0;
  padding: 14px 16px;
  border-radius: 10px;
  white-space: pre-wrap;
  word-break: break-all;
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
  font-size: 14px;
  line-height: 1.72;
  color: #e2e8f0;
}

.mock-copy-banner {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 10px 16px;
  border-radius: 10px;
  background: #0bb884;
  color: #fff;
  font-size: 13px;
  font-weight: 650;
  box-shadow: 0 10px 24px rgba(11, 184, 132, 0.28);
}

.mock-copy-banner svg { width: 16px; height: 16px; }

.s3-pointer { animation: s3Pointer 5.8s cubic-bezier(0.25, 0.9, 0.3, 1) both; }
.s3-ripple { left: 46%; top: 281px; animation: demoRipple 0.55s ease-out 1.65s both; }
.s3-ripple-tab { left: 372px; top: 24px; animation: demoRipple 0.55s ease-out 5.35s both; }
.s3-kbd-a { animation: demoKbdDarkHighlight 0.7s ease 2.0s both; }
.s3-code { animation: demoSelectAll 0.5s ease 2.1s forwards; }
.s3-kbd-c { animation: demoKbdDarkHighlight 0.7s ease 3.0s both; }
.s3-toast { animation: demoPopUp 0.4s cubic-bezier(0.22, 1, 0.36, 1) 3.2s both; }

@keyframes demoKbdDarkHighlight {
  0% { border-color: #334a6b; background: #22334d; color: #cbd5e1; transform: scale(1); }
  40% { border-color: #0bb884; background: #0bb884; color: #fff; transform: scale(0.95); }
  100% { border-color: #0bb884; background: rgba(11, 184, 132, 0.22); color: #5eead4; transform: scale(1); }
}

@keyframes demoSelectAll {
  from { background: transparent; color: #e2e8f0; }
  to { background: rgba(11, 184, 132, 0.3); color: #ffffff; }
}

@keyframes s3Pointer {
  0%, 21% { left: 320px; top: 63px; opacity: 1; }
  28% { left: 46%; top: 281px; transform: scale(1); }
  31% { left: 46%; top: 281px; transform: scale(0.86); }
  34% { left: 46%; top: 281px; transform: scale(1); }
  79% { left: 46%; top: 281px; }
  91% { left: 372px; top: 24px; transform: scale(1); }
  95% { left: 372px; top: 24px; transform: scale(0.85); }
  100% { left: 372px; top: 24px; transform: scale(1); }
}

@media (max-width: 760px) {
  .mock-session-header { flex-direction: column; align-items: flex-start; }
  .mock-json-full { font-size: 12px; }
}
</style>
