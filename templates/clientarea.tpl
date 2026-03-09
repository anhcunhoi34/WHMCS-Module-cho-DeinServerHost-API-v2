{* DeinServerHost VPS Control Panel - WHMCS Twenty-Two Compatible *}

<style>
:root {
    --dsh-primary: #4f46e5;
    --dsh-primary-hover: #4338ca;
    --dsh-success: #10b981;
    --dsh-danger: #ef4444;
    --dsh-warning: #f59e0b;
    --dsh-info: #3b82f6;
    --dsh-dark: #1e293b;
    --dsh-light: #f8fafc;
    --dsh-border: #e2e8f0;
    --dsh-card-shadow: 0 1px 3px rgba(0,0,0,.08), 0 1px 2px rgba(0,0,0,.06);
    --dsh-card-shadow-hover: 0 10px 15px -3px rgba(0,0,0,.1), 0 4px 6px -2px rgba(0,0,0,.05);
    --dsh-radius: 12px;
    --dsh-radius-sm: 8px;
}

/* ── Base Layout ─────────────────────────────────── */
.dsh-panel {
    font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
    max-width: 1200px;
    margin: 0 auto;
    padding: 0;
}

.dsh-panel * {
    box-sizing: border-box;
}

/* ── Header ──────────────────────────────────────── */
.dsh-header {
    background: linear-gradient(135deg, var(--dsh-primary) 0%, #7c3aed 100%);
    border-radius: var(--dsh-radius);
    padding: 28px 32px;
    margin-bottom: 24px;
    color: #fff;
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 16px;
}

.dsh-header-info h2 {
    margin: 0 0 4px 0;
    font-size: 22px;
    font-weight: 700;
    color: #fff;
}

.dsh-header-info p {
    margin: 0;
    opacity: 0.85;
    font-size: 14px;
}

.dsh-status-badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 10px 20px;
    border-radius: 50px;
    font-weight: 600;
    font-size: 14px;
    backdrop-filter: blur(10px);
}

.dsh-status-badge.success {
    background: rgba(16, 185, 129, 0.2);
    border: 1px solid rgba(16, 185, 129, 0.4);
    color: #a7f3d0;
}

.dsh-status-badge.danger {
    background: rgba(239, 68, 68, 0.2);
    border: 1px solid rgba(239, 68, 68, 0.4);
    color: #fca5a5;
}

.dsh-status-badge.warning {
    background: rgba(245, 158, 11, 0.2);
    border: 1px solid rgba(245, 158, 11, 0.4);
    color: #fde68a;
}

.dsh-status-badge.secondary {
    background: rgba(148, 163, 184, 0.2);
    border: 1px solid rgba(148, 163, 184, 0.4);
    color: #cbd5e1;
}

.dsh-status-dot {
    width: 10px;
    height: 10px;
    border-radius: 50%;
    display: inline-block;
}

.dsh-status-dot.success { background: #10b981; box-shadow: 0 0 8px #10b981; }
.dsh-status-dot.danger { background: #ef4444; box-shadow: 0 0 8px #ef4444; }
.dsh-status-dot.warning { background: #f59e0b; box-shadow: 0 0 8px #f59e0b; }
.dsh-status-dot.secondary { background: #94a3b8; }

/* ── Pulse Animation ─────────────────────────────── */
@keyframes dsh-pulse {
    0%, 100% { opacity: 1; }
    50% { opacity: 0.5; }
}
.dsh-status-dot.success {
    animation: dsh-pulse 2s infinite;
}

/* ── Grid ────────────────────────────────────────── */
.dsh-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 20px;
    margin-bottom: 24px;
}

.dsh-grid-2 {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
    margin-bottom: 24px;
}

@media (max-width: 768px) {
    .dsh-grid-2 {
        grid-template-columns: 1fr;
    }
}

/* ── Cards ───────────────────────────────────────── */
.dsh-card {
    background: #fff;
    border: 1px solid var(--dsh-border);
    border-radius: var(--dsh-radius);
    box-shadow: var(--dsh-card-shadow);
    overflow: hidden;
    transition: box-shadow 0.2s ease, transform 0.2s ease;
}

.dsh-card:hover {
    box-shadow: var(--dsh-card-shadow-hover);
}

.dsh-card-header {
    padding: 18px 24px;
    border-bottom: 1px solid var(--dsh-border);
    display: flex;
    align-items: center;
    gap: 10px;
    font-weight: 600;
    font-size: 15px;
    color: var(--dsh-dark);
    background: var(--dsh-light);
}

.dsh-card-header i {
    color: var(--dsh-primary);
    font-size: 16px;
}

.dsh-card-body {
    padding: 24px;
}

/* ── Power Controls ──────────────────────────────── */
.dsh-power-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 12px;
}

@media (min-width: 576px) {
    .dsh-power-grid {
        grid-template-columns: repeat(4, 1fr);
    }
}

.dsh-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    padding: 12px 20px;
    border: none;
    border-radius: var(--dsh-radius-sm);
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.2s ease;
    text-decoration: none;
    color: #fff;
    position: relative;
    overflow: hidden;
}

.dsh-btn:disabled {
    opacity: 0.6;
    cursor: not-allowed;
}

.dsh-btn-start {
    background: var(--dsh-success);
}
.dsh-btn-start:hover:not(:disabled) {
    background: #059669;
    transform: translateY(-1px);
}

.dsh-btn-stop {
    background: var(--dsh-danger);
}
.dsh-btn-stop:hover:not(:disabled) {
    background: #dc2626;
    transform: translateY(-1px);
}

.dsh-btn-restart {
    background: var(--dsh-warning);
    color: #1e293b;
}
.dsh-btn-restart:hover:not(:disabled) {
    background: #d97706;
    transform: translateY(-1px);
}

.dsh-btn-console {
    background: var(--dsh-info);
}
.dsh-btn-console:hover:not(:disabled) {
    background: #2563eb;
    transform: translateY(-1px);
}

.dsh-btn-rescue {
    background: #8b5cf6;
}
.dsh-btn-rescue:hover:not(:disabled) {
    background: #7c3aed;
    transform: translateY(-1px);
}

.dsh-btn-reinstall {
    background: var(--dsh-primary);
}
.dsh-btn-reinstall:hover:not(:disabled) {
    background: var(--dsh-primary-hover);
    transform: translateY(-1px);
}

.dsh-btn-sm {
    padding: 8px 16px;
    font-size: 12px;
}

.dsh-btn-block {
    width: 100%;
}

/* ── Spinner ─────────────────────────────────────── */
.dsh-spinner {
    display: none;
    width: 16px;
    height: 16px;
    border: 2px solid rgba(255,255,255,0.3);
    border-top-color: #fff;
    border-radius: 50%;
    animation: dsh-spin 0.6s linear infinite;
}

@keyframes dsh-spin {
    to { transform: rotate(360deg); }
}

.dsh-btn.loading .dsh-spinner {
    display: inline-block;
}

.dsh-btn.loading .dsh-btn-text {
    opacity: 0.7;
}

/* ── Info Table ──────────────────────────────────── */
.dsh-info-table {
    width: 100%;
    border-collapse: collapse;
}

.dsh-info-table tr {
    border-bottom: 1px solid #f1f5f9;
}

.dsh-info-table tr:last-child {
    border-bottom: none;
}

.dsh-info-table td {
    padding: 12px 0;
    font-size: 14px;
}

.dsh-info-table td:first-child {
    color: #64748b;
    font-weight: 500;
    width: 40%;
}

.dsh-info-table td:last-child {
    color: var(--dsh-dark);
    font-weight: 600;
    text-align: right;
}

/* ── Select ──────────────────────────────────────── */
.dsh-select {
    width: 100%;
    padding: 10px 14px;
    border: 1px solid var(--dsh-border);
    border-radius: var(--dsh-radius-sm);
    font-size: 14px;
    color: var(--dsh-dark);
    background: #fff;
    outline: none;
    transition: border-color 0.2s;
    appearance: none;
    background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%2364748b' d='M6 8L1 3h10z'/%3E%3C/svg%3E");
    background-repeat: no-repeat;
    background-position: right 12px center;
}

.dsh-select:focus {
    border-color: var(--dsh-primary);
    box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
}

/* ── Toast Notifications ─────────────────────────── */
.dsh-toast-container {
    position: fixed;
    top: 20px;
    right: 20px;
    z-index: 10000;
    display: flex;
    flex-direction: column;
    gap: 8px;
}

.dsh-toast {
    padding: 14px 20px;
    border-radius: var(--dsh-radius-sm);
    color: #fff;
    font-size: 14px;
    font-weight: 500;
    box-shadow: 0 10px 25px rgba(0,0,0,0.15);
    display: flex;
    align-items: center;
    gap: 10px;
    animation: dsh-slideIn 0.3s ease;
    max-width: 380px;
}

.dsh-toast.success { background: var(--dsh-success); }
.dsh-toast.error { background: var(--dsh-danger); }
.dsh-toast.warning { background: var(--dsh-warning); color: #1e293b; }
.dsh-toast.info { background: var(--dsh-info); }

@keyframes dsh-slideIn {
    from { transform: translateX(100%); opacity: 0; }
    to { transform: translateX(0); opacity: 1; }
}

@keyframes dsh-slideOut {
    from { transform: translateX(0); opacity: 1; }
    to { transform: translateX(100%); opacity: 0; }
}

/* ── Provisioning Progress ───────────────────────── */
.dsh-progress-bar {
    width: 100%;
    height: 8px;
    background: #e2e8f0;
    border-radius: 4px;
    overflow: hidden;
    margin-top: 12px;
}

.dsh-progress-fill {
    height: 100%;
    background: linear-gradient(90deg, var(--dsh-primary), #7c3aed);
    border-radius: 4px;
    transition: width 0.5s ease;
    animation: dsh-progress-pulse 1.5s infinite;
}

@keyframes dsh-progress-pulse {
    0%, 100% { opacity: 1; }
    50% { opacity: 0.7; }
}

.dsh-provisioning-status {
    display: none;
    margin-top: 16px;
    padding: 16px;
    background: #f0f9ff;
    border: 1px solid #bae6fd;
    border-radius: var(--dsh-radius-sm);
}

.dsh-provisioning-status.active {
    display: block;
}

/* ── Modal ───────────────────────────────────────── */
.dsh-modal-overlay {
    display: none;
    position: fixed;
    inset: 0;
    background: rgba(15, 23, 42, 0.6);
    backdrop-filter: blur(4px);
    z-index: 9999;
    align-items: center;
    justify-content: center;
}

.dsh-modal-overlay.active {
    display: flex;
}

.dsh-modal {
    background: #fff;
    border-radius: var(--dsh-radius);
    box-shadow: 0 25px 50px rgba(0,0,0,0.25);
    width: 90%;
    max-width: 480px;
    animation: dsh-modalIn 0.3s ease;
}

@keyframes dsh-modalIn {
    from { transform: scale(0.95); opacity: 0; }
    to { transform: scale(1); opacity: 1; }
}

.dsh-modal-header {
    padding: 20px 24px;
    border-bottom: 1px solid var(--dsh-border);
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.dsh-modal-header h3 {
    margin: 0;
    font-size: 18px;
    font-weight: 700;
    color: var(--dsh-dark);
}

.dsh-modal-close {
    background: none;
    border: none;
    font-size: 20px;
    cursor: pointer;
    color: #94a3b8;
    padding: 4px;
    line-height: 1;
}

.dsh-modal-close:hover {
    color: var(--dsh-dark);
}

.dsh-modal-body {
    padding: 24px;
}

.dsh-modal-footer {
    padding: 16px 24px;
    border-top: 1px solid var(--dsh-border);
    display: flex;
    justify-content: flex-end;
    gap: 12px;
}

.dsh-btn-cancel {
    background: #e2e8f0;
    color: var(--dsh-dark);
}

.dsh-btn-cancel:hover {
    background: #cbd5e1;
}

/* ── Console iframe ──────────────────────────────── */
.dsh-console-frame {
    width: 100%;
    height: 500px;
    border: 1px solid var(--dsh-border);
    border-radius: var(--dsh-radius-sm);
    background: #000;
}

/* ── Responsive ──────────────────────────────────── */
@media (max-width: 640px) {
    .dsh-header {
        padding: 20px;
        flex-direction: column;
        align-items: flex-start;
    }
    .dsh-power-grid {
        grid-template-columns: 1fr 1fr;
    }
    .dsh-card-body {
        padding: 16px;
    }
}
</style>

<div class="dsh-panel" id="dshPanel">
    {* ── Toast Container ─────────────────────────── *}
    <div class="dsh-toast-container" id="dshToasts"></div>

    {* ── Header ──────────────────────────────────── *}
    <div class="dsh-header">
        <div class="dsh-header-info">
            <h2><i class="fas fa-server"></i> VPS Control Panel</h2>
            <p>Service ID: #{$serviceId} &mdash; {$serviceInfo.name|default:'VPS Server'}</p>
        </div>
        <div class="dsh-status-badge {$powerStatus.class}" id="dshStatusBadge">
            <span class="dsh-status-dot {$powerStatus.class}"></span>
            <span id="dshStatusText">{$powerStatus.label}</span>
        </div>
    </div>

    {* ── Power Controls ──────────────────────────── *}
    <div class="dsh-card" style="margin-bottom: 24px;">
        <div class="dsh-card-header">
            <i class="fas fa-bolt"></i> Power Controls
        </div>
        <div class="dsh-card-body">
            <div class="dsh-power-grid">
                <button class="dsh-btn dsh-btn-start dsh-btn-block"
                        onclick="dshAction('start')" id="btnStart">
                    <span class="dsh-spinner"></span>
                    <i class="fas fa-play"></i>
                    <span class="dsh-btn-text">Start</span>
                </button>
                <button class="dsh-btn dsh-btn-stop dsh-btn-block"
                        onclick="dshAction('stop')" id="btnStop">
                    <span class="dsh-spinner"></span>
                    <i class="fas fa-stop"></i>
                    <span class="dsh-btn-text">Stop</span>
                </button>
                <button class="dsh-btn dsh-btn-restart dsh-btn-block"
                        onclick="dshAction('restart')" id="btnRestart">
                    <span class="dsh-spinner"></span>
                    <i class="fas fa-redo-alt"></i>
                    <span class="dsh-btn-text">Restart</span>
                </button>
                <button class="dsh-btn dsh-btn-console dsh-btn-block"
                        onclick="dshOpenConsole()" id="btnConsole">
                    <span class="dsh-spinner"></span>
                    <i class="fas fa-terminal"></i>
                    <span class="dsh-btn-text">Console</span>
                </button>
            </div>
        </div>
    </div>

    {* ── Info + Quick Actions Grid ───────────────── *}
    <div class="dsh-grid-2">
        {* Server Information *}
        <div class="dsh-card">
            <div class="dsh-card-header">
                <i class="fas fa-info-circle"></i> Server Information
            </div>
            <div class="dsh-card-body">
                <table class="dsh-info-table">
                    <tr>
                        <td>Hostname</td>
                        <td>{$serviceInfo.domain|default:'N/A'}</td>
                    </tr>
                    <tr>
                        <td>Primary IP</td>
                        <td>
                            <code style="background:#f1f5f9;padding:2px 8px;border-radius:4px;font-size:13px;">
                                {$serviceInfo.dedicatedip|default:'N/A'}
                            </code>
                        </td>
                    </tr>
                    <tr>
                        <td>Additional IPs</td>
                        <td>{$serviceInfo.assignedips|default:'None'}</td>
                    </tr>
                    <tr>
                        <td>Status</td>
                        <td>
                            <span style="color: var(--dsh-{$powerStatus.class});">
                                <i class="fas {$powerStatus.icon}"></i> {$powerStatus.label}
                            </span>
                        </td>
                    </tr>
                    <tr>
                        <td>Billing Cycle</td>
                        <td>{$serviceInfo.billingcycle|default:'N/A'}</td>
                    </tr>
                    <tr>
                        <td>Next Due Date</td>
                        <td>{$serviceInfo.nextduedate|default:'N/A'}</td>
                    </tr>
                    <tr>
                        <td>Payment Method</td>
                        <td>{$serviceInfo.paymentmethod|default:'N/A'}</td>
                    </tr>
                </table>
            </div>
        </div>

        {* Quick Actions *}
        <div class="dsh-card">
            <div class="dsh-card-header">
                <i class="fas fa-tools"></i> Quick Actions
            </div>
            <div class="dsh-card-body">
                <div style="display:flex;flex-direction:column;gap:12px;">
                    <button class="dsh-btn dsh-btn-rescue dsh-btn-block"
                            onclick="dshAction('rescue')" id="btnRescue">
                        <span class="dsh-spinner"></span>
                        <i class="fas fa-life-ring"></i>
                        <span class="dsh-btn-text">Boot Rescue Mode</span>
                    </button>

                    <button class="dsh-btn dsh-btn-reinstall dsh-btn-block"
                            onclick="dshShowReinstall()" id="btnShowReinstall">
                        <i class="fas fa-download"></i>
                        <span class="dsh-btn-text">Reinstall OS</span>
                    </button>

                    <button class="dsh-btn dsh-btn-block"
                            style="background:#0ea5e9;"
                            onclick="dshRefreshStatus()" id="btnRefresh">
                        <span class="dsh-spinner"></span>
                        <i class="fas fa-sync-alt"></i>
                        <span class="dsh-btn-text">Refresh Status</span>
                    </button>
                </div>

                {* Provisioning Status Area *}
                <div class="dsh-provisioning-status" id="dshProvStatus">
                    <div style="display:flex;align-items:center;gap:8px;margin-bottom:8px;">
                        <i class="fas fa-cog fa-spin" style="color:var(--dsh-primary);"></i>
                        <strong>Provisioning in progress...</strong>
                    </div>
                    <p style="margin:0;font-size:13px;color:#64748b;" id="dshProvMsg">
                        Preparing installation...
                    </p>
                    <div class="dsh-progress-bar">
                        <div class="dsh-progress-fill" style="width:30%;" id="dshProvProgress"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    {* ── Console Card (hidden by default) ────────── *}
    <div class="dsh-card" id="dshConsoleCard" style="display:none; margin-bottom:24px;">
        <div class="dsh-card-header">
            <i class="fas fa-terminal"></i> noVNC Console
            <span style="margin-left:auto;">
                <button class="dsh-btn dsh-btn-sm" style="background:#64748b;"
                        onclick="dshCloseConsole()">
                    <i class="fas fa-times"></i> Close
                </button>
                <button class="dsh-btn dsh-btn-sm" style="background:var(--dsh-primary);"
                        onclick="dshPopoutConsole()">
                    <i class="fas fa-external-link-alt"></i> Pop Out
                </button>
            </span>
        </div>
        <div class="dsh-card-body" style="padding:0;">
            <iframe id="dshConsoleFrame" class="dsh-console-frame" src=""></iframe>
        </div>
    </div>
</div>

{* ── Reinstall Modal ─────────────────────────────── *}
<div class="dsh-modal-overlay" id="dshReinstallModal">
    <div class="dsh-modal">
        <div class="dsh-modal-header">
            <h3><i class="fas fa-exclamation-triangle" style="color:var(--dsh-warning);"></i> Reinstall OS</h3>
            <button class="dsh-modal-close" onclick="dshCloseReinstall()">&times;</button>
        </div>
        <div class="dsh-modal-body">
            <p style="color:#64748b;margin-bottom:16px;">
                <strong style="color:var(--dsh-danger);">Warning:</strong>
                This will completely erase all data on the server and install a fresh operating system.
                This action cannot be undone!
            </p>
            <label style="display:block;margin-bottom:8px;font-weight:600;font-size:14px;color:var(--dsh-dark);">
                Select Operating System
            </label>
            <select class="dsh-select" id="dshTemplateSelect">
                <option value="">-- Choose Template --</option>
                {foreach from=$templates item=tpl}
                    <option value="{$tpl.id}">
                        {$tpl.name} ({$tpl.architecture})
                    </option>
                {/foreach}
            </select>
        </div>
        <div class="dsh-modal-footer">
            <button class="dsh-btn dsh-btn-cancel" onclick="dshCloseReinstall()">Cancel</button>
            <button class="dsh-btn" style="background:var(--dsh-danger);"
                    onclick="dshReinstall()" id="btnReinstallConfirm">
                <span class="dsh-spinner"></span>
                <i class="fas fa-download"></i>
                <span class="dsh-btn-text">Confirm Reinstall</span>
            </button>
        </div>
    </div>
</div>

{* ── JavaScript ──────────────────────────────────── *}
<script>
(function() {
    'use strict';

    const SERVICE_ID = {$whmcsServiceId|intval};
    let consoleUrl = '';
    let provCheckInterval = null;

    // ── Toast Notification ──────────────────────
    function showToast(message, type = 'info') {
        const container = document.getElementById('dshToasts');
        const toast = document.createElement('div');
        toast.className = 'dsh-toast ' + type;

        const icons = {
            success: 'fa-check-circle',
            error: 'fa-times-circle',
            warning: 'fa-exclamation-circle',
            info: 'fa-info-circle'
        };

        toast.innerHTML = '<i class="fas ' + (icons[type] || icons.info) + '"></i> ' + message;
        container.appendChild(toast);

        setTimeout(function() {
            toast.style.animation = 'dsh-slideOut 0.3s ease forwards';
            setTimeout(function() { toast.remove(); }, 300);
        }, 4000);
    }

    // ── Set Button Loading ──────────────────────
    function setLoading(btnId, loading) {
        const btn = document.getElementById(btnId);
        if (!btn) return;
        if (loading) {
            btn.classList.add('loading');
            btn.disabled = true;
        } else {
            btn.classList.remove('loading');
            btn.disabled = false;
        }
    }

    // ── AJAX Helper ─────────────────────────────
    function apiCall(action, extraData, callback) {
        const formData = new FormData();
        formData.append('dsh_action', action);

        if (extraData) {
            for (const key in extraData) {
                formData.append(key, extraData[key]);
            }
        }

        fetch(window.location.href, {
            method: 'POST',
            body: formData
        })
        .then(function(res) { return res.json(); })
        .then(function(data) {
            if (callback) callback(data);
        })
        .catch(function(err) {
            showToast('Request failed: ' + err.message, 'error');
            if (callback) callback({ success: false, message: err.message });
        });
    }

    // ── Power Actions ───────────────────────────
    window.dshAction = function(action) {
        const btnMap = {
            start: 'btnStart',
            stop: 'btnStop',
            restart: 'btnRestart',
            rescue: 'btnRescue'
        };
        const btnId = btnMap[action];

        if (action === 'stop') {
            if (!confirm('Are you sure you want to stop the server?')) return;
        }

        setLoading(btnId, true);

        apiCall(action, null, function(data) {
            setLoading(btnId, false);
            if (data.success) {
                showToast('Server ' + action + ' command sent successfully!', 'success');
                setTimeout(dshRefreshStatus, 3000);
            } else {
                showToast(data.message || 'Action failed', 'error');
            }
        });
    };

    // ── Refresh Status ──────────────────────────
    window.dshRefreshStatus = function() {
        setLoading('btnRefresh', true);

        apiCall('status', null, function(data) {
            setLoading('btnRefresh', false);
            if (data.success) {
                const badge = document.getElementById('dshStatusBadge');
                const text = document.getElementById('dshStatusText');
                const dot = badge.querySelector('.dsh-status-dot');

                // Remove old classes
                badge.className = 'dsh-status-badge ' + data.class;
                dot.className = 'dsh-status-dot ' + data.class;
                text.textContent = data.status;

                showToast('Status refreshed: ' + data.status, 'info');
            } else {
                showToast('Could not refresh status', 'error');
            }
        });
    };

    // ── Console ─────────────────────────────────
    window.dshOpenConsole = function() {
        setLoading('btnConsole', true);

        apiCall('console', null, function(data) {
            setLoading('btnConsole', false);
            if (data.success && data.url) {
                consoleUrl = data.url;
                document.getElementById('dshConsoleFrame').src = data.url;
                document.getElementById('dshConsoleCard').style.display = 'block';
                document.getElementById('dshConsoleCard').scrollIntoView({ behavior: 'smooth' });
                showToast('Console connected!', 'success');
            } else {
                showToast(data.message || 'Could not open console', 'error');
            }
        });
    };

    window.dshCloseConsole = function() {
        document.getElementById('dshConsoleFrame').src = '';
        document.getElementById('dshConsoleCard').style.display = 'none';
    };

    window.dshPopoutConsole = function() {
        if (consoleUrl) {
            window.open(consoleUrl, '_blank', 'width=1024,height=768,menubar=no,toolbar=no');
            dshCloseConsole();
        }
    };

    // ── Reinstall Modal ─────────────────────────
    window.dshShowReinstall = function() {
        document.getElementById('dshReinstallModal').classList.add('active');
    };

    window.dshCloseReinstall = function() {
        document.getElementById('dshReinstallModal').classList.remove('active');
    };

    window.dshReinstall = function() {
        const templateId = document.getElementById('dshTemplateSelect').value;
        if (!templateId) {
            showToast('Please select an operating system template', 'warning');
            return;
        }

        if (!confirm('FINAL WARNING: All data will be destroyed. Continue?')) return;

        setLoading('btnReinstallConfirm', true);

        apiCall('reinstall', { template_id: templateId }, function(data) {
            setLoading('btnReinstallConfirm', false);
            if (data.success) {
                showToast('Reinstallation started! This may take several minutes.', 'success');
                dshCloseReinstall();
                startProvisioningCheck();
            } else {
                showToast(data.message || 'Reinstall failed', 'error');
            }
        });
    };

    // ── Provisioning Status Check ───────────────
    function startProvisioningCheck() {
        const el = document.getElementById('dshProvStatus');
        el.classList.add('active');

        provCheckInterval = setInterval(function() {
            apiCall('provisioning_status', null, function(data) {
                if (data.success && data.data) {
                    document.getElementById('dshProvMsg').textContent =
                        data.data.statusmsg || 'Installing...';

                    // Simple progress estimation
                    const msg = (data.data.statusmsg || '').toLowerCase();
                    let progress = 30;
                    if (msg.includes('download')) progress = 50;
                    if (msg.includes('install')) progress = 70;
                    if (msg.includes('configur')) progress = 85;
                    if (msg.includes('finish') || msg.includes('complete')) progress = 100;

                    document.getElementById('dshProvProgress').style.width = progress + '%';

                    if (progress >= 100) {
                        clearInterval(provCheckInterval);
                        el.classList.remove('active');
                        showToast('Installation complete!', 'success');
                        dshRefreshStatus();
                    }
                }
            });
        }, 5000);
    }

    // Close modal on overlay click
    document.getElementById('dshReinstallModal').addEventListener('click', function(e) {
        if (e.target === this) dshCloseReinstall();
    });

    // Auto-refresh status every 30 seconds
    setInterval(function() {
        apiCall('status', null, function(data) {
            if (data.success) {
                const badge = document.getElementById('dshStatusBadge');
                const text = document.getElementById('dshStatusText');
                const dot = badge.querySelector('.dsh-status-dot');
                badge.className = 'dsh-status-badge ' + data.class;
                dot.className = 'dsh-status-dot ' + data.class;
                text.textContent = data.status;
            }
        });
    }, 30000);

})();
</script>