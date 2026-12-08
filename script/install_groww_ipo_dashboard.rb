component = Theme.find_by(name: "Wisbees Groww IPO Dashboard")
if component.nil?
  component = Theme.create!(name: "Wisbees Groww IPO Dashboard", component: true, user_id: Discourse.system_user.id)
end

default_theme = Theme.find(-1)
unless default_theme.child_themes.include?(component)
  default_theme.child_themes << component
  default_theme.save!
end

scss = <<~'CSS'
  /* Hide system/bot robot badge everywhere so official posts show only the clean Wisbees emblem */
  .avatar-flair.--bot,
  .avatar-flair.avatar-flair-bot {
    display: none !important;
  }

  /* Wisbees Primary Market & IPO Terminal - Dark Editorial Aesthetic */
  .wb-ipo-shell {
    --wb-surface: #171a1d;
    --wb-surface-elevated: #1e2328;
    --wb-surface-inset: #121518;
    --wb-border: #2c333a;
    --wb-border-strong: #3d4650;
    --wb-gold: #e6a937;
    --wb-gold-soft: rgba(230, 169, 55, 0.14);
    --wb-emerald: #27c083;
    --wb-emerald-soft: rgba(39, 192, 131, 0.13);
    --wb-coral: #ef6363;
    --wb-coral-soft: rgba(239, 99, 99, 0.13);
    --wb-cyan: #57b5e7;
    --wb-cyan-soft: rgba(87, 181, 231, 0.13);
    --wb-text: #eef1f4;
    --wb-muted: #98a3ae;
    --wb-dim: #6f7b86;

    width: 100%;
    max-width: 1260px;
    margin: 10px auto 34px auto;
    color: var(--wb-text);
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
    font-variant-numeric: tabular-nums;
    box-sizing: border-box;
  }

  .wb-ipo-shell *,
  .wb-ipo-shell *::before,
  .wb-ipo-shell *::after {
    box-sizing: border-box;
  }

  /* Masthead */
  .wb-masthead {
    background: linear-gradient(135deg, #1b2025 0%, #15191c 65%, #1d211d 100%);
    border: 1px solid var(--wb-border);
    border-top: 3px solid var(--wb-gold);
    border-radius: 12px;
    padding: 20px 22px 16px 22px;
    margin-bottom: 18px;
  }

  .wb-masthead-top {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: flex-start;
    gap: 14px;
    margin-bottom: 16px;
  }

  .wb-brand-kicker {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    font-size: 11.5px;
    font-weight: 700;
    letter-spacing: 0.9px;
    text-transform: uppercase;
    color: var(--wb-gold);
    margin-bottom: 6px;
  }

  .wb-title {
    margin: 0;
    font-size: 26px;
    font-weight: 800;
    letter-spacing: -0.3px;
    color: #ffffff;
    line-height: 1.2;
  }

  .wb-subtitle {
    margin: 6px 0 0 0;
    font-size: 13px;
    color: var(--wb-muted);
    line-height: 1.45;
  }

  .wb-controls-row {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    padding-top: 14px;
    border-top: 1px solid rgba(255, 255, 255, 0.06);
  }

  .wb-mode-tabs {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
  }

  .wb-mode-btn {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 8px 14px;
    border-radius: 8px;
    border: 1px solid var(--wb-border);
    background: var(--wb-surface-inset);
    color: var(--wb-muted);
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.16s ease;
  }

  .wb-mode-btn:hover {
    color: #ffffff;
    border-color: var(--wb-border-strong);
  }

  .wb-mode-btn.active {
    background: var(--wb-gold);
    color: #141618;
    border-color: var(--wb-gold);
    font-weight: 700;
  }

  .wb-mode-count {
    font-size: 11px;
    padding: 1px 6px;
    border-radius: 999px;
    background: rgba(0, 0, 0, 0.22);
  }

  .wb-search-filter-wrap {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 10px;
  }

  .wb-search-box {
    position: relative;
    min-width: 245px;
  }

  .wb-search-input {
    width: 100%;
    background: var(--wb-surface-inset) !important;
    border: 1px solid var(--wb-border) !important;
    border-radius: 8px !important;
    color: #ffffff !important;
    padding: 8px 12px 8px 34px !important;
    font-size: 13px !important;
    margin: 0 !important;
  }

  .wb-search-input:focus {
    border-color: var(--wb-gold) !important;
    outline: none !important;
  }

  .wb-search-icon {
    position: absolute;
    left: 11px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--wb-dim);
    pointer-events: none;
    display: flex;
  }

  .wb-seg-pills {
    display: inline-flex;
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    border-radius: 8px;
    padding: 3px;
    gap: 3px;
  }

  .wb-seg-btn {
    border: none;
    background: transparent;
    color: var(--wb-muted);
    font-size: 12.5px;
    font-weight: 600;
    padding: 5px 12px;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.15s ease;
  }

  .wb-seg-btn:hover {
    color: #ffffff;
  }

  .wb-seg-btn.active {
    background: var(--wb-surface-elevated);
    color: var(--wb-gold);
    box-shadow: inset 0 0 0 1px rgba(230, 169, 55, 0.35);
  }

  /* Telemetry KPI Strip */
  .wb-kpi-grid {
    display: grid;
    grid-template-columns: repeat(5, minmax(0, 1fr));
    gap: 12px;
    margin-bottom: 20px;
  }

  @media (max-width: 960px) {
    .wb-kpi-grid {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }

  .wb-kpi-card {
    background: var(--wb-surface);
    border: 1px solid var(--wb-border);
    border-left: 3px solid var(--wb-border-strong);
    border-radius: 10px;
    padding: 13px 15px;
    text-decoration: none;
    display: flex;
    flex-direction: column;
    gap: 4px;
    cursor: pointer;
    transition: border-color 0.15s ease, transform 0.15s ease;
  }

  .wb-kpi-card:hover {
    border-color: var(--wb-border-strong);
    transform: translateY(-1px);
  }

  .wb-kpi-card.is-open { border-left-color: var(--wb-emerald); }
  .wb-kpi-card.is-upcoming { border-left-color: var(--wb-gold); }
  .wb-kpi-card.is-closed { border-left-color: var(--wb-cyan); }
  .wb-kpi-card.is-gain { border-left-color: var(--wb-emerald); }
  .wb-kpi-card.is-loss { border-left-color: var(--wb-coral); }

  .wb-kpi-label {
    font-size: 11.5px;
    font-weight: 600;
    color: var(--wb-muted);
    text-transform: uppercase;
    letter-spacing: 0.4px;
  }

  .wb-kpi-value {
    font-size: 24px;
    font-weight: 800;
    color: #ffffff;
    line-height: 1.15;
  }

  .wb-kpi-value.gain { color: var(--wb-emerald); }
  .wb-kpi-value.loss { color: var(--wb-coral); }
  .wb-kpi-value.gold { color: var(--wb-gold); }

  .wb-kpi-sub {
    font-size: 11px;
    color: var(--wb-dim);
  }

  /* Two-Column Workspace */
  .wb-grid-layout {
    display: grid;
    grid-template-columns: minmax(0, 1fr) 244px;
    gap: 16px;
    align-items: start;
  }

  .wb-main-col {
    min-width: 0;
  }

  .wb-side-col {
    min-width: 0;
    display: flex;
    flex-direction: column;
    gap: 14px;
    position: sticky;
    top: 72px;
  }

  @media (max-width: 980px) {
    .wb-grid-layout {
      grid-template-columns: 1fr;
    }
    .wb-side-col {
      position: static;
    }
  }

  /* Section Cards */
  .wb-panel {
    background: var(--wb-surface);
    border: 1px solid var(--wb-border);
    border-radius: 12px;
    margin-bottom: 20px;
    overflow: hidden;
    scroll-margin-top: 78px;
  }

  .wb-panel-head {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    padding: 15px 18px;
    background: rgba(255, 255, 255, 0.015);
    border-bottom: 1px solid var(--wb-border);
  }

  .wb-panel-title-wrap {
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .wb-panel-title {
    margin: 0;
    font-size: 16.5px;
    font-weight: 700;
    color: #ffffff;
  }

  .wb-count-chip {
    font-size: 11.5px;
    font-weight: 700;
    padding: 2px 8px;
    border-radius: 999px;
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    color: var(--wb-gold);
  }

  .wb-panel-sub {
    font-size: 12px;
    color: var(--wb-dim);
  }

  .wb-link-btn {
    border: 1px solid var(--wb-border);
    background: var(--wb-surface-inset);
    color: var(--wb-gold);
    font-size: 12px;
    font-weight: 600;
    padding: 6px 12px;
    border-radius: 6px;
    cursor: pointer;
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    gap: 5px;
    white-space: nowrap;
  }

  .wb-link-btn:hover {
    border-color: var(--wb-gold);
    color: #ffffff;
    text-decoration: none;
  }

  /* Tables */
  .wb-table-scroll {
    overflow-x: auto;
  }

  .wb-table {
    width: 100%;
    border-collapse: collapse;
    font-size: 13px;
  }

  .wb-table th {
    background: var(--wb-surface-inset);
    color: var(--wb-muted);
    font-size: 10.5px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.4px;
    padding: 9px 7px;
    text-align: left;
    border-bottom: 1px solid var(--wb-border);
    white-space: nowrap;
  }

  .wb-table td {
    padding: 10px 7px;
    border-bottom: 1px solid rgba(255, 255, 255, 0.045);
    color: var(--wb-text);
    vertical-align: middle;
    font-size: 12.5px;
  }

  .wb-table th:first-child,
  .wb-table td:first-child {
    padding-left: 14px;
  }

  .wb-table th:last-child,
  .wb-table td:last-child {
    padding-right: 14px;
  }

  .wb-table tr:last-child td {
    border-bottom: none;
  }

  .wb-table tr:hover td {
    background: rgba(255, 255, 255, 0.025);
  }

  .wb-company-cell {
    display: flex;
    align-items: center;
    gap: 11px;
  }

  .wb-logo-box {
    width: 34px;
    height: 34px;
    border-radius: 8px;
    background: #ffffff;
    border: 1px solid var(--wb-border);
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    flex-shrink: 0;
  }

  .wb-logo-box img {
    width: 100%;
    height: 100%;
    object-fit: contain;
    padding: 3px;
    display: block;
  }

  .wb-monogram {
    width: 34px;
    height: 34px;
    border-radius: 8px;
    background: linear-gradient(135deg, #282e35 0%, #1c2024 100%);
    border: 1px solid var(--wb-border-strong);
    color: var(--wb-gold);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 13px;
    font-weight: 800;
    flex-shrink: 0;
  }

  .wb-company-btn {
    background: none;
    border: none;
    padding: 0;
    color: #ffffff;
    font-size: 13.5px;
    font-weight: 700;
    text-align: left;
    cursor: pointer;
    line-height: 1.3;
  }

  .wb-company-btn:hover {
    color: var(--wb-gold);
    text-decoration: underline;
  }

  .wb-mini-meta {
    display: flex;
    flex-wrap: wrap;
    gap: 5px;
    margin-top: 3px;
  }

  .wb-tag-pill {
    font-size: 10.5px;
    font-weight: 600;
    padding: 1px 6px;
    border-radius: 4px;
    background: rgba(255, 255, 255, 0.05);
    color: var(--wb-muted);
    white-space: nowrap;
  }

  .wb-tag-pill.fin {
    background: var(--wb-emerald-soft);
    color: var(--wb-emerald);
  }

  .wb-tag-pill.sebi {
    background: var(--wb-cyan-soft);
    color: var(--wb-cyan);
  }

  .wb-seg-tag {
    display: inline-block;
    padding: 3px 8px;
    border-radius: 5px;
    font-size: 11px;
    font-weight: 700;
    white-space: nowrap;
  }

  .wb-seg-tag.mainboard {
    background: var(--wb-emerald-soft);
    color: var(--wb-emerald);
  }

  .wb-seg-tag.sme {
    background: var(--wb-gold-soft);
    color: var(--wb-gold);
  }

  .wb-btn-row {
    display: flex;
    align-items: center;
    gap: 6px;
    white-space: nowrap;
  }

  .wb-btn-primary {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    padding: 6px 11px;
    border-radius: 6px;
    background: var(--wb-emerald);
    color: #0e1411;
    font-size: 12px;
    font-weight: 700;
    border: none;
    cursor: pointer;
    text-decoration: none;
    white-space: nowrap;
  }

  .wb-btn-primary:hover {
    opacity: 0.9;
    color: #0e1411;
    text-decoration: none;
  }

  .wb-btn-dossier {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    padding: 6px 10px;
    border-radius: 6px;
    background: var(--wb-gold-soft);
    border: 1px solid rgba(230, 169, 55, 0.35);
    color: var(--wb-gold);
    font-size: 12px;
    font-weight: 700;
    cursor: pointer;
    text-decoration: none;
    white-space: nowrap;
  }

  .wb-btn-dossier:hover {
    background: var(--wb-gold);
    color: #141618;
    text-decoration: none;
  }

  .wb-btn-sebi {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    padding: 5px 10px;
    border-radius: 6px;
    background: var(--wb-cyan-soft);
    border: 1px solid rgba(87, 181, 231, 0.3);
    color: var(--wb-cyan);
    font-size: 12px;
    font-weight: 600;
    text-decoration: none;
    white-space: nowrap;
  }

  .wb-btn-sebi:hover {
    background: rgba(87, 181, 231, 0.24);
    color: #ffffff;
    text-decoration: none;
  }

  .wb-btn-muted {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    padding: 5px 10px;
    border-radius: 6px;
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    color: var(--wb-text);
    font-size: 12px;
    font-weight: 600;
    text-decoration: none;
    white-space: nowrap;
  }

  .wb-btn-muted:hover {
    border-color: var(--wb-gold);
    color: var(--wb-gold);
    text-decoration: none;
  }

  .wb-ret-badge {
    display: inline-block;
    padding: 3px 8px;
    border-radius: 5px;
    font-size: 12px;
    font-weight: 700;
    white-space: nowrap;
  }

  .wb-ret-badge.gain {
    background: var(--wb-emerald-soft);
    color: var(--wb-emerald);
  }

  .wb-ret-badge.loss {
    background: var(--wb-coral-soft);
    color: var(--wb-coral);
  }

  .wb-nowrap {
    white-space: nowrap;
  }

  .wb-empty {
    padding: 26px 18px;
    text-align: center;
    color: var(--wb-muted);
    font-size: 13.5px;
  }

  /* Right Sidebar Boxes */
  .wb-side-card {
    background: var(--wb-surface);
    border: 1px solid var(--wb-border);
    border-radius: 12px;
    overflow: hidden;
  }

  .wb-side-head {
    padding: 13px 16px;
    border-bottom: 1px solid var(--wb-border);
    font-size: 13.5px;
    font-weight: 700;
    color: #ffffff;
    display: flex;
    justify-content: space-between;
    align-items: center;
  }

  .wb-nav-list {
    list-style: none;
    margin: 0;
    padding: 0;
  }

  .wb-nav-list li {
    border-bottom: 1px solid rgba(255, 255, 255, 0.045);
  }

  .wb-nav-list li:last-child {
    border-bottom: none;
  }

  .wb-nav-link {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 11px 16px;
    font-size: 13px;
    font-weight: 500;
    color: var(--wb-muted);
    text-decoration: none;
    cursor: pointer;
    transition: all 0.14s ease;
  }

  .wb-nav-link:hover {
    background: rgba(255, 255, 255, 0.03);
    color: var(--wb-gold);
    padding-left: 20px;
    text-decoration: none;
  }

  .wb-spotlight-item {
    padding: 11px 15px;
    border-bottom: 1px solid rgba(255, 255, 255, 0.045);
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
    cursor: pointer;
    transition: background 0.14s ease;
  }

  .wb-spotlight-item:hover {
    background: rgba(230, 169, 55, 0.07);
  }

  .wb-spotlight-item:last-child {
    border-bottom: none;
  }

  /* Educational About IPOs Guide */
  .wb-guide-body {
    padding: 16px 18px;
    display: flex;
    flex-direction: column;
    gap: 10px;
  }

  .wb-acc-item {
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    border-radius: 10px;
    overflow: hidden;
  }

  .wb-acc-trigger {
    width: 100%;
    background: none;
    border: none;
    padding: 14px 16px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    color: #ffffff;
    font-size: 14.5px;
    font-weight: 700;
    text-align: left;
    cursor: pointer;
  }

  .wb-acc-trigger:hover {
    background: rgba(255, 255, 255, 0.02);
  }

  .wb-acc-title-wrap {
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .wb-acc-num {
    width: 24px;
    height: 24px;
    border-radius: 6px;
    background: var(--wb-gold-soft);
    color: var(--wb-gold);
    font-size: 12px;
    font-weight: 800;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
  }

  .wb-acc-panel {
    padding: 0 16px 16px 50px;
    color: #cfd6de;
    font-size: 13.5px;
    line-height: 1.62;
    display: none;
  }

  .wb-acc-item.open .wb-acc-panel {
    display: block;
  }

  .wb-acc-item.open .wb-acc-chevron {
    transform: rotate(180deg);
  }

  .wb-acc-chevron {
    color: var(--wb-muted);
    transition: transform 0.18s ease;
    flex-shrink: 0;
  }

  .wb-guide-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 10px;
    margin-top: 10px;
  }

  @media (max-width: 720px) {
    .wb-guide-grid {
      grid-template-columns: 1fr;
    }
  }

  .wb-guide-card {
    background: var(--wb-surface);
    border: 1px solid var(--wb-border);
    border-radius: 8px;
    padding: 11px 13px;
  }

  .wb-guide-card strong {
    display: block;
    color: var(--wb-gold);
    font-size: 13px;
    margin-bottom: 4px;
  }

  .wb-guide-steps {
    margin: 8px 0 0 0;
    padding-left: 18px;
  }

  .wb-guide-steps li {
    margin-bottom: 6px;
  }

  .wb-stage-strip {
    display: grid;
    grid-template-columns: repeat(5, minmax(0, 1fr));
    gap: 8px;
    margin-top: 10px;
  }

  @media (max-width: 820px) {
    .wb-stage-strip {
      grid-template-columns: 1fr;
    }
  }

  .wb-stage-box {
    background: var(--wb-surface);
    border: 1px solid var(--wb-border);
    border-top: 2px solid var(--wb-emerald);
    border-radius: 8px;
    padding: 10px;
  }

  .wb-stage-box span {
    display: block;
    font-size: 10.5px;
    font-weight: 700;
    color: var(--wb-emerald);
    text-transform: uppercase;
    margin-bottom: 3px;
  }

  .wb-stage-box strong {
    display: block;
    color: #ffffff;
    font-size: 12.5px;
    margin-bottom: 4px;
  }

  .wb-stage-box p {
    margin: 0;
    font-size: 11.5px;
    color: var(--wb-muted);
    line-height: 1.4;
  }

  /* ========================================================= */
  /* Dossier Analytical View (#dossier=<slug>)                 */
  /* ========================================================= */
  .wb-back-bar {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 14px;
  }

  .wb-back-btn {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    background: var(--wb-surface);
    border: 1px solid var(--wb-border);
    color: var(--wb-text);
    padding: 8px 14px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
  }

  .wb-back-btn:hover {
    border-color: var(--wb-gold);
    color: var(--wb-gold);
  }

  .wb-dossier-hero {
    background: linear-gradient(140deg, #1d2227 0%, #16191c 100%);
    border: 1px solid var(--wb-border);
    border-left: 4px solid var(--wb-gold);
    border-radius: 12px;
    padding: 20px 22px;
    margin-bottom: 18px;
  }

  .wb-hero-top {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: flex-start;
    gap: 16px;
  }

  .wb-hero-id {
    display: flex;
    align-items: center;
    gap: 15px;
  }

  .wb-hero-logo {
    width: 54px;
    height: 54px;
    border-radius: 12px;
    background: #ffffff;
    border: 1px solid var(--wb-border);
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    flex-shrink: 0;
  }

  .wb-hero-logo img {
    width: 100%;
    height: 100%;
    object-fit: contain;
    padding: 5px;
  }

  .wb-hero-monogram {
    width: 54px;
    height: 54px;
    border-radius: 12px;
    background: linear-gradient(135deg, #2d343d 0%, #1c2025 100%);
    border: 1px solid var(--wb-gold);
    color: var(--wb-gold);
    font-size: 22px;
    font-weight: 800;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
  }

  .wb-hero-title {
    margin: 0 0 6px 0;
    font-size: 24px;
    font-weight: 800;
    color: #ffffff;
  }

  .wb-hero-badges {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 8px;
  }

  .wb-status-pill {
    font-size: 11.5px;
    font-weight: 800;
    padding: 3px 9px;
    border-radius: 5px;
    letter-spacing: 0.4px;
    text-transform: uppercase;
  }

  .wb-status-pill.open { background: var(--wb-emerald-soft); color: var(--wb-emerald); }
  .wb-status-pill.upcoming { background: var(--wb-gold-soft); color: var(--wb-gold); }
  .wb-status-pill.closed,
  .wb-status-pill.listed { background: var(--wb-cyan-soft); color: var(--wb-cyan); }

  .wb-hero-actions {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
  }

  /* Specs 8-tile matrix */
  .wb-specs-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 12px;
    padding: 16px 18px;
  }

  @media (max-width: 780px) {
    .wb-specs-grid {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }

  .wb-spec-cell {
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    border-radius: 8px;
    padding: 11px 13px;
  }

  .wb-spec-label {
    font-size: 11px;
    font-weight: 600;
    color: var(--wb-muted);
    text-transform: uppercase;
    letter-spacing: 0.3px;
    margin-bottom: 5px;
  }

  .wb-spec-val {
    font-size: 14.5px;
    font-weight: 700;
    color: #ffffff;
  }

  /* Subscription Rate Bars */
  .wb-sub-body {
    padding: 16px 18px;
    display: flex;
    flex-direction: column;
    gap: 12px;
  }

  .wb-sub-row {
    display: grid;
    grid-template-columns: 200px minmax(0, 1fr) 82px;
    align-items: center;
    gap: 12px;
  }

  @media (max-width: 640px) {
    .wb-sub-row {
      grid-template-columns: 1fr 70px;
    }
    .wb-sub-bar-track {
      grid-column: 1 / -1;
    }
  }

  .wb-sub-name {
    font-size: 13px;
    font-weight: 600;
    color: var(--wb-text);
  }

  .wb-sub-bar-track {
    height: 10px;
    border-radius: 999px;
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    overflow: hidden;
  }

  .wb-sub-bar-fill {
    height: 100%;
    border-radius: 999px;
    background: linear-gradient(90deg, var(--wb-gold) 0%, var(--wb-emerald) 100%);
  }

  .wb-sub-val {
    text-align: right;
    font-size: 13.5px;
    font-weight: 800;
    color: var(--wb-emerald);
  }

  /* Milestone Timeline Stepper */
  .wb-timeline {
    padding: 18px;
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 12px;
  }

  @media (max-width: 720px) {
    .wb-timeline {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }

  .wb-step-node {
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    border-top: 3px solid var(--wb-gold);
    border-radius: 8px;
    padding: 12px 13px;
  }

  .wb-step-kicker {
    font-size: 11px;
    font-weight: 700;
    color: var(--wb-muted);
    text-transform: uppercase;
    margin-bottom: 4px;
  }

  .wb-step-date {
    font-size: 14px;
    font-weight: 800;
    color: #ffffff;
  }

  /* Financials Bidirectional Chart */
  .wb-fin-tabs {
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
  }

  .wb-fin-tab {
    padding: 6px 14px;
    border-radius: 7px;
    border: 1px solid var(--wb-border);
    background: var(--wb-surface-inset);
    color: var(--wb-muted);
    font-size: 12.5px;
    font-weight: 700;
    cursor: pointer;
  }

  .wb-fin-tab.active {
    background: var(--wb-emerald);
    color: #0e1411;
    border-color: var(--wb-emerald);
  }

  .wb-fin-canvas {
    padding: 18px;
  }

  .wb-chart-box {
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    border-radius: 10px;
    padding: 18px 20px 16px 20px;
  }

  .wb-chart-meta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 8px;
    margin-bottom: 14px;
    font-size: 12px;
    color: var(--wb-muted);
  }

  .wb-bars-stage {
    position: relative;
    height: 220px;
    display: flex;
    align-items: stretch;
    justify-content: space-around;
    gap: 24px;
    padding: 12px 16px 8px 16px;
  }

  .wb-bar-col {
    flex: 1;
    max-width: 140px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: space-between;
    position: relative;
  }

  .wb-bar-area {
    flex: 1;
    width: 100%;
    position: relative;
    display: flex;
    flex-direction: column;
    justify-content: flex-end;
    align-items: center;
  }

  .wb-bar-pos {
    width: 44px;
    background: linear-gradient(180deg, #2ee098 0%, #1c9b68 100%);
    border-radius: 6px 6px 2px 2px;
    position: relative;
    transition: height 0.25s ease;
    min-height: 6px;
  }

  .wb-bar-neg {
    width: 44px;
    background: linear-gradient(180deg, #ef6363 0%, #b83737 100%);
    border-radius: 2px 2px 6px 6px;
    position: relative;
    transition: height 0.25s ease;
    min-height: 6px;
  }

  .wb-bar-val {
    font-size: 12.5px;
    font-weight: 800;
    color: #ffffff;
    margin-bottom: 6px;
    white-space: nowrap;
  }

  .wb-bar-val.neg {
    color: #ff9c9c;
    margin-top: 6px;
    margin-bottom: 0;
  }

  .wb-bar-year {
    margin-top: 8px;
    font-size: 12px;
    font-weight: 700;
    color: var(--wb-muted);
  }

  /* Strengths & Risks */
  .wb-sr-list {
    margin: 0;
    padding: 16px 18px;
    list-style: none;
    display: flex;
    flex-direction: column;
    gap: 10px;
  }

  .wb-sr-item {
    display: flex;
    align-items: flex-start;
    gap: 11px;
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    border-radius: 8px;
    padding: 12px 14px;
    font-size: 13.5px;
    line-height: 1.55;
    color: #d6dde4;
  }

  .wb-sr-icon {
    width: 22px;
    height: 22px;
    border-radius: 6px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    margin-top: 2px;
  }

  .wb-sr-icon.pro { background: var(--wb-emerald-soft); color: var(--wb-emerald); }
  .wb-sr-icon.risk { background: var(--wb-coral-soft); color: var(--wb-coral); }

  /* Contacts Grid */
  .wb-contact-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 14px;
    padding: 16px 18px;
  }

  @media (max-width: 720px) {
    .wb-contact-grid {
      grid-template-columns: 1fr;
    }
  }

  .wb-contact-card {
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    border-radius: 9px;
    padding: 14px 16px;
  }

  .wb-contact-card h4 {
    margin: 0 0 10px 0;
    font-size: 13.5px;
    font-weight: 700;
    color: var(--wb-gold);
  }

  .wb-contact-row {
    font-size: 12.5px;
    margin-bottom: 6px;
    color: #cfd6de;
    line-height: 1.45;
  }

  .wb-contact-row strong {
    color: var(--wb-muted);
    font-weight: 600;
  }

  .wb-tag-pill.bb {
    background: var(--wb-gold-soft);
    color: var(--wb-gold);
  }

  /* RHP KPI Strip & Offer Structure Cards */
  .wb-kpi-rhp-strip {
    display: grid;
    grid-template-columns: repeat(6, minmax(0, 1fr));
    gap: 10px;
    margin-bottom: 14px;
  }

  @media (max-width: 900px) {
    .wb-kpi-rhp-strip {
      grid-template-columns: repeat(3, minmax(0, 1fr));
    }
  }

  @media (max-width: 540px) {
    .wb-kpi-rhp-strip {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }

  .wb-kpi-mini-card {
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    border-top: 2px solid var(--wb-gold);
    border-radius: 8px;
    padding: 10px 12px;
  }

  .wb-kpi-mini-lbl {
    font-size: 10.5px;
    font-weight: 700;
    color: var(--wb-muted);
    text-transform: uppercase;
    letter-spacing: 0.3px;
    margin-bottom: 4px;
  }

  .wb-kpi-mini-val {
    font-size: 15px;
    font-weight: 800;
    color: #ffffff;
  }

  .wb-offer-struct-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 12px;
    padding: 16px 18px;
  }

  @media (max-width: 720px) {
    .wb-offer-struct-grid {
      grid-template-columns: 1fr;
    }
  }

  .wb-offer-struct-card {
    background: var(--wb-surface-inset);
    border: 1px solid var(--wb-border);
    border-left: 3px solid var(--wb-cyan);
    border-radius: 9px;
    padding: 13px 15px;
  }

  .wb-offer-struct-card.is-qib { border-left-color: var(--wb-cyan); }
  .wb-offer-struct-card.is-nii { border-left-color: var(--wb-gold); }
  .wb-offer-struct-card.is-ret { border-left-color: var(--wb-emerald); }

  .wb-offer-struct-title {
    font-size: 12px;
    font-weight: 700;
    color: var(--wb-muted);
    text-transform: uppercase;
    letter-spacing: 0.3px;
    margin-bottom: 6px;
  }

  .wb-offer-struct-val {
    font-size: 14px;
    font-weight: 700;
    color: #ffffff;
    line-height: 1.45;
  }

  /* Cooked Topic Apply Button Styling (survives Discourse HTML sanitizer) */
  .cooked .wb-post-apply-wrap {
    text-align: center;
    margin: 22px 0;
  }

  .cooked a.wb-post-apply-cta {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: #27c083 !important;
    color: #0e1411 !important;
    padding: 12px 26px;
    font-weight: 800;
    font-size: 14.5px;
    border-radius: 8px;
    text-decoration: none !important;
    box-shadow: 0 3px 10px rgba(39, 192, 131, 0.28);
  }

  .cooked a.wb-post-apply-cta:hover {
    opacity: 0.92;
    color: #0e1411 !important;
  }

  /* Left Sidebar IPO Filters Section Icons */
  .sidebar-section[data-section-name="ipo-filters"] .sidebar-section-link[data-link-name="All IPOs"] .sidebar-section-link-prefix.icon svg {
    color: #eef1f4;
  }
  .sidebar-section[data-section-name="ipo-filters"] .sidebar-section-link[data-link-name="Open IPOs"] .sidebar-section-link-prefix.icon svg {
    color: #27c083;
  }
  .sidebar-section[data-section-name="ipo-filters"] .sidebar-section-link[data-link-name="Upcoming IPOs"] .sidebar-section-link-prefix.icon svg {
    color: #e6a937;
  }
  .sidebar-section[data-section-name="ipo-filters"] .sidebar-section-link[data-link-name="Closed IPOs"] .sidebar-section-link-prefix.icon svg {
    color: #57b5e7;
  }
  .sidebar-section[data-section-name="ipo-filters"] .sidebar-section-link.active,
  .sidebar-section[data-section-name="nfo-filters"] .sidebar-section-link.active {
    font-weight: 700;
  }
  .sidebar-section[data-section-name="nfo-filters"] .sidebar-section-link[data-link-name="All NFOs"] .sidebar-section-link-prefix.icon svg {
    color: #eef1f4;
  }
  .sidebar-section[data-section-name="nfo-filters"] .sidebar-section-link[data-link-name="Open NFOs"] .sidebar-section-link-prefix.icon svg {
    color: #27c083;
  }
  .sidebar-section[data-section-name="nfo-filters"] .sidebar-section-link[data-link-name="Closed NFOs"] .sidebar-section-link-prefix.icon svg {
    color: #57b5e7;
  }

  /* IPO Dashboard Status Filter Bar & Tag-Route Filter Strip */
  .wb-kpi-card.is-active {
    background: var(--wb-surface-elevated);
    border-color: var(--wb-gold);
    box-shadow: 0 0 0 1px rgba(230, 169, 55, 0.28);
  }

  .wb-status-bar {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
    background: var(--wb-surface);
    border: 1px solid var(--wb-border);
    border-radius: 10px;
    padding: 10px 14px;
    margin-bottom: 16px;
  }

  .wb-status-tabs {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 7px;
  }

  .wb-status-btn {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 7px 13px;
    border-radius: 8px;
    border: 1px solid var(--wb-border);
    background: var(--wb-surface-inset);
    color: var(--wb-muted);
    font-size: 12.5px;
    font-weight: 600;
    cursor: pointer;
    text-decoration: none !important;
    transition: all 0.15s ease;
  }

  .wb-status-btn:hover {
    color: #ffffff;
    border-color: var(--wb-border-strong);
  }

  .wb-status-btn.active {
    background: var(--wb-surface-elevated);
    color: var(--wb-gold);
    border-color: var(--wb-gold);
    box-shadow: inset 0 0 0 1px rgba(230, 169, 55, 0.25);
    font-weight: 700;
  }

  .wb-status-dot {
    width: 7px;
    height: 7px;
    border-radius: 50%;
    flex-shrink: 0;
  }
  .wb-status-dot.all { background: #e0e0e0; }
  .wb-status-dot.open { background: var(--wb-emerald); }
  .wb-status-dot.upcoming { background: var(--wb-gold); }
  .wb-status-dot.closed { background: var(--wb-cyan); }

  .wb-status-count {
    font-size: 11px;
    padding: 1px 6px;
    border-radius: 999px;
    background: rgba(255, 255, 255, 0.08);
    color: var(--wb-text);
  }

  .wb-tag-strip-wrap {
    background: linear-gradient(135deg, #1b2025 0%, #15191c 100%);
    border: 1px solid var(--wb-border);
    border-left: 3px solid var(--wb-gold);
    border-radius: 10px;
    padding: 11px 15px;
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
  }

  .wb-tag-strip-left {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 8px;
  }

  .wb-tag-strip-title {
    font-size: 11.5px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.7px;
    color: var(--wb-gold);
    margin-right: 4px;
  }
CSS

script_content = <<~'JS'
  <script>
  (function() {
    if (window.__wisbeesIpoTerminalV2) return;
    window.__wisbeesIpoTerminalV2 = true;

    const state = {
      data: null,
      fetching: false,
      mode: 'overview',      // 'overview' | 'nfo' | 'sebi' | 'about' | 'dossier' | 'nfo_dossier'
      statusFilter: 'all',   // 'all' | 'open' | 'upcoming' | 'closed'
      nfoFilter: 'all',      // 'all' | 'open' | 'closed' | 'open_ended' | 'close_ended'
      dossierSlug: '',
      nfoDetailId: '',
      segment: 'all',        // 'all' | 'mainboard' | 'sme'
      onlyBookBuilding: false,
      sebiFilter: 'all',     // 'all' | 'DRHP / UDRHP' | 'RHP' | 'Prospectus'
      search: '',
      showAllUpcoming: false,
      closedLimit: 25,
      showAllClosed: false,
      activeFinMetric: 0,
      activeStrengthTab: 'strengths',
      aboutOpenIdx: { 0: true, 1: true },
      faqOpenIdx: {}
    };

    const ICONS = {
      search: '<svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>',
      doc: '<svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline></svg>',
      ext: '<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"></path><polyline points="15 3 21 3 21 9"></polyline><line x1="10" y1="14" x2="21" y2="3"></line></svg>',
      back: '<svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><line x1="19" y1="12" x2="5" y2="12"></line><polyline points="12 19 5 12 12 5"></polyline></svg>',
      chevron: '<svg class="wb-acc-chevron" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"></polyline></svg>',
      pro: '<svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>',
      risk: '<svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path><line x1="12" y1="9" x2="12" y2="13"></line><line x1="12" y1="17" x2="12.01" y2="17"></line></svg>'
    };

    function esc(str) {
      return String(str == null ? '' : str)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;');
    }

    function fmtCrore(val) {
      if (val === null || val === undefined || isNaN(Number(val))) return '—';
      const n = Number(val);
      const absStr = Math.abs(n).toLocaleString('en-IN', { maximumFractionDigits: 2 });
      return (n < 0 ? '-₹' : '₹') + absStr + ' Cr';
    }

    function logoOrMonogram(name, logoUrl, large) {
      const ch = esc((name || 'W').trim().charAt(0).toUpperCase());
      const monoCls = large ? 'wb-hero-monogram' : 'wb-monogram';
      if (logoUrl) {
        const boxCls = large ? 'wb-hero-logo' : 'wb-logo-box';
        return `<div class="${boxCls}" style="display:none;"><img class="wb-logo-img" referrerpolicy="no-referrer" src="${esc(logoUrl)}" alt="${esc(name)}"></div><div class="${monoCls}">${ch}</div>`;
      }
      return `<div class="${monoCls}">${ch}</div>`;
    }

    function findIpoBySlug(slug) {
      if (!state.data || !slug) return null;
      const pools = [
        ...(state.data.open_ipos || []),
        ...(state.data.upcoming_ipos || []),
        ...(state.data.closed_ipos || [])
      ];
      return pools.find(x => x.slug === slug) ||
             pools.find(x => (x.name || '').toLowerCase().replace(/[^a-z0-9]+/g, '-') === slug) ||
             null;
    }

    function findNfoByKey(key) {
      if (!state.data || !key) return null;
      const nfos = state.data.nfos || [];
      return nfos.find(x => String(x.scheme_id) === String(key) || x.slug === key) || null;
    }

    function syncFromHash() {
      const h = window.location.hash || '';
      if (h.startsWith('#wb-nfo--')) {
        state.mode = 'nfo_dossier';
        state.nfoDetailId = decodeURIComponent(h.slice('#wb-nfo--'.length));
        state.dossierSlug = '';
      } else if (h.startsWith('#wb-dossier--')) {
        state.mode = 'dossier';
        state.dossierSlug = decodeURIComponent(h.slice('#wb-dossier--'.length));
        state.activeFinMetric = 0;
        state.activeStrengthTab = 'strengths';
        state.faqOpenIdx = {};
      } else if (h.startsWith('#dossier=')) {
        state.mode = 'dossier';
        state.dossierSlug = decodeURIComponent(h.slice('#dossier='.length));
        state.activeFinMetric = 0;
        state.activeStrengthTab = 'strengths';
        state.faqOpenIdx = {};
      } else if (h === '#wb-view--nfo' || h === '#view=nfo') {
        state.mode = 'nfo';
        state.dossierSlug = '';
        state.nfoDetailId = '';
      } else if (h === '#wb-view--sebi' || h === '#view=sebi') {
        state.mode = 'sebi';
        state.dossierSlug = '';
      } else if (h === '#wb-view--about' || h === '#view=about') {
        state.mode = 'about';
        state.dossierSlug = '';
      } else if (h.startsWith('#wb-status--')) {
        const st = h.slice('#wb-status--'.length);
        state.mode = 'overview';
        state.dossierSlug = '';
        state.statusFilter = ['all', 'open', 'upcoming', 'closed'].includes(st) ? st : 'all';
      } else {
        state.mode = 'overview';
        state.dossierSlug = '';
        state.nfoDetailId = '';
        state.statusFilter = 'all';
      }
    }

    function openNfoDossier(key) {
      if (!key) return;
      window.location.hash = '#wb-nfo--' + encodeURIComponent(key);
      syncFromHash();
      renderRoot();
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }

    function setStatusFilter(st) {
      state.mode = 'overview';
      state.dossierSlug = '';
      state.statusFilter = ['all', 'open', 'upcoming', 'closed'].includes(st) ? st : 'all';
      if (state.statusFilter === 'all') {
        if (window.location.hash) {
          history.replaceState(null, '', window.location.pathname + window.location.search);
        }
      } else {
        window.location.hash = '#wb-status--' + state.statusFilter;
      }
      renderRoot();
    }

    function openDossier(slug) {
      if (!slug) return;
      state.activeFinMetric = 0;
      state.activeStrengthTab = 'strengths';
      state.faqOpenIdx = {};
      window.location.hash = '#wb-dossier--' + encodeURIComponent(slug);
      syncFromHash();
      renderRoot();
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }

    function setMode(mode) {
      state.mode = mode;
      state.dossierSlug = '';
      state.nfoDetailId = '';
      if (mode === 'nfo') {
        window.location.hash = '#wb-view--nfo';
      } else if (mode === 'sebi') {
        window.location.hash = '#wb-view--sebi';
      } else if (mode === 'about') {
        window.location.hash = '#wb-view--about';
      } else {
        if (window.location.hash) {
          history.replaceState(null, '', window.location.pathname + window.location.search);
        }
      }
      renderRoot();
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }

    function matchesFilters(item) {
      if (state.onlyBookBuilding && !item.is_book_building) return false;
      if (state.segment !== 'all') {
        const t = String(item.type || 'Mainboard').toLowerCase();
        if (t !== state.segment) return false;
      }
      if (state.search) {
        const q = state.search.toLowerCase();
        const hay = [
          item.name, item.full_name, item.company, item.title,
          item.symbol, item.registrar, item.issue_type, item.filing_type,
          item.amc, item.scheme_category, item.scheme_type
        ].filter(Boolean).join(' ').toLowerCase();
        if (!hay.includes(q)) return false;
      }
      return true;
    }

    function renderMasthead(data) {
      const stats = data.stats || {};
      const sebTotal = (data.sebi_filings || []).length || stats.sebi_filings_count || 0;
      const nfoList = data.nfos || [];
      const openNfoCnt = nfoList.filter(x => x.status !== 'CLOSED').length;
      const nfoBadge = openNfoCnt > 0 ? openNfoCnt + ' Open' : (stats.total_nfo_count != null ? stats.total_nfo_count : nfoList.length);
      const bbTotalCnt = stats.bb_total_count != null
        ? stats.bb_total_count
        : [...(data.open_ipos || []), ...(data.upcoming_ipos || []), ...(data.closed_ipos || [])].filter(x => x.is_book_building).length;
      return `
        <div class="wb-masthead">
          <div class="wb-masthead-top">
            <div>
              <div class="wb-brand-kicker">Wisbees Primary Market Terminal</div>
              <h1 class="wb-title">IPO &amp; NFO Intelligence, Live BSE / AMFI &amp; SEBI Filings</h1>
              <p class="wb-subtitle">Real-time public issues &amp; Book-Building IPOs (Mainboard &amp; SME) from BSE India, live Mutual Fund NFOs from AMFI India, audited financials, and direct DRHP / RHP / SID PDFs.</p>
            </div>
          </div>

          <div class="wb-controls-row">
            <div class="wb-mode-tabs">
              <button class="wb-mode-btn ${state.mode === 'overview' ? 'active' : ''}" data-mode="overview">
                <span>Market Overview</span>
              </button>
              <button class="wb-mode-btn ${(state.mode === 'nfo' || state.mode === 'nfo_dossier') ? 'active' : ''}" data-mode="nfo">
                <span>Live NFOs (AMFI)</span>
                <span class="wb-mode-count">${esc(nfoBadge)}</span>
              </button>
              <button class="wb-mode-btn ${state.mode === 'sebi' ? 'active' : ''}" data-mode="sebi">
                <span>SEBI Document Vault</span>
                <span class="wb-mode-count">${esc(sebTotal)}</span>
              </button>
              <button class="wb-mode-btn ${state.mode === 'about' ? 'active' : ''}" data-mode="about">
                <span>About IPOs &amp; Guide</span>
              </button>
            </div>

            <div class="wb-search-filter-wrap">
              <div class="wb-search-box">
                <span class="wb-search-icon">${ICONS.search}</span>
                <input id="wb-search-field" class="wb-search-input" type="text" placeholder="Search company, NFO, AMC, SEBI doc..." value="${esc(state.search)}">
              </div>
              <div class="wb-seg-pills">
                <button class="wb-seg-btn ${state.segment === 'all' ? 'active' : ''}" data-seg="all">All</button>
                <button class="wb-seg-btn ${state.segment === 'mainboard' ? 'active' : ''}" data-seg="mainboard">Mainboard</button>
                <button class="wb-seg-btn ${state.segment === 'sme' ? 'active' : ''}" data-seg="sme">SME</button>
              </div>
              <div class="wb-seg-pills">
                <button class="wb-seg-btn ${state.onlyBookBuilding ? 'active' : ''}" id="wb-bb-toggle" title="Filter to BSE Public Issue-Book Building (Mainboard & SME)">
                  Book Building (BSE) <span class="wb-status-count" style="margin-left:4px;">${esc(bbTotalCnt)}</span>
                </button>
              </div>
            </div>
          </div>
        </div>
      `;
    }

    function renderKpiStrip(data) {
      const s = data.stats || {};
      const openCount = s.open_count != null ? s.open_count : (data.open_ipos || []).length;
      const upCount = s.upcoming_count != null ? s.upcoming_count : (data.upcoming_ipos || []).length;
      const closedCount = s.closed_count != null ? s.closed_count : (data.closed_ipos || []).length;
      const gains = s.gains_count != null ? s.gains_count : '—';
      const loss = s.loss_count != null ? s.loss_count : '—';
      const bbSub = (s.bb_mainboard_count != null && s.bb_sme_count != null)
        ? `BSE BB: ${esc(s.bb_mainboard_count)} MB + ${esc(s.bb_sme_count)} SME`
        : 'Post-issue & listing archive';

      return `
        <div class="wb-kpi-grid">
          <div class="wb-kpi-card is-open ${state.statusFilter === 'open' ? 'is-active' : ''}" data-status="open">
            <span class="wb-kpi-label">Open IPOs (Live)</span>
            <span class="wb-kpi-value gain">${esc(openCount)}</span>
            <span class="wb-kpi-sub">BSE Book Building &amp; Groww Live</span>
          </div>
          <div class="wb-kpi-card is-upcoming ${state.statusFilter === 'upcoming' ? 'is-active' : ''}" data-status="upcoming">
            <span class="wb-kpi-label">Upcoming IPOs</span>
            <span class="wb-kpi-value gold">${esc(upCount)}</span>
            <span class="wb-kpi-sub">SEBI DRHP / UDRHP pipeline</span>
          </div>
          <div class="wb-kpi-card is-closed ${state.statusFilter === 'closed' ? 'is-active' : ''}" data-status="closed">
            <span class="wb-kpi-label">Closed &amp; Listed IPOs</span>
            <span class="wb-kpi-value">${esc(closedCount)}</span>
            <span class="wb-kpi-sub">${bbSub}</span>
          </div>
          <div class="wb-kpi-card is-gain" data-status="closed">
            <span class="wb-kpi-label">IPOs Listed in Gains</span>
            <span class="wb-kpi-value gain">${esc(gains)}</span>
            <span class="wb-kpi-sub">Positive debut return</span>
          </div>
          <div class="wb-kpi-card is-loss" data-status="closed">
            <span class="wb-kpi-label">IPOs Listed in Loss</span>
            <span class="wb-kpi-value loss">${esc(loss)}</span>
            <span class="wb-kpi-sub">Below issue price at debut</span>
          </div>
        </div>
      `;
    }

    function renderAboutGuideSection() {
      const items = [
        {
          title: 'What Is an IPO?',
          body: `
            <p>When a private limited company decides to go public for the first time, it launches an <strong>IPO (Initial Public Offering)</strong>. This transitions the company from being privately held to publicly traded on a recognized stock exchange such as the <strong>BSE (Bombay Stock Exchange)</strong> or <strong>NSE (National Stock Exchange)</strong>.</p>
            <p style="margin-bottom:0;">Before launching an IPO, the company files formal offer documents — a <strong>Draft Red Herring Prospectus (DRHP / UDRHP)</strong> followed by a <strong>Red Herring Prospectus (RHP)</strong> — with the market regulator <strong>SEBI</strong> detailing audited 3-year financials, risk factors, issue price band, lot size, and proposed use of funds.</p>
          `
        },
        {
          title: 'Why Do Companies Go Public?',
          body: `
            <div class="wb-guide-grid">
              <div class="wb-guide-card">
                <strong>Raise Funds for Growth</strong>
                A primary fresh issue raises long-term equity capital to open new facilities, expand technology infrastructure, launch products, or scale pan-India operations without taking high-interest debt.
              </div>
              <div class="wb-guide-card">
                <strong>Boost Credibility &amp; Brand Value</strong>
                Public listing enforces audited quarterly disclosures, corporate governance standards, and national media visibility, strengthening trust among customers, partners, and lenders.
              </div>
              <div class="wb-guide-card">
                <strong>Existing Investors Can Take an Exit</strong>
                Through an Offer for Sale (OFS), early venture capital funds, private equity investors, and founders can monetize a portion of their stake in a transparent secondary market.
              </div>
              <div class="wb-guide-card">
                <strong>Debt Reduction &amp; Strategic Currency</strong>
                Proceeds frequently retire legacy debt to improve net margins, while listed shares create liquid acquisition currency and employee ESOP wealth.
              </div>
            </div>
          `
        },
        {
          title: 'Who Can Apply For an IPO?',
          body: `
            <p style="margin-top:0;">SEBI classifies eligible IPO applicants into distinct allocation quotas depending on investment ticket size and regulatory status:</p>
            <div class="wb-guide-grid">
              <div class="wb-guide-card">
                <strong>Retail Individual Investors (RII)</strong>
                Resident individuals, NRIs (eligible routes), and HUFs applying up to <strong>₹2,00,000</strong> per Mainboard IPO (or minimum specified lots in SME IPOs).
              </div>
              <div class="wb-guide-card">
                <strong>Non-Institutional Investors (NII / HNI)</strong>
                Individual investors, corporate bodies, and trusts bidding above <strong>₹2,00,000</strong> — split into Small NII (₹2L–₹10L) and Big NII (above ₹10L).
              </div>
              <div class="wb-guide-card">
                <strong>Qualified Institutional Buyers (QIB)</strong>
                SEBI-registered Mutual Funds, Commercial Banks, Foreign Portfolio Investors (FPIs), Insurance Companies, and Pension Funds bidding under strict institutional norms.
              </div>
              <div class="wb-guide-card">
                <strong>Anchor, Shareholder &amp; Employee Quotas</strong>
                QIB Anchor Investors bid one day prior to public opening. Eligible company employees and parent shareholders may receive reserved quotas or price discounts when announced.
              </div>
            </div>
          `
        },
        {
          title: 'How To Apply For an IPO via BSE / ASBA & UPI?',
          body: `
            <p style="margin-top:0;">Investors with an active Demat account (CDSL or NSDL), PAN card, and UPI-enabled bank account can apply in minutes:</p>
            <ol class="wb-guide-steps">
              <li><strong>Evaluate Financials &amp; SEBI Filing on Wisbees:</strong> Open any company's IPO Dossier inside Wisbees to inspect 3-year Revenue/Profit trends, Strengths &amp; Risks, Issue Objects, and download the official SEBI DRHP or Abridged Prospectus PDF.</li>
              <li><strong>Check Live Bidding Window &amp; Lot Size:</strong> Confirm active dates on BSE India / your SEBI-registered broker portal and verify minimum lot quantity and price band.</li>
              <li><strong>Select Investor Category &amp; Bid Price:</strong> Choose <em>Retail</em>, <em>HNI</em>, <em>Employee</em>, or <em>Shareholder</em>. Retail applicants commonly select the <strong>Cut-Off Price</strong> option to stay eligible regardless of final issue discovery.</li>
              <li><strong>Enter UPI ID or NetBanking ASBA Mandate:</strong> Submit your UPI handle (for bids up to ₹5 lakh) or place the bid directly via your bank's ASBA NetBanking portal.</li>
              <li><strong>Approve the Funds-Block Mandate:</strong> Authorize the AutoPay mandate request inside your UPI app before 5:00 PM on the IPO closing date. Money stays blocked in your bank account earning savings interest until allotment.</li>
            </ol>
          `
        },
        {
          title: 'What Happens After Applying For an IPO?',
          body: `
            <p style="margin-top:0;">Once your bid and ASBA/UPI mandate are accepted by the exchange, the allotment and listing cycle follows SEBI's T+3 settlement framework:</p>
            <div class="wb-stage-strip">
              <div class="wb-stage-box">
                <span>Stage 1 &middot; Day 0</span>
                <strong>Exchange Confirmation</strong>
                <p>BSE/NSE registers your application number and your bank blocks bid funds via UPI AutoPay or ASBA.</p>
              </div>
              <div class="wb-stage-box">
                <span>Stage 2 &middot; Close</span>
                <strong>Subscription Closes</strong>
                <p>Final QIB, NII, and Retail oversubscription ratios freeze at 5:00 PM on the final bidding day.</p>
              </div>
              <div class="wb-stage-box">
                <span>Stage 3 &middot; T+1 Day</span>
                <strong>Basis of Allotment</strong>
                <p>The issue Registrar (e.g., KFinTech, Link Intime, Bigshare) publishes final allotment status by PAN / DP ID.</p>
              </div>
              <div class="wb-stage-box">
                <span>Stage 4 &middot; T+2 Day</span>
                <strong>Demat or Unblock</strong>
                <p>Allotted shares credit into CDSL/NSDL Demat accounts; unallotted bank funds automatically unblock.</p>
              </div>
              <div class="wb-stage-box">
                <span>Stage 5 &middot; T+3 Day</span>
                <strong>BSE &amp; NSE Listing</strong>
                <p>Shares debut at 10:00 AM IST on stock exchanges for live secondary market buying and selling.</p>
              </div>
            </div>
          `
        }
      ];

      return `
        <div class="wb-panel" id="wb-sec-about">
          <div class="wb-panel-head">
            <div class="wb-panel-title-wrap">
              <h2 class="wb-panel-title">About IPOs — Investor Handbook &amp; Process Guide</h2>
              <span class="wb-count-chip">5 Modules</span>
            </div>
            <span class="wb-panel-sub">Click any section to expand or collapse</span>
          </div>
          <div class="wb-guide-body">
            ${items.map((it, idx) => {
              const isOpen = !!state.aboutOpenIdx[idx];
              return `
                <div class="wb-acc-item ${isOpen ? 'open' : ''}">
                  <button class="wb-acc-trigger" data-about-idx="${idx}">
                    <span class="wb-acc-title-wrap">
                      <span class="wb-acc-num">${idx + 1}</span>
                      <span>${esc(it.title)}</span>
                    </span>
                    ${ICONS.chevron}
                  </button>
                  <div class="wb-acc-panel">${it.body}</div>
                </div>
              `;
            }).join('')}
          </div>
        </div>
      `;
    }

    function renderOverview(data) {
      const openList = (data.open_ipos || []).filter(matchesFilters);
      const upcomingAll = (data.upcoming_ipos || []).filter(matchesFilters);
      const closedAll = (data.closed_ipos || []).filter(matchesFilters);

      const isFiltering = !!(state.search || state.segment !== 'all' || state.statusFilter !== 'all' || state.onlyBookBuilding);
      const showOpen = state.statusFilter === 'all' || state.statusFilter === 'open';
      const showUpcoming = state.statusFilter === 'all' || state.statusFilter === 'upcoming';
      const showClosed = state.statusFilter === 'all' || state.statusFilter === 'closed';
      const upcomingVisible = (isFiltering || state.showAllUpcoming || state.statusFilter === 'upcoming') ? upcomingAll : upcomingAll.slice(0, 8);
      const baseClosedLimit = state.statusFilter === 'closed' ? Math.max(state.closedLimit, 50) : state.closedLimit;
      const closedVisible = state.showAllClosed ? closedAll : closedAll.slice(0, baseClosedLimit);

      const openRowsHtml = openList.length
        ? openList.map(ipo => {
            const typeCls = String(ipo.type || 'Mainboard').toLowerCase();
            const hasKpis = !!(ipo.kpi_metrics && Object.keys(ipo.kpi_metrics.latest || {}).length);
            return `
              <tr>
                <td style="max-width:210px;">
                  <div class="wb-company-cell">
                    ${logoOrMonogram(ipo.name, ipo.logo_url, false)}
                    <div>
                      <button class="wb-company-btn" data-dossier="${esc(ipo.slug)}">${esc(ipo.name)}</button>
                      <div class="wb-mini-meta">
                        ${ipo.is_book_building ? '<span class="wb-tag-pill bb">Book Building</span>' : (ipo.issue_type ? `<span class="wb-tag-pill">${esc(ipo.issue_type)}</span>` : '')}
                        ${hasKpis ? '<span class="wb-tag-pill fin">RHP KPIs</span>' : ''}
                        ${ipo.topic_url ? `<a href="${esc(ipo.topic_url)}" class="wb-tag-pill sebi" style="text-decoration:none;">Forum</a>` : ''}
                      </div>
                    </div>
                  </div>
                </td>
                <td><span class="wb-seg-tag ${typeCls}">${esc(ipo.type || 'Mainboard')}</span></td>
                <td class="wb-nowrap"><strong>${esc(ipo.price || 'TBA')}</strong></td>
                <td class="wb-nowrap">
                  <div>${esc(ipo.open || 'TBA')}</div>
                  <div style="font-size:11px;color:var(--wb-muted);">&rarr; ${esc(ipo.close || 'TBA')}</div>
                </td>
                <td>${esc(ipo.size || ipo.issue_size || 'Notice')}</td>
                <td>
                  <div class="wb-btn-row">
                    <button class="wb-btn-dossier" data-dossier="${esc(ipo.slug)}">Dossier</button>
                    <a href="${esc(ipo.bse_url || 'https://www.bseindia.com/markets/publicissues/ipoissues?id=1&Type=P')}" target="_blank" rel="noopener" class="wb-btn-primary">Apply BSE</a>
                  </div>
                </td>
              </tr>
            `;
          }).join('')
        : `<tr><td colspan="6" class="wb-empty">No live Open IPOs under BSE Public Issue-Book Building or Groww right now — automatically appears here when a new Mainboard or SME IPO opens.</td></tr>`;

      const upcomingRowsHtml = upcomingVisible.length
        ? upcomingVisible.map(ipo => {
            const typeCls = String(ipo.type || 'Mainboard').toLowerCase();
            const sebi = ipo.sebi || {};
            const docHref = sebi.full_pdf_url || sebi.filing_url || ipo.doc || '';
            const docLabel = sebi.full_pdf_url ? 'SEBI DRHP PDF' : (sebi.filing_url ? 'SEBI Filing' : 'IPO Doc');
            const hasFin = Array.isArray(ipo.financials) && ipo.financials.length > 0;
            return `
              <tr>
                <td>
                  <div class="wb-company-cell">
                    ${logoOrMonogram(ipo.name, ipo.logo_url, false)}
                    <div>
                      <button class="wb-company-btn" data-dossier="${esc(ipo.slug)}">${esc(ipo.name)}</button>
                      <div class="wb-mini-meta">
                        ${hasFin ? `<span class="wb-tag-pill fin">3Y Financials</span>` : ''}
                        ${sebi.filing_url ? `<span class="wb-tag-pill sebi">${esc(sebi.filing_type || 'SEBI')}</span>` : ''}
                      </div>
                    </div>
                  </div>
                </td>
                <td><span class="wb-seg-tag ${typeCls}">${esc(ipo.type || 'Mainboard')}</span></td>
                <td class="wb-nowrap">${esc(ipo.date || ipo.open || 'To be announced')}</td>
                <td>
                  ${docHref
                    ? `<a href="${esc(docHref)}" target="_blank" rel="noopener" class="wb-btn-sebi">${ICONS.doc} ${esc(docLabel)}</a>`
                    : '<span style="color:var(--wb-dim);font-size:12px;">Pending RHP</span>'}
                </td>
                <td>
                  <div class="wb-btn-row">
                    <button class="wb-btn-dossier" data-dossier="${esc(ipo.slug)}">Open Dossier &rarr;</button>
                  </div>
                </td>
              </tr>
            `;
          }).join('')
        : `<tr><td colspan="5" class="wb-empty">No matching upcoming IPOs found.</td></tr>`;

      const closedRowsHtml = closedVisible.length
        ? closedVisible.map(ipo => {
            const typeCls = String(ipo.type || 'Mainboard').toLowerCase();
            const hasFin = Array.isArray(ipo.financials) && ipo.financials.length > 0;
            const hasKpis = !!(ipo.kpi_metrics && Object.keys(ipo.kpi_metrics.latest || {}).length);
            const ret = ipo.listing_return;
            let retBadge = '<span style="color:var(--wb-dim)">—</span>';
            if (ret !== null && ret !== undefined && !isNaN(Number(ret))) {
              const n = Number(ret);
              retBadge = `<span class="wb-ret-badge ${n >= 0 ? 'gain' : 'loss'}">${n >= 0 ? '+' : ''}${n.toFixed(2)}%</span>`;
            }
            const subTxt = (ipo.subscription_total !== null && ipo.subscription_total !== undefined)
              ? `<strong>${Number(ipo.subscription_total).toFixed(2)}x</strong>`
              : '<span style="color:var(--wb-dim)">—</span>';

            return `
              <tr>
                <td>
                  <div class="wb-company-cell">
                    ${logoOrMonogram(ipo.name, ipo.logo_url, false)}
                    <div>
                      <button class="wb-company-btn" data-dossier="${esc(ipo.slug)}">${esc(ipo.name)}</button>
                      <div class="wb-mini-meta">
                        ${ipo.is_book_building ? '<span class="wb-tag-pill bb">Book Building</span>' : ''}
                        ${ipo.issue_price && ipo.issue_price !== 'TBA' ? `<span class="wb-tag-pill">Issue ${esc(ipo.issue_price)}</span>` : ''}
                        ${ipo.listing_price && ipo.listing_price !== '—' ? `<span class="wb-tag-pill">List ${esc(ipo.listing_price)}</span>` : ''}
                        ${hasKpis ? '<span class="wb-tag-pill fin">RHP KPIs</span>' : (hasFin ? '<span class="wb-tag-pill fin">Financials</span>' : '')}
                      </div>
                    </div>
                  </div>
                </td>
                <td><span class="wb-seg-tag ${typeCls}">${esc(ipo.type || 'Mainboard')}</span></td>
                <td class="wb-nowrap">${esc(ipo.open || '—')} &rarr; ${esc(ipo.close || '—')}</td>
                <td class="wb-nowrap">${esc(ipo.allotment || '—')}</td>
                <td class="wb-nowrap">${subTxt}</td>
                <td class="wb-nowrap">${retBadge}</td>
                <td>
                  <div class="wb-btn-row">
                    <button class="wb-btn-dossier" data-dossier="${esc(ipo.slug)}">Dossier</button>
                    ${ipo.rta_link ? `<a href="${esc(ipo.rta_link)}" target="_blank" rel="noopener" class="wb-btn-muted">RTA</a>` : (ipo.bse_url ? `<a href="${esc(ipo.bse_url)}" target="_blank" rel="noopener" class="wb-btn-muted">BSE ${ICONS.ext}</a>` : '')}
                  </div>
                </td>
              </tr>
            `;
          }).join('')
        : `<tr><td colspan="7" class="wb-empty">No matching closed issues found.</td></tr>`;

      const curatedSlugs = ['zepto-ipo', 'bombay-coated-and-special-steels-ipo', 'antala-industries-ipo', 'vectras-enprocon-ipo', 'truhome-finance-ipo'];
      const spotlightSeen = new Set();
      const spotlights = [];
      const addSpotlight = (item) => {
        if (item && item.slug && !spotlightSeen.has(item.slug) && spotlights.length < 6) {
          spotlightSeen.add(item.slug);
          spotlights.push(item);
        }
      };
      curatedSlugs.map(findIpoBySlug).forEach(addSpotlight);
      [...(data.open_ipos || []), ...(data.closed_ipos || []), ...(data.upcoming_ipos || [])]
        .filter(x => x.is_book_building && x.kpi_metrics && Object.keys(x.kpi_metrics.latest || {}).length)
        .forEach(addSpotlight);
      const miniSebi = (data.sebi_filings || []).slice(0, 5);
      const sStats = data.stats || {};
      const anySubFilter = !!(state.search || state.segment !== 'all' || state.onlyBookBuilding);
      const openStatCnt = anySubFilter ? openList.length : (sStats.open_count != null ? sStats.open_count : openList.length);
      const upStatCnt = anySubFilter ? upcomingAll.length : (sStats.upcoming_count != null ? sStats.upcoming_count : upcomingAll.length);
      const closedStatCnt = anySubFilter ? closedAll.length : (sStats.closed_count != null ? sStats.closed_count : closedAll.length);
      const totalStatCnt = openStatCnt + upStatCnt + closedStatCnt;
      const closedMbCnt = closedAll.filter(x => String(x.type || '').toLowerCase() === 'mainboard').length;
      const closedSmeCnt = closedAll.filter(x => String(x.type || '').toLowerCase() === 'sme').length;
      const closedBbCnt = closedAll.filter(x => x.is_book_building).length;
      const tagUrls = data.tag_urls || {};
      const activeForumHref = tagUrls[state.statusFilter] || tagUrls.all || '/c/ipo-nfo/5';

      const statusBarHtml = `
        <div class="wb-status-bar" id="wb-status-bar">
          <div class="wb-status-tabs">
            <button class="wb-status-btn ${state.statusFilter === 'all' ? 'active' : ''}" data-status="all">
              <span class="wb-status-dot all"></span>
              <span>All IPOs</span>
              <span class="wb-status-count">${esc(totalStatCnt)}</span>
            </button>
            <button class="wb-status-btn ${state.statusFilter === 'open' ? 'active' : ''}" data-status="open">
              <span class="wb-status-dot open"></span>
              <span>Open IPOs</span>
              <span class="wb-status-count">${esc(openStatCnt)}</span>
            </button>
            <button class="wb-status-btn ${state.statusFilter === 'upcoming' ? 'active' : ''}" data-status="upcoming">
              <span class="wb-status-dot upcoming"></span>
              <span>Upcoming IPOs</span>
              <span class="wb-status-count">${esc(upStatCnt)}</span>
            </button>
            <button class="wb-status-btn ${state.statusFilter === 'closed' ? 'active' : ''}" data-status="closed">
              <span class="wb-status-dot closed"></span>
              <span>Closed IPOs</span>
              <span class="wb-status-count">${esc(closedStatCnt)}</span>
            </button>
          </div>
          <a href="${esc(activeForumHref)}" class="wb-link-btn">Forum Discussions &rarr;</a>
        </div>
      `;

      const openSectionHtml = showOpen ? `
            <!-- 1. Open IPOs (BSE Live) -->
            <div class="wb-panel" id="wb-sec-open">
              <div class="wb-panel-head">
                <div class="wb-panel-title-wrap">
                  <h2 class="wb-panel-title">Open IPOs (BSE Public Issue-Book Building &amp; Groww)</h2>
                  <span class="wb-count-chip">${openList.length}</span>
                </div>
                <a href="https://www.bseindia.com/markets/publicissues/ipoissues?id=1&Type=P" target="_blank" rel="noopener" class="wb-link-btn">BSE Live Source ${ICONS.ext}</a>
              </div>
              <div class="wb-table-scroll">
                <table class="wb-table">
                  <thead>
                    <tr>
                      <th>Company / Issue</th>
                      <th>Type</th>
                      <th>Offer Price</th>
                      <th>Open &rarr; Close</th>
                      <th>Issue Size</th>
                      <th>Action</th>
                    </tr>
                  </thead>
                  <tbody>${openRowsHtml}</tbody>
                </table>
              </div>
            </div>
      ` : '';

      const nfoAll = (data.nfos || []).filter(item => {
        if (!state.search) return true;
        const q = state.search.toLowerCase();
        const hay = [item.name, item.amc, item.scheme_type, item.scheme_category, item.objective].filter(Boolean).join(' ').toLowerCase();
        return hay.includes(q);
      });
      const liveNfoPreview = nfoAll.filter(x => x.status !== 'CLOSED');
      const nfoPreviewList = liveNfoPreview.length ? liveNfoPreview : nfoAll.slice(0, 6);

      const nfoSectionHtml = (showOpen && nfoPreviewList.length) ? `
            <!-- 1B. Live Mutual Fund NFOs (AMFI India) -->
            <div class="wb-panel" id="wb-sec-nfo">
              <div class="wb-panel-head">
                <div class="wb-panel-title-wrap">
                  <h2 class="wb-panel-title">Live Mutual Fund NFOs (AMFI India)</h2>
                  <span class="wb-count-chip">${liveNfoPreview.length} Open</span>
                </div>
                <div class="wb-btn-row">
                  <button class="wb-link-btn" data-mode="nfo">Open NFO Tracker &rarr;</button>
                  <a href="https://www.amfiindia.com/new-fund-offer" target="_blank" rel="noopener" class="wb-link-btn">AMFI Source ${ICONS.ext}</a>
                </div>
              </div>
              <div class="wb-table-scroll">
                <table class="wb-table">
                  <thead>
                    <tr>
                      <th>Scheme / AMC</th>
                      <th>Type &amp; Category</th>
                      <th>Launch &rarr; Close</th>
                      <th>Offer Price / Min</th>
                      <th>SID PDF</th>
                      <th>Action</th>
                    </tr>
                  </thead>
                  <tbody>
                    ${nfoPreviewList.map(nfo => {
                      const isClosed = nfo.status === 'CLOSED';
                      const stCls = isClosed ? 'sme' : 'mainboard';
                      return `
                        <tr>
                          <td style="max-width:250px;">
                            <div class="wb-company-cell">
                              ${logoOrMonogram(nfo.amc || nfo.name, '', false)}
                              <div>
                                <button class="wb-company-btn" data-nfo="${esc(nfo.scheme_id || nfo.slug)}">${esc(nfo.name)}</button>
                                <div class="wb-mini-meta">
                                  <span class="wb-tag-pill">${esc(nfo.amc)}</span>
                                  ${nfo.topic_url ? `<a href="${esc(nfo.topic_url)}" class="wb-tag-pill sebi" style="text-decoration:none;">Forum</a>` : ''}
                                </div>
                              </div>
                            </div>
                          </td>
                          <td>
                            <span class="wb-seg-tag ${stCls}">${esc(nfo.scheme_type || 'NFO')}</span>
                            <div style="font-size:11px;color:var(--wb-muted);margin-top:4px;max-width:200px;">${esc(nfo.scheme_category || '')}</div>
                          </td>
                          <td class="wb-nowrap">
                            <div>${esc(nfo.launch_date || 'TBA')}</div>
                            <div style="font-size:11px;color:var(--wb-muted);">&rarr; ${esc(nfo.closure_date || 'TBA')}</div>
                          </td>
                          <td>
                            <div class="wb-nowrap"><strong>${esc(nfo.offer_price || '₹10')}</strong></div>
                            <div style="font-size:11px;color:var(--wb-muted);max-width:170px;">${esc(nfo.min_investment || '')}</div>
                          </td>
                          <td>
                            ${nfo.sid_url
                              ? `<a href="${esc(nfo.sid_url)}" target="_blank" rel="noopener" class="wb-btn-sebi">${ICONS.doc} SID PDF</a>`
                              : '<span style="color:var(--wb-dim);font-size:12px;">N/A</span>'}
                          </td>
                          <td>
                            <div class="wb-btn-row">
                              <button class="wb-btn-dossier" data-nfo="${esc(nfo.scheme_id || nfo.slug)}">Details</button>
                              ${nfo.amc_website ? `<a href="${esc(nfo.amc_website)}" target="_blank" rel="noopener" class="wb-btn-primary">AMC Site</a>` : ''}
                            </div>
                          </td>
                        </tr>
                      `;
                    }).join('')}
                  </tbody>
                </table>
              </div>
            </div>
      ` : '';

      const upcomingSectionHtml = showUpcoming ? `
            <!-- 2. Upcoming IPOs -->
            <div class="wb-panel" id="wb-sec-upcoming">
              <div class="wb-panel-head">
                <div class="wb-panel-title-wrap">
                  <h2 class="wb-panel-title">Upcoming IPOs &amp; SEBI Filings</h2>
                  <span class="wb-count-chip">${upcomingAll.length}</span>
                </div>
                ${!isFiltering && upcomingAll.length > 8
                  ? `<button class="wb-link-btn" id="wb-toggle-upcoming">${state.showAllUpcoming ? 'Show Top 8' : 'View All ' + upcomingAll.length}</button>`
                  : ''}
              </div>
              <div class="wb-table-scroll">
                <table class="wb-table">
                  <thead>
                    <tr>
                      <th>Company Name</th>
                      <th>Type</th>
                      <th>Opening Date</th>
                      <th>SEBI Offer Document</th>
                      <th>Analytics</th>
                    </tr>
                  </thead>
                  <tbody>${upcomingRowsHtml}</tbody>
                </table>
              </div>
            </div>
      ` : '';

      const closedSectionHtml = showClosed ? `
            <!-- 3. Closed & Listed IPOs -->
            <div class="wb-panel" id="wb-sec-closed">
              <div class="wb-panel-head">
                <div>
                  <div class="wb-panel-title-wrap">
                    <h2 class="wb-panel-title">Closed &amp; Listed IPOs${state.onlyBookBuilding ? ' · BSE Book Building' : ''}</h2>
                    <span class="wb-count-chip">${closedAll.length}</span>
                  </div>
                  <div class="wb-panel-sub">Mainboard: ${esc(closedMbCnt)} &middot; SME: ${esc(closedSmeCnt)} &middot; BSE Book Building: ${esc(closedBbCnt)}</div>
                </div>
                <div class="wb-btn-row">
                  ${closedAll.length > closedVisible.length
                    ? `<button class="wb-link-btn" id="wb-more-closed" data-cur="${closedVisible.length}">Load +50 More (${closedVisible.length}/${closedAll.length})</button>`
                    : ''}
                  ${(closedAll.length > closedVisible.length || (state.showAllClosed && closedAll.length > baseClosedLimit))
                    ? `<button class="wb-link-btn" id="wb-all-closed">${state.showAllClosed ? 'Collapse' : 'Show All'}</button>`
                    : ''}
                  <a href="https://www.bseindia.com/markets/PublicIssues/IPOIssues?id=2&Type=P" target="_blank" rel="noopener" class="wb-link-btn">BSE BB Archive ${ICONS.ext}</a>
                  <a href="${esc(tagUrls.closed || '/c/ipo-nfo/closed-past-ipos/12')}" class="wb-link-btn">Archive Forum &rarr;</a>
                </div>
              </div>
              <div class="wb-table-scroll">
                <table class="wb-table">
                  <thead>
                    <tr>
                      <th>Company Name</th>
                      <th>Type</th>
                      <th>Bidding Period</th>
                      <th>Allotment</th>
                      <th>Sub Rate</th>
                      <th>Listing Gain</th>
                      <th>Action</th>
                    </tr>
                  </thead>
                  <tbody>${closedRowsHtml}</tbody>
                </table>
              </div>
            </div>
      ` : '';

      return `
        ${renderKpiStrip(data)}
        ${statusBarHtml}
        <div class="wb-grid-layout">
          <div class="wb-main-col">
            ${openSectionHtml}
            ${nfoSectionHtml}
            ${upcomingSectionHtml}
            ${closedSectionHtml}

            <!-- 4. Educational About IPOs Investor Guide -->
            ${renderAboutGuideSection()}
          </div>

          <!-- Right Sidebar Rail -->
          <div class="wb-side-col">
            <div class="wb-side-card">
              <div class="wb-side-head"><span>Quick Navigation</span></div>
              <ul class="wb-nav-list">
                <li><a class="wb-nav-link" data-status="all"><span>All IPOs</span><span>&rsaquo;</span></a></li>
                <li><a class="wb-nav-link" data-status="open"><span>Open Issues (BSE)</span><span>&rsaquo;</span></a></li>
                <li><a class="wb-nav-link" data-status="upcoming"><span>Upcoming IPOs</span><span>&rsaquo;</span></a></li>
                <li><a class="wb-nav-link" data-status="closed"><span>Closed &amp; Listed IPOs</span><span>&rsaquo;</span></a></li>
                <li><a class="wb-nav-link" data-mode="nfo"><span>Live NFOs (AMFI)</span><span>&rsaquo;</span></a></li>
                <li><a class="wb-nav-link" data-mode="sebi"><span>SEBI Document Vault</span><span>&rsaquo;</span></a></li>
                <li><a class="wb-nav-link" data-mode="about"><span>About IPOs Guide</span><span>&rsaquo;</span></a></li>
              </ul>
            </div>

            <div class="wb-side-card">
              <div class="wb-side-head">
                <span>Analytical Dossiers</span>
                <span style="font-size:11px;color:var(--wb-gold);">3Y Financials</span>
              </div>
              <div>
                ${spotlights.map(s => `
                  <div class="wb-spotlight-item" data-dossier="${esc(s.slug)}">
                    <div>
                      <div style="font-size:13px;font-weight:700;color:#fff;">${esc(s.name)}</div>
                      <div style="font-size:11px;color:var(--wb-muted);">${esc(s.status || 'IPO')} &middot; ${esc(s.type || 'Mainboard')}</div>
                    </div>
                    <span style="font-size:12px;font-weight:700;color:var(--wb-gold);">Inspect &rarr;</span>
                  </div>
                `).join('')}
              </div>
            </div>

            <div class="wb-side-card">
              <div class="wb-side-head">
                <span>Latest SEBI Filings</span>
                <button class="wb-link-btn" style="padding:3px 8px;font-size:11px;" data-mode="sebi">All ${(data.sebi_filings || []).length}</button>
              </div>
              <div>
                ${miniSebi.map(f => `
                  <div style="padding:10px 14px;border-bottom:1px solid rgba(255,255,255,0.045);">
                    <div style="font-size:12.5px;font-weight:700;color:#fff;margin-bottom:3px;">${esc(f.company)}</div>
                    <div style="display:flex;justify-content:space-between;align-items:center;gap:6px;">
                      <span style="font-size:11px;color:var(--wb-muted);">${esc(f.filing_type)} &middot; ${esc(f.date || 'SEBI')}</span>
                      <a href="${esc(f.full_pdf_url || f.filing_url)}" target="_blank" rel="noopener" style="font-size:11px;color:var(--wb-cyan);font-weight:700;text-decoration:none;">PDF ${ICONS.ext}</a>
                    </div>
                  </div>
                `).join('')}
              </div>
            </div>

            <div class="wb-side-card">
              <div class="wb-side-head"><span>Official Exchange &amp; Regulator Portals</span></div>
              <ul class="wb-nav-list">
                <li><a href="https://www.bseindia.com/markets/publicissues/ipoissues?id=1&Type=P" target="_blank" rel="noopener" class="wb-nav-link"><span>BSE Public Issues</span><span>${ICONS.ext}</span></a></li>
                <li><a href="https://www.bseindia.com/investors/appli_check.aspx" target="_blank" rel="noopener" class="wb-nav-link"><span>BSE Allotment Check</span><span>${ICONS.ext}</span></a></li>
                <li><a href="https://www.sebi.gov.in/sebiweb/home/HomeAction.do?doListing=yes&sid=3&ssid=15&smid=10" target="_blank" rel="noopener" class="wb-nav-link"><span>SEBI Offer Documents</span><span>${ICONS.ext}</span></a></li>
                <li><a href="https://www.amfiindia.com/new-fund-offer" target="_blank" rel="noopener" class="wb-nav-link"><span>AMFI New Fund Offers</span><span>${ICONS.ext}</span></a></li>
              </ul>
            </div>
          </div>
        </div>
      `;
    }

    function renderNfoTracker(data) {
      const allNfos = data.nfos || [];
      const nfos = allNfos.filter(nfo => {
        if (state.nfoFilter === 'open' && nfo.status === 'CLOSED') return false;
        if (state.nfoFilter === 'closed' && nfo.status !== 'CLOSED') return false;
        if (state.nfoFilter === 'open_ended' && !String(nfo.scheme_type || '').toLowerCase().includes('open')) return false;
        if (state.nfoFilter === 'close_ended' && !String(nfo.scheme_type || '').toLowerCase().includes('close')) return false;
        if (state.search) {
          const q = state.search.toLowerCase();
          const hay = [nfo.name, nfo.amc, nfo.scheme_type, nfo.scheme_category, nfo.objective].filter(Boolean).join(' ').toLowerCase();
          if (!hay.includes(q)) return false;
        }
        return true;
      });

      const filters = [
        { id: 'all', label: 'All NFOs' },
        { id: 'open', label: 'Open Now' },
        { id: 'open_ended', label: 'Open Ended' },
        { id: 'close_ended', label: 'Close Ended' },
        { id: 'closed', label: 'Closed Archive' }
      ];
      const tagUrls = data.tag_urls || {};

      return `
        <div class="wb-panel">
          <div class="wb-panel-head">
            <div class="wb-panel-title-wrap">
              <h2 class="wb-panel-title">AMFI Live Mutual Fund New Fund Offers (NFO)</h2>
              <span class="wb-count-chip">${nfos.length}</span>
            </div>
            <div class="wb-btn-row">
              ${filters.map(f => `
                <button class="wb-link-btn" style="${state.nfoFilter === f.id ? 'background:var(--wb-gold);color:#141618;border-color:var(--wb-gold);' : ''}" data-nfo-filter="${esc(f.id)}">
                  ${esc(f.label)}
                </button>
              `).join('')}
              <a href="${esc(tagUrls.nfo_all || '/tag/nfo')}" class="wb-link-btn">NFO Forum &rarr;</a>
              <a href="https://www.amfiindia.com/new-fund-offer" target="_blank" rel="noopener" class="wb-link-btn">AMFI Source ${ICONS.ext}</a>
            </div>
          </div>

          <div class="wb-table-scroll">
            <table class="wb-table">
              <thead>
                <tr>
                  <th>Scheme Name &amp; AMC</th>
                  <th>Type &amp; Category</th>
                  <th>NFO Period</th>
                  <th>Offer Price &amp; Min Sub</th>
                  <th>SID Document</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                ${nfos.length ? nfos.map(nfo => {
                  const isClosed = nfo.status === 'CLOSED';
                  const stCls = isClosed ? 'sme' : 'mainboard';
                  return `
                    <tr>
                      <td style="max-width:290px;">
                        <div class="wb-company-cell">
                          ${logoOrMonogram(nfo.amc || nfo.name, '', false)}
                          <div>
                            <button class="wb-company-btn" data-nfo="${esc(nfo.scheme_id || nfo.slug)}">${esc(nfo.name)}</button>
                            <div class="wb-mini-meta">
                              <span class="wb-tag-pill">${esc(nfo.amc)}</span>
                              <span class="wb-tag-pill ${isClosed ? '' : 'fin'}">${esc(nfo.status || 'OPEN')}</span>
                              ${nfo.topic_url ? `<a href="${esc(nfo.topic_url)}" class="wb-tag-pill sebi" style="text-decoration:none;">Forum</a>` : ''}
                            </div>
                          </div>
                        </div>
                      </td>
                      <td>
                        <span class="wb-seg-tag ${stCls}">${esc(nfo.scheme_type || 'NFO')}</span>
                        <div style="font-size:11.5px;color:var(--wb-muted);margin-top:4px;max-width:210px;">${esc(nfo.scheme_category || '')}</div>
                      </td>
                      <td class="wb-nowrap">
                        <div>Open: <strong>${esc(nfo.launch_date || 'TBA')}</strong></div>
                        <div style="font-size:11.5px;color:var(--wb-muted);">Close: ${esc(nfo.closure_date || 'TBA')}</div>
                      </td>
                      <td>
                        <div class="wb-nowrap"><strong>${esc(nfo.offer_price || '₹10')}</strong></div>
                        <div style="font-size:11.5px;color:var(--wb-muted);max-width:190px;">${esc(nfo.min_investment || 'Refer SID')}</div>
                      </td>
                      <td>
                        ${nfo.sid_url
                          ? `<a href="${esc(nfo.sid_url)}" target="_blank" rel="noopener" class="wb-btn-sebi">${ICONS.doc} SID PDF</a>`
                          : '<span style="color:var(--wb-dim);font-size:12px;">Pending</span>'}
                      </td>
                      <td>
                        <div class="wb-btn-row">
                          <button class="wb-btn-dossier" data-nfo="${esc(nfo.scheme_id || nfo.slug)}">Details &rarr;</button>
                          ${nfo.amc_website ? `<a href="${esc(nfo.amc_website)}" target="_blank" rel="noopener" class="wb-btn-primary">AMC Site</a>` : ''}
                        </div>
                      </td>
                    </tr>
                  `;
                }).join('') : `<tr><td colspan="6" class="wb-empty">No AMFI Mutual Fund NFOs match your filter right now.</td></tr>`}
              </tbody>
            </table>
          </div>
        </div>
      `;
    }

    function renderNfoDossier(nfo) {
      if (!nfo) {
        return `
          <div class="wb-panel" style="padding:32px;text-align:center;">
            <div style="font-size:17px;font-weight:700;color:#fff;margin-bottom:8px;">AMFI NFO scheme not found</div>
            <button class="wb-btn-primary" id="wb-back-nfo">${ICONS.back} Back to NFO Tracker</button>
          </div>
        `;
      }
      const isClosed = nfo.status === 'CLOSED';
      const stCls = isClosed ? 'sme' : 'mainboard';

      return `
        <div class="wb-dossier-hero">
          <div style="display:flex;justify-content:space-between;align-items:center;gap:12px;margin-bottom:16px;flex-wrap:wrap;">
            <button class="wb-back-btn" id="wb-back-nfo">${ICONS.back} Back to Live NFOs (AMFI)</button>
            <div class="wb-btn-row">
              ${nfo.sid_url ? `<a href="${esc(nfo.sid_url)}" target="_blank" rel="noopener" class="wb-btn-sebi">${ICONS.doc} Official SID PDF</a>` : ''}
              ${nfo.amc_website ? `<a href="${esc(nfo.amc_website)}" target="_blank" rel="noopener" class="wb-btn-primary">Visit AMC Portal ${ICONS.ext}</a>` : ''}
            </div>
          </div>

          <div class="wb-hero-head">
            <div class="wb-hero-id">
              ${logoOrMonogram(nfo.amc || nfo.name, '', true)}
              <div>
                <h2 class="wb-hero-name">${esc(nfo.name)}</h2>
                <div class="wb-hero-sub">
                  <span>${esc(nfo.amc)}</span>
                  <span class="wb-seg-tag ${stCls}">${esc(nfo.scheme_type || 'NFO')}</span>
                  <span>AMFI ID: ${esc(nfo.scheme_id)}</span>
                </div>
              </div>
            </div>
            <div class="wb-ret-badge ${isClosed ? 'loss' : 'gain'}">Status: ${esc(nfo.status || 'OPEN')}</div>
          </div>

          <div class="wb-stat-grid">
            <div class="wb-stat-cell">
              <div class="wb-stat-lbl">Launch &rarr; Closing Date</div>
              <div class="wb-stat-val">${esc(nfo.launch_date || 'TBA')} &rarr; ${esc(nfo.closure_date || 'TBA')}</div>
            </div>
            <div class="wb-stat-cell">
              <div class="wb-stat-lbl">Offer Price</div>
              <div class="wb-stat-val">${esc(nfo.offer_price || '₹10')}</div>
            </div>
            <div class="wb-stat-cell">
              <div class="wb-stat-lbl">Minimum Subscription</div>
              <div class="wb-stat-val" style="font-size:13.5px;">${esc(nfo.min_investment || 'Refer SID')}</div>
            </div>
            <div class="wb-stat-cell">
              <div class="wb-stat-lbl">AMFI Category</div>
              <div class="wb-stat-val" style="font-size:13.5px;">${esc(nfo.scheme_category || 'Mutual Fund')}</div>
            </div>
          </div>
        </div>

        <div class="wb-grid-layout">
          <div class="wb-main-col">
            <div class="wb-panel">
              <div class="wb-panel-head">
                <h2 class="wb-panel-title">Investment Objective &amp; Scheme Details</h2>
                <span class="wb-panel-sub">Official AMFI India Disclosure</span>
              </div>
              <div style="padding:18px;line-height:1.65;color:var(--wb-text);font-size:14px;">
                <p style="margin-top:0;">${esc(nfo.objective || 'Refer Scheme Information Document (SID) for complete investment mandate.')}</p>
                <div class="wb-table-scroll" style="margin-top:14px;">
                  <table class="wb-table">
                    <tbody>
                      <tr><td style="width:36%;"><strong>Mutual Fund / AMC</strong></td><td>${esc(nfo.amc)}</td></tr>
                      <tr><td><strong>Scheme Name</strong></td><td>${esc(nfo.name)}</td></tr>
                      <tr><td><strong>Scheme Type</strong></td><td>${esc(nfo.scheme_type || '—')}</td></tr>
                      <tr><td><strong>Scheme Category</strong></td><td>${esc(nfo.scheme_category || '—')}</td></tr>
                      <tr><td><strong>NFO Launch Date</strong></td><td>${esc(nfo.launch_date || 'TBA')}</td></tr>
                      <tr><td><strong>Earliest Closure Date</strong></td><td>${esc(nfo.earliest_closure || '—')}</td></tr>
                      <tr><td><strong>NFO Offer Closure Date</strong></td><td>${esc(nfo.closure_date || 'TBA')}</td></tr>
                      <tr><td><strong>Load / Exit Structure</strong></td><td>${esc(nfo.exit_load || 'Refer SID')}</td></tr>
                      <tr><td><strong>Minimum Subscription</strong></td><td>${esc(nfo.min_investment || 'Refer SID')}</td></tr>
                    </tbody>
                  </table>
                </div>
              </div>
            </div>
          </div>

          <div class="wb-side-col">
            <div class="wb-side-card">
              <div class="wb-side-head">
                <span>Official Documents</span>
                <span style="font-size:11px;color:var(--wb-cyan);">AMFI India</span>
              </div>
              <div style="padding:14px 16px;display:flex;flex-direction:column;gap:9px;">
                ${nfo.sid_url ? `<a href="${esc(nfo.sid_url)}" target="_blank" rel="noopener" class="wb-btn-primary" style="justify-content:center;">${ICONS.doc} Scheme Information Document (SID)</a>` : ''}
                <a href="${esc(nfo.amfi_url || 'https://www.amfiindia.com/new-fund-offer')}" target="_blank" rel="noopener" class="wb-btn-sebi" style="justify-content:center;">AMFI NFO Portal ${ICONS.ext}</a>
                ${nfo.amc_website ? `<a href="${esc(nfo.amc_website)}" target="_blank" rel="noopener" class="wb-btn-muted" style="justify-content:center;">Official AMC Website ${ICONS.ext}</a>` : ''}
              </div>
            </div>

            <div class="wb-side-card">
              <div class="wb-side-head"><span>Wisbees Investor Forum</span></div>
              <div style="padding:14px 16px;">
                <p style="margin:0 0 11px 0;font-size:12.5px;color:var(--wb-muted);line-height:1.45;">
                  Vote in the Wisbees community poll and discuss whether this NFO fits your mutual fund allocation.
                </p>
                <a href="${esc(nfo.topic_url || '/tag/nfo')}" class="wb-btn-dossier" style="width:100%;justify-content:center;">
                  ${nfo.topic_url ? 'Open NFO Topic &amp; Poll &rarr;' : 'Browse All NFO Discussions &rarr;'}
                </a>
              </div>
            </div>
          </div>
        </div>
      `;
    }

    function renderSebiVault(data) {
      const filings = (data.sebi_filings || []).filter(f => {
        if (state.sebiFilter !== 'all' && f.filing_type !== state.sebiFilter) return false;
        if (state.search) {
          const q = state.search.toLowerCase();
          const hay = [f.company, f.title, f.filing_type, f.date].join(' ').toLowerCase();
          if (!hay.includes(q)) return false;
        }
        return true;
      });

      const types = ['all', 'DRHP / UDRHP', 'RHP', 'Prospectus'];
      const pools = [...(data.upcoming_ipos || []), ...(data.closed_ipos || [])];

      return `
        <div class="wb-panel">
          <div class="wb-panel-head">
            <div class="wb-panel-title-wrap">
              <h2 class="wb-panel-title">SEBI Official Public Issue Filings Vault</h2>
              <span class="wb-count-chip">${filings.length}</span>
            </div>
            <div class="wb-btn-row">
              ${types.map(t => `
                <button class="wb-link-btn" style="${state.sebiFilter === t ? 'background:var(--wb-gold);color:#141618;border-color:var(--wb-gold);' : ''}" data-sebi-type="${esc(t)}">
                  ${t === 'all' ? 'All Filings' : esc(t)}
                </button>
              `).join('')}
            </div>
          </div>
          <div class="wb-table-scroll">
            <table class="wb-table">
              <thead>
                <tr>
                  <th>Filing Date</th>
                  <th>Issuer / Company</th>
                  <th>Document Type</th>
                  <th>Official SEBI PDFs &amp; Record</th>
                  <th>Wisbees Dossier</th>
                </tr>
              </thead>
              <tbody>
                ${filings.length ? filings.map(f => {
                  const key = (f.company || '').toLowerCase()
                    .replace(/\b(limited|ltd|india|industries)\b\.?/g, ' ')
                    .replace(/[^a-z0-9]+/g, ' ').trim();
                  const matchedDossier = key.length >= 4
                    ? pools.find(p => {
                        const pn = (p.name || '').toLowerCase().replace(/\b(limited|ltd|india)\b\.?/g, ' ').replace(/[^a-z0-9]+/g, ' ').trim();
                        return pn.length >= 4 && (pn === key || pn.includes(key) || key.includes(pn));
                      })
                    : null;
                  return `
                    <tr>
                      <td class="wb-nowrap">${esc(f.date || '—')}</td>
                      <td>
                        <div style="font-weight:700;color:#fff;">${esc(f.company)}</div>
                        <div style="font-size:11.5px;color:var(--wb-muted);">${esc(f.title)}</div>
                      </td>
                      <td><span class="wb-seg-tag ${f.filing_type === 'RHP' ? 'mainboard' : 'sme'}">${esc(f.filing_type)}</span></td>
                      <td>
                        <div class="wb-btn-row">
                          ${f.full_pdf_url ? `<a href="${esc(f.full_pdf_url)}" target="_blank" rel="noopener" class="wb-btn-primary">${ICONS.doc} Full PDF</a>` : ''}
                          ${f.abridged_pdf_url ? `<a href="${esc(f.abridged_pdf_url)}" target="_blank" rel="noopener" class="wb-btn-sebi">${ICONS.doc} Abridged</a>` : ''}
                          ${f.filing_url ? `<a href="${esc(f.filing_url)}" target="_blank" rel="noopener" class="wb-btn-muted">SEBI Page ${ICONS.ext}</a>` : ''}
                        </div>
                      </td>
                      <td>
                        ${matchedDossier
                          ? `<button class="wb-btn-dossier" data-dossier="${esc(matchedDossier.slug)}">Open Dossier &rarr;</button>`
                          : '<span style="color:var(--wb-dim);font-size:12px;">SEBI Only</span>'}
                      </td>
                    </tr>
                  `;
                }).join('') : `<tr><td colspan="5" class="wb-empty">No SEBI filings match your filter.</td></tr>`}
              </tbody>
            </table>
          </div>
        </div>
      `;
    }

    function renderFinancialsPanel(ipo) {
      const fins = Array.isArray(ipo.financials) ? ipo.financials : [];
      if (!fins.length) {
        return `
          <div class="wb-panel">
            <div class="wb-panel-head">
              <h2 class="wb-panel-title">${esc(ipo.name)} Financial Summary</h2>
              <span class="wb-panel-sub">Audited Financials (₹ Crores)</span>
            </div>
            <div class="wb-empty">
              Consolidated multi-year financial charts are populated from the SEBI DRHP / RHP dataset where available. Check the official SEBI / BSE Offer Document in the right panel for complete financial schedules.
            </div>
          </div>
        `;
      }

      const idx = Math.min(state.activeFinMetric, fins.length - 1);
      const active = fins[idx];
      const yearly = active.yearly || {};
      const years = Object.keys(yearly).sort();
      const vals = years.map(y => Number(yearly[y]));

      const allPos = vals.every(v => v >= 0);
      const allNeg = vals.every(v => v <= 0);
      const isMixed = !allPos && !allNeg;
      const maxAbs = Math.max(1, ...vals.map(v => Math.abs(v)));

      let growthStr = '';
      if (years.length >= 2) {
        const prev = vals[years.length - 2];
        const curr = vals[years.length - 1];
        if (prev && !isNaN(prev) && !isNaN(curr)) {
          const pct = ((curr - prev) / Math.abs(prev)) * 100;
          const sign = pct >= 0 ? '+' : '';
          growthStr = `FY${years[years.length - 2].slice(-2)}&rarr;FY${years[years.length - 1].slice(-2)}: <strong style="color:${pct >= 0 ? 'var(--wb-emerald)' : 'var(--wb-coral)'}">${sign}${pct.toFixed(1)}%</strong>`;
        }
      }

      const barsHtml = years.map((yr, i) => {
        const val = vals[i];
        const isNeg = val < 0;
        if (isMixed) {
          const halfH = Math.max(6, Math.round((Math.abs(val) / maxAbs) * 66));
          return `
            <div class="wb-bar-col">
              <div style="flex:1;width:100%;display:flex;flex-direction:column;justify-content:flex-end;align-items:center;border-bottom:2px solid var(--wb-border-strong);">
                ${!isNeg ? `<div class="wb-bar-val">${esc(fmtCrore(val))}</div><div class="wb-bar-pos" style="height:${halfH}px;"></div>` : ''}
              </div>
              <div style="flex:1;width:100%;display:flex;flex-direction:column;justify-content:flex-start;align-items:center;">
                ${isNeg ? `<div class="wb-bar-neg" style="height:${halfH}px;"></div><div class="wb-bar-val neg">${esc(fmtCrore(val))}</div>` : ''}
              </div>
              <div class="wb-bar-year">FY ${esc(yr)}</div>
            </div>
          `;
        }
        const pctHeight = Math.max(8, Math.round((Math.abs(val) / maxAbs) * 140));
        if (allNeg || isNeg) {
          return `
            <div class="wb-bar-col">
              <div class="wb-bar-area" style="justify-content:flex-start;border-top:2px solid var(--wb-border-strong);padding-top:0;">
                <div class="wb-bar-neg" style="height:${pctHeight}px;"></div>
                <div class="wb-bar-val neg">${esc(fmtCrore(val))}</div>
              </div>
              <div class="wb-bar-year">FY ${esc(yr)}</div>
            </div>
          `;
        }
        return `
          <div class="wb-bar-col">
            <div class="wb-bar-area" style="justify-content:flex-end;border-bottom:2px solid var(--wb-border-strong);padding-bottom:0;">
              <div class="wb-bar-val">${esc(fmtCrore(val))}</div>
              <div class="wb-bar-pos" style="height:${pctHeight}px;"></div>
            </div>
            <div class="wb-bar-year">FY ${esc(yr)}</div>
          </div>
        `;
      }).join('');

      return `
        <div class="wb-panel">
          <div class="wb-panel-head">
            <div>
              <h2 class="wb-panel-title">${esc(ipo.name)} Financials</h2>
              <div class="wb-panel-sub">Restated Consolidated Performance (All values in ₹ Cr)</div>
            </div>
            <div class="wb-fin-tabs">
              ${fins.map((f, i) => `
                <button class="wb-fin-tab ${i === idx ? 'active' : ''}" data-fin-idx="${i}">${esc(f.metric)}</button>
              `).join('')}
            </div>
          </div>
          <div class="wb-fin-canvas">
            <div class="wb-chart-box">
              <div class="wb-chart-meta">
                <span>Selected Metric: <strong style="color:#fff;">${esc(active.metric)} (₹ Cr)</strong></span>
                <span>${growthStr}</span>
              </div>
              <div class="wb-bars-stage">${barsHtml}</div>
            </div>

            <div class="wb-table-scroll" style="margin-top:14px;">
              <table class="wb-table">
                <thead>
                  <tr>
                    <th>Financial Metric (₹ Cr)</th>
                    ${years.map(y => `<th>FY ${esc(y)}</th>`).join('')}
                  </tr>
                </thead>
                <tbody>
                  ${fins.map(f => `
                    <tr>
                      <td><strong>${esc(f.metric)}</strong></td>
                      ${years.map(y => {
                        const v = (f.yearly || {})[y];
                        const cls = v < 0 ? 'color:var(--wb-coral)' : 'color:var(--wb-text)';
                        return `<td class="wb-nowrap" style="${cls};font-weight:700;">${esc(fmtCrore(v))}</td>`;
                      }).join('')}
                    </tr>
                  `).join('')}
                </tbody>
              </table>
            </div>
          </div>
        </div>
      `;
    }

    function renderRhpKpiPanel(ipo) {
      const kpi = ipo.kpi_metrics || {};
      const rev = kpi.revenue_cr || {};
      const eb = kpi.ebitda_cr || {};
      const pat = kpi.pat_cr || {};
      const roe = kpi.roe_pct || {};
      const roce = kpi.roce_pct || {};
      const de = kpi.debt_equity || {};

      const keySet = new Set([
        ...Object.keys(rev), ...Object.keys(eb), ...Object.keys(pat),
        ...Object.keys(roe), ...Object.keys(roce), ...Object.keys(de)
      ]);
      const colsAll = Array.from(keySet);
      if (!colsAll.length) return '';

      const fys = colsAll.filter(c => /^20\d{2}$/.test(c)).sort();
      const interims = colsAll.filter(c => !/^20\d{2}$/.test(c)).sort();
      const cols = [...fys, ...interims];
      const latestKey = fys.length ? fys[fys.length - 1] : cols[cols.length - 1];
      const latest = kpi.latest || {};

      const fmtPct = (v) => (v === null || v === undefined || isNaN(Number(v))) ? '—' : Number(v).toFixed(2) + '%';
      const fmtX = (v) => (v === null || v === undefined || isNaN(Number(v))) ? '—' : Number(v).toFixed(2) + 'x';
      const pick = (obj, field) => (latest[field] !== undefined && latest[field] !== null) ? latest[field] : obj[latestKey];

      const cards = [
        { label: 'Revenue', val: fmtCrore(pick(rev, 'revenue_cr')) },
        { label: 'EBITDA', val: fmtCrore(pick(eb, 'ebitda_cr')) },
        { label: 'PAT', val: fmtCrore(pick(pat, 'pat_cr')) },
        { label: 'ROE', val: fmtPct(pick(roe, 'roe_pct')) },
        { label: 'ROCE', val: fmtPct(pick(roce, 'roce_pct')) },
        { label: 'Debt / Equity', val: fmtX(pick(de, 'debt_equity')) }
      ];

      const kpiRows = [
        { label: 'Revenue from Operations (₹ Cr)', map: rev, fmt: fmtCrore },
        { label: 'EBITDA (₹ Cr)', map: eb, fmt: fmtCrore },
        { label: 'Profit After Tax / PAT (₹ Cr)', map: pat, fmt: fmtCrore },
        { label: 'Return on Equity / ROE (%)', map: roe, fmt: fmtPct },
        { label: 'Return on Capital Employed / ROCE (%)', map: roce, fmt: fmtPct },
        { label: 'Debt / Equity Ratio (x)', map: de, fmt: fmtX }
      ].filter(r => Object.keys(r.map).length > 0);

      return `
        <div class="wb-panel" id="wb-sec-rhp-kpi">
          <div class="wb-panel-head">
            <div>
              <h2 class="wb-panel-title">Key Performance Indicators (RHP Extracted)</h2>
              <div class="wb-panel-sub">Parsed from Red Herring Prospectus ${kpi.unit_detected ? `(Source reported in ${esc(kpi.unit_detected)}, normalized to ₹ Cr)` : '(Normalized to ₹ Cr)'}</div>
            </div>
            <span class="wb-count-chip">${esc(kpi.latest_fy || (/^20\d{2}$/.test(latestKey) ? 'FY ' + latestKey : latestKey))}</span>
          </div>
          <div style="padding:16px 18px;">
            <div class="wb-kpi-rhp-strip">
              ${cards.map(c => `
                <div class="wb-kpi-mini-card">
                  <div class="wb-kpi-mini-lbl">${esc(c.label)}</div>
                  <div class="wb-kpi-mini-val">${esc(c.val)}</div>
                </div>
              `).join('')}
            </div>
            <div class="wb-table-scroll">
              <table class="wb-table">
                <thead>
                  <tr>
                    <th>RHP KPI Metric</th>
                    ${cols.map(c => `<th>${/^20\d{2}$/.test(c) ? 'FY ' + esc(c) : esc(c)}</th>`).join('')}
                  </tr>
                </thead>
                <tbody>
                  ${kpiRows.map(r => `
                    <tr>
                      <td><strong>${esc(r.label)}</strong></td>
                      ${cols.map(c => {
                        const v = r.map[c];
                        const neg = (v !== null && v !== undefined && Number(v) < 0);
                        return `<td class="wb-nowrap" style="font-weight:700;color:${neg ? 'var(--wb-coral)' : 'var(--wb-text)'};">${esc(r.fmt(v))}</td>`;
                      }).join('')}
                    </tr>
                  `).join('')}
                </tbody>
              </table>
            </div>
          </div>
        </div>
      `;
    }

    function renderOfferStructurePanel(ipo) {
      const os = ipo.offer_structure || {};
      const qib = os.qib || {};
      const nii = os.nii || {};
      const ret = os.retail || {};
      if (!Object.keys(qib).length && !Object.keys(nii).length && !Object.keys(ret).length) return '';

      const cards = [
        { cls: 'is-qib', title: 'QIB (Qualified Institutional Buyers)', obj: qib },
        { cls: 'is-nii', title: 'NII (Non-Institutional Investors)', obj: nii },
        { cls: 'is-ret', title: 'Retail Individual Investors', obj: ret }
      ].filter(c => Object.keys(c.obj).length > 0);

      return `
        <div class="wb-panel" id="wb-sec-offer-struct">
          <div class="wb-panel-head">
            <h2 class="wb-panel-title">Offer Structure (QIB / NII / Retail Allocation)</h2>
            <span class="wb-panel-sub">Red Herring Prospectus Allocation Quotas</span>
          </div>
          <div class="wb-offer-struct-grid">
            ${cards.map(c => {
              const txt = c.obj.quota_text || (c.obj.shares ? `${c.obj.shares} Equity Shares` : 'As per SEBI RHP');
              return `
                <div class="wb-offer-struct-card ${c.cls}">
                  <div class="wb-offer-struct-title">${esc(c.title)}</div>
                  <div class="wb-offer-struct-val">${esc(txt)}</div>
                </div>
              `;
            }).join('')}
          </div>
        </div>
      `;
    }

    function renderDossier(ipo) {
      if (!ipo) {
        return `
          <div class="wb-back-bar">
            <button class="wb-back-btn" id="wb-back-overview">${ICONS.back} Back to Market Overview</button>
          </div>
          <div class="wb-panel"><div class="wb-empty">Requested IPO Dossier could not be located in the current dataset.</div></div>
        `;
      }

      const status = String(ipo.status || 'UPCOMING').toUpperCase();
      const statusCls = status === 'OPEN' ? 'open' : (status === 'UPCOMING' ? 'upcoming' : 'listed');
      const sebi = ipo.sebi || {};
      const subRates = Array.isArray(ipo.subscription_rates) ? ipo.subscription_rates : [];
      const strengths = Array.isArray(ipo.strengths) ? ipo.strengths : [];
      const risks = Array.isArray(ipo.risks) ? ipo.risks : [];
      const objectives = Array.isArray(ipo.objectives) ? ipo.objectives : [];
      const categories = Array.isArray(ipo.categories) ? ipo.categories : [];
      const about = ipo.about || {};
      const faqs = Array.isArray(ipo.faqs) ? ipo.faqs : [];

      const maxSub = Math.max(1, ...subRates.map(r => Number(r.rate || 0)));

      const sebiTypeLabel = String(sebi.filing_type || 'DRHP').replace(/\s*PDF$/i, '').trim() || 'DRHP';
      const rawSym = String(ipo.symbol || '').trim().toUpperCase();
      const upName = String(ipo.name || ipo.full_name || '').trim().toUpperCase();
      const cleanSymbol = (rawSym && !/(123|DUMMY|TEMPSYMBOL)/.test(rawSym) && !(rawSym.includes('TEMP') && !upName.includes('TEMP'))) ? rawSym : '';
      const rawIsin = String(ipo.isin || '').trim().toUpperCase();
      const cleanIsin = (rawIsin && !/(123|1111|TEMP|DUMMY)/.test(rawIsin) && /^INE[0-9A-Z]{8}\d$/.test(rawIsin)) ? rawIsin : '';
      const cleanRegistrar = String(ipo.registrar || 'TBA').replace(/^\d+\.\s*/, '').trim() || 'TBA';
      const bseHref = ipo.bse_url || (status === 'OPEN' ? 'https://www.bseindia.com/markets/publicissues/ipoissues?id=1&Type=P' : '');

      return `
        <div class="wb-back-bar">
          <button class="wb-back-btn" id="wb-back-overview">${ICONS.back} Back to Wisbees IPO Overview</button>
          <div style="font-size:12px;color:var(--wb-muted);">Source: <strong style="color:#fff;">${esc(ipo.source || 'BSE & SEBI Live Feed')}</strong></div>
        </div>

        <div class="wb-dossier-hero">
          <div class="wb-hero-top">
            <div class="wb-hero-id">
              ${logoOrMonogram(ipo.name, ipo.logo_url, true)}
              <div>
                <h2 class="wb-hero-title">${esc(ipo.full_name || ipo.name)}</h2>
                <div class="wb-hero-badges">
                  <span class="wb-status-pill ${statusCls}">${esc(status)}</span>
                  <span class="wb-seg-tag ${String(ipo.type || 'Mainboard').toLowerCase()}">${esc(ipo.type || 'Mainboard')}</span>
                  ${ipo.is_book_building ? '<span class="wb-tag-pill bb">Book Building</span>' : ''}
                  ${cleanSymbol ? `<span class="wb-tag-pill">Symbol: ${esc(cleanSymbol)}</span>` : ''}
                  ${cleanIsin ? `<span class="wb-tag-pill">ISIN: ${esc(cleanIsin)}</span>` : ''}
                  ${ipo.bse_scrip_code ? `<span class="wb-tag-pill">BSE: ${esc(ipo.bse_scrip_code)}</span>` : ''}
                </div>
              </div>
            </div>

            <div class="wb-hero-actions">
              ${sebi.full_pdf_url ? `<a href="${esc(sebi.full_pdf_url)}" target="_blank" rel="noopener" class="wb-btn-primary">${ICONS.doc} SEBI Full ${esc(sebiTypeLabel)} PDF</a>` : ''}
              ${ipo.prospectus_zip_url ? `<a href="${esc(ipo.prospectus_zip_url)}" target="_blank" rel="noopener" class="wb-btn-sebi">${ICONS.doc} RHP / GID (.zip)</a>` : ''}
              ${sebi.abridged_pdf_url ? `<a href="${esc(sebi.abridged_pdf_url)}" target="_blank" rel="noopener" class="wb-btn-sebi">${ICONS.doc} Abridged Prospectus</a>` : ''}
              ${sebi.filing_url ? `<a href="${esc(sebi.filing_url)}" target="_blank" rel="noopener" class="wb-btn-muted">SEBI Filing ${ICONS.ext}</a>` : ''}
              ${bseHref ? `<a href="${esc(bseHref)}" target="_blank" rel="noopener" class="wb-btn-primary">${status === 'OPEN' ? 'Apply on BSE' : 'Apply / View on BSE'} ${ICONS.ext}</a>` : ''}
              ${ipo.rta_link ? `<a href="${esc(ipo.rta_link)}" target="_blank" rel="noopener" class="wb-btn-dossier">Allotment Status ${ICONS.ext}</a>` : ''}
              ${ipo.topic_url ? `<a href="${esc(ipo.topic_url)}" class="wb-btn-muted">Forum &amp; Poll &rarr;</a>` : ''}
            </div>
          </div>
          ${ipo.banner_text ? `<div style="margin-top:12px;font-size:12.5px;color:var(--wb-gold);">Status Note: ${esc(ipo.banner_text)}</div>` : ''}
        </div>

        <div class="wb-grid-layout">
          <div class="wb-main-col">
            <!-- 1. Issue Specifications -->
            <div class="wb-panel">
              <div class="wb-panel-head">
                <h2 class="wb-panel-title">IPO Details &amp; Offer Parameters</h2>
                <span class="wb-panel-sub">${esc(ipo.issue_type || 'Public Issue')}</span>
              </div>
              <div class="wb-specs-grid">
                <div class="wb-spec-cell">
                  <div class="wb-spec-label">Minimum Investment</div>
                  <div class="wb-spec-val">${esc(ipo.min_investment || 'To be announced')}</div>
                </div>
                <div class="wb-spec-cell">
                  <div class="wb-spec-label">Price Band</div>
                  <div class="wb-spec-val">${esc(ipo.price || 'To be announced')}</div>
                </div>
                <div class="wb-spec-cell">
                  <div class="wb-spec-label">Lot Size</div>
                  <div class="wb-spec-val">${esc(ipo.lot_size || 'TBA')}</div>
                </div>
                <div class="wb-spec-cell">
                  <div class="wb-spec-label">Issue Size</div>
                  <div class="wb-spec-val">${esc(ipo.issue_size || ipo.size || 'To be announced')}</div>
                </div>
                ${ipo.issue_size_shares ? `
                  <div class="wb-spec-cell">
                    <div class="wb-spec-label">Issue Size (No. of Shares)</div>
                    <div class="wb-spec-val">${esc(ipo.issue_size_shares)}</div>
                  </div>
                ` : ''}
                ${ipo.issue_period ? `
                  <div class="wb-spec-cell">
                    <div class="wb-spec-label">Issue Period</div>
                    <div class="wb-spec-val" style="font-size:13px;">${esc(ipo.issue_period)}</div>
                  </div>
                ` : ''}
                ${ipo.min_bid_qty ? `
                  <div class="wb-spec-cell">
                    <div class="wb-spec-label">Minimum Bid Quantity</div>
                    <div class="wb-spec-val">${esc(ipo.min_bid_qty)} Shares</div>
                  </div>
                ` : ''}
                ${ipo.max_bid_qib ? `
                  <div class="wb-spec-cell">
                    <div class="wb-spec-label">Max Bid Quantity (QIB)</div>
                    <div class="wb-spec-val">${esc(ipo.max_bid_qib)}</div>
                  </div>
                ` : ''}
                ${ipo.max_bid_nii ? `
                  <div class="wb-spec-cell">
                    <div class="wb-spec-label">Max Bid Quantity (NII)</div>
                    <div class="wb-spec-val">${esc(ipo.max_bid_nii)}</div>
                  </div>
                ` : ''}
                <div class="wb-spec-cell">
                  <div class="wb-spec-label">Face Value</div>
                  <div class="wb-spec-val">${esc(ipo.face_value || '—')}</div>
                </div>
                <div class="wb-spec-cell">
                  <div class="wb-spec-label">Listing Exchanges</div>
                  <div class="wb-spec-val">${(ipo.listed_on && ipo.listed_on.length) ? esc(ipo.listed_on.join(', ')) : 'BSE / NSE'}</div>
                </div>
                <div class="wb-spec-cell">
                  <div class="wb-spec-label">Registrar</div>
                  <div class="wb-spec-val" style="font-size:13px;">${esc(cleanRegistrar)}</div>
                </div>
                <div class="wb-spec-cell">
                  <div class="wb-spec-label">Listing Return</div>
                  <div class="wb-spec-val" style="color:${ipo.listing_return > 0 ? 'var(--wb-emerald)' : (ipo.listing_return < 0 ? 'var(--wb-coral)' : '#fff')}">
                    ${ipo.listing_return !== null && ipo.listing_return !== undefined
                      ? `${ipo.listing_return >= 0 ? '+' : ''}${Number(ipo.listing_return).toFixed(2)}% (${esc(ipo.listing_price || '')})`
                      : esc(ipo.listing_price && ipo.listing_price !== '—' ? ipo.listing_price : 'Pending Listing')}
                  </div>
                </div>
              </div>
            </div>

            <!-- 2. Subscription Demand -->
            <div class="wb-panel">
              <div class="wb-panel-head">
                <h2 class="wb-panel-title">Subscription Rate</h2>
                ${ipo.subscription_total !== null && ipo.subscription_total !== undefined
                  ? `<span class="wb-count-chip" style="color:var(--wb-emerald);">Total ${Number(ipo.subscription_total).toFixed(2)}x</span>`
                  : `<span class="wb-panel-sub">${status === 'UPCOMING' ? 'Awaiting Issue Opening' : 'Exchange Demand'}</span>`}
              </div>
              ${subRates.length ? `
                <div class="wb-sub-body">
                  ${subRates.map(r => {
                    const pct = Math.min(100, Math.max(4, Math.round((Number(r.rate || 0) / maxSub) * 100)));
                    return `
                      <div class="wb-sub-row">
                        <div class="wb-sub-name">${esc(r.category_name || r.category)}</div>
                        <div class="wb-sub-bar-track"><div class="wb-sub-bar-fill" style="width:${pct}%;"></div></div>
                        <div class="wb-sub-val">${Number(r.rate || 0).toFixed(2)}x</div>
                      </div>
                    `;
                  }).join('')}
                </div>
              ` : ipo.demand ? `
                <div style="padding:16px 18px;font-size:13.5px;color:#cfd6de;">
                  <strong style="color:var(--wb-emerald);">BSE Live Bid Demand:</strong> ${esc(ipo.demand)}
                </div>
              ` : `
                <div class="wb-empty">Subscription data will populate once bidding opens on BSE and NSE.</div>
              `}
            </div>

            <!-- 3. Issue Schedule -->
            <div class="wb-panel">
              <div class="wb-panel-head">
                <h2 class="wb-panel-title">IPO Schedule &amp; Key Dates</h2>
                <span class="wb-panel-sub">T+3 Exchange Settlement Timeline</span>
              </div>
              <div class="wb-timeline">
                <div class="wb-step-node">
                  <div class="wb-step-kicker">1. Issue Open</div>
                  <div class="wb-step-date">${esc(ipo.open || 'To be announced')}</div>
                </div>
                <div class="wb-step-node">
                  <div class="wb-step-kicker">2. Issue Close</div>
                  <div class="wb-step-date">${esc(ipo.close || 'To be announced')}</div>
                </div>
                <div class="wb-step-node">
                  <div class="wb-step-kicker">3. Allotment</div>
                  <div class="wb-step-date">${esc(ipo.allotment || 'To be announced')}</div>
                </div>
                <div class="wb-step-node" style="border-top-color:var(--wb-emerald);">
                  <div class="wb-step-kicker">4. Listing Date</div>
                  <div class="wb-step-date">${esc(ipo.listing || 'To be announced')}</div>
                </div>
              </div>
            </div>

            <!-- 4. Company Financials -->
            ${renderFinancialsPanel(ipo)}

            <!-- 4B. RHP Key Performance Indicators -->
            ${renderRhpKpiPanel(ipo)}

            <!-- 5. Strengths & Risks -->
            ${(strengths.length || risks.length) ? `
              <div class="wb-panel">
                <div class="wb-panel-head">
                  <h2 class="wb-panel-title">Strengths &amp; Risks</h2>
                  <div class="wb-fin-tabs">
                    <button class="wb-fin-tab ${state.activeStrengthTab === 'strengths' ? 'active' : ''}" data-sr-tab="strengths">Strengths (${strengths.length})</button>
                    <button class="wb-fin-tab ${state.activeStrengthTab === 'risks' ? 'active' : ''}" style="${state.activeStrengthTab === 'risks' ? 'background:var(--wb-coral);border-color:var(--wb-coral);color:#fff;' : ''}" data-sr-tab="risks">Risks (${risks.length})</button>
                  </div>
                </div>
                <ul class="wb-sr-list">
                  ${(state.activeStrengthTab === 'strengths' ? strengths : risks).map(txt => `
                    <li class="wb-sr-item">
                      <span class="wb-sr-icon ${state.activeStrengthTab === 'strengths' ? 'pro' : 'risk'}">
                        ${state.activeStrengthTab === 'strengths' ? ICONS.pro : ICONS.risk}
                      </span>
                      <span>${esc(txt)}</span>
                    </li>
                  `).join('')}
                </ul>
              </div>
            ` : ''}

            <!-- 6. Objects of the Issue -->
            ${objectives.length ? `
              <div class="wb-panel">
                <div class="wb-panel-head">
                  <h2 class="wb-panel-title">Objects of the Issue Proceeds</h2>
                  <span class="wb-panel-sub">Proposed Capital Utilization</span>
                </div>
                <div class="wb-table-scroll">
                  <table class="wb-table">
                    <thead>
                      <tr>
                        <th>Particulars</th>
                        <th style="text-align:right;">Estimated Amount (₹ Cr)</th>
                      </tr>
                    </thead>
                    <tbody>
                      ${objectives.map(o => `
                        <tr>
                          <td>${esc(o.item)}</td>
                          <td class="wb-nowrap" style="text-align:right;font-weight:700;color:var(--wb-gold);">${esc(o.amount_cr === '[.]' ? 'Pending RHP' : o.amount_cr)}</td>
                        </tr>
                      `).join('')}
                    </tbody>
                  </table>
                </div>
              </div>
            ` : ''}

            <!-- 6B. Offer Structure (QIB / NII / Retail) -->
            ${renderOfferStructurePanel(ipo)}

            <!-- 7. About Company & Contacts -->
            <div class="wb-panel">
              <div class="wb-panel-head">
                <h2 class="wb-panel-title">About ${esc(ipo.full_name || ipo.name)}</h2>
                <div style="font-size:12px;color:var(--wb-muted);">
                  ${about.founded ? `Founded <strong style="color:#fff;">${esc(about.founded)}</strong>` : ''}
                  ${about.founded && about.managing_director ? ' &middot; ' : ''}
                  ${about.managing_director ? `MD: <strong style="color:#fff;">${esc(about.managing_director)}</strong>` : ''}
                </div>
              </div>
              <div style="padding:16px 18px;font-size:13.5px;line-height:1.65;color:#cfd6de;">
                ${esc(about.summary || `${ipo.name} public offering details sourced live from BSE India and SEBI filing records.`)}
                ${ipo.lead_managers ? `<div style="margin-top:12px;padding-top:12px;border-top:1px solid var(--wb-border);"><strong style="color:var(--wb-gold);">Book Running Lead Managers:</strong> ${esc(ipo.lead_managers)}</div>` : ''}
              </div>
              ${(Object.keys(ipo.company_contact || {}).length || Object.keys(ipo.registrar_contact || {}).length) ? `
                <div class="wb-contact-grid" style="border-top:1px solid var(--wb-border);">
                  <div class="wb-contact-card">
                    <h4>Company Contact Details</h4>
                    ${Object.entries(ipo.company_contact || {}).map(([k, v]) => `
                      <div class="wb-contact-row"><strong>${esc(k)}:</strong> ${esc(v)}</div>
                    `).join('') || '<div class="wb-contact-row">Refer Offer Document</div>'}
                  </div>
                  <div class="wb-contact-card">
                    <h4>Registrar Contact Details</h4>
                    ${Object.entries(ipo.registrar_contact || {}).map(([k, v]) => `
                      <div class="wb-contact-row"><strong>${esc(k)}:</strong> ${esc(v)}</div>
                    `).join('') || '<div class="wb-contact-row">Refer BSE / RTA Portal</div>'}
                  </div>
                </div>
              ` : ''}
            </div>

            <!-- 8. Company FAQs -->
            ${faqs.length ? `
              <div class="wb-panel">
                <div class="wb-panel-head">
                  <h2 class="wb-panel-title">${esc(ipo.name)} IPO FAQs</h2>
                  <span class="wb-count-chip">${faqs.length}</span>
                </div>
                <div class="wb-guide-body">
                  ${faqs.map((f, idx) => `
                    <div class="wb-acc-item ${state.faqOpenIdx[idx] ? 'open' : ''}">
                      <button class="wb-acc-trigger" data-faq-idx="${idx}">
                        <span>${esc(f.question)}</span>
                        ${ICONS.chevron}
                      </button>
                      <div class="wb-acc-panel" style="padding-left:16px;">${esc(f.answer)}</div>
                    </div>
                  `).join('')}
                </div>
              </div>
            ` : ''}
          </div>

          <!-- Dossier Sticky Sidebar -->
          <div class="wb-side-col">
            <!-- SEBI Document Vault Box -->
            <div class="wb-side-card">
              <div class="wb-side-head">
                <span>Official Offer Documents</span>
                <span style="font-size:11px;color:var(--wb-cyan);">SEBI / BSE</span>
              </div>
              <div style="padding:14px 16px;display:flex;flex-direction:column;gap:9px;">
                ${sebi.full_pdf_url ? `<a href="${esc(sebi.full_pdf_url)}" target="_blank" rel="noopener" class="wb-btn-primary" style="justify-content:center;">${ICONS.doc} Download Full ${esc(sebiTypeLabel)} PDF</a>` : ''}
                ${ipo.prospectus_zip_url ? `<a href="${esc(ipo.prospectus_zip_url)}" target="_blank" rel="noopener" class="wb-btn-sebi" style="justify-content:center;">${ICONS.doc} Download RHP / GID (.zip)</a>` : ''}
                ${sebi.abridged_pdf_url ? `<a href="${esc(sebi.abridged_pdf_url)}" target="_blank" rel="noopener" class="wb-btn-sebi" style="justify-content:center;">${ICONS.doc} Abridged Prospectus PDF</a>` : ''}
                ${sebi.filing_url ? `<a href="${esc(sebi.filing_url)}" target="_blank" rel="noopener" class="wb-btn-muted" style="justify-content:center;">SEBI Official Filing Page ${ICONS.ext}</a>` : ''}
                ${ipo.prospectus_url && ipo.prospectus_url !== sebi.full_pdf_url ? `<a href="${esc(ipo.prospectus_url)}" target="_blank" rel="noopener" class="wb-btn-sebi" style="justify-content:center;">${ICONS.doc} BSE Prospectus / Notice</a>` : ''}
                ${ipo.addendum_url ? `<a href="${esc(ipo.addendum_url)}" target="_blank" rel="noopener" class="wb-btn-sebi" style="justify-content:center;">${ICONS.doc} BSE Addendum Notice</a>` : ''}
                ${ipo.corrigendum_url ? `<a href="${esc(ipo.corrigendum_url)}" target="_blank" rel="noopener" class="wb-btn-sebi" style="justify-content:center;">${ICONS.doc} BSE Corrigendum Notice</a>` : ''}
                ${ipo.app_form_url ? `<a href="${esc(ipo.app_form_url)}" target="_blank" rel="noopener" class="wb-btn-muted" style="justify-content:center;">BSE Application Form ${ICONS.ext}</a>` : ''}
                ${!sebi.full_pdf_url && !sebi.filing_url && !ipo.prospectus_url && !ipo.prospectus_zip_url && !ipo.addendum_url && !ipo.corrigendum_url ? `<div style="font-size:12.5px;color:var(--wb-muted);">Offer document will link here once published by SEBI.</div>` : ''}
                ${sebi.filing_date ? `<div style="font-size:11.5px;color:var(--wb-dim);text-align:center;">SEBI Filing Date: ${esc(sebi.filing_date)}</div>` : ''}
              </div>
            </div>

            <!-- Investor Categories Box -->
            <div class="wb-side-card">
              <div class="wb-side-head"><span>Investor Categories</span></div>
              <div style="padding:12px 15px;display:flex;flex-direction:column;gap:9px;">
                ${categories.length ? categories.map(c => `
                  <div style="background:var(--wb-surface-inset);border:1px solid var(--wb-border);border-radius:8px;padding:10px 12px;">
                    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:4px;">
                      <strong style="font-size:12.5px;color:var(--wb-gold);">${esc(c.label || c.code)}</strong>
                      ${c.discount ? `<span class="wb-tag-pill fin">₹${c.discount} Discount</span>` : ''}
                    </div>
                    <div style="font-size:12px;color:#cfd6de;">${esc(c.sub_text || '')}</div>
                    ${c.lot_size ? `<div style="font-size:11px;color:var(--wb-dim);margin-top:4px;">Lot: ${c.lot_size} &middot; Min Qty: ${c.min_bid_qty || c.lot_size}</div>` : ''}
                  </div>
                `).join('') : `
                  <div style="font-size:12.5px;color:var(--wb-muted);line-height:1.5;">
                    Standard SEBI allocation categories (Retail ≤ ₹2L, sNII ₹2L–₹10L, bNII > ₹10L, QIB) apply when bidding opens.
                  </div>
                `}
              </div>
            </div>

            <!-- Wisbees Forum Poll Box -->
            <div class="wb-side-card">
              <div class="wb-side-head"><span>Wisbees Investor Forum</span></div>
              <div style="padding:14px 16px;">
                <p style="margin:0 0 11px 0;font-size:12.5px;color:var(--wb-muted);line-height:1.45;">
                  ${ipo.topic_url
                    ? `Vote in the community sentiment poll and share your thesis on ${esc(ipo.name)}.`
                    : 'Join primary market discussions on IPO &amp; NFO inside Wisbees.'}
                </p>
                <a href="${esc(ipo.topic_url || '/c/ipo-nfo/5')}" class="wb-btn-dossier" style="width:100%;justify-content:center;">
                  ${ipo.topic_url ? 'Open Topic &amp; Community Poll &rarr;' : 'Browse IPO &amp; NFO Topics &rarr;'}
                </a>
              </div>
            </div>
          </div>
        </div>
      `;
    }

    function bindEvents(root) {
      root.querySelectorAll('.wb-logo-img').forEach(img => {
        const showLogo = () => {
          if (img.naturalWidth > 0 && img.parentNode) {
            img.parentNode.style.display = 'flex';
            if (img.parentNode.nextElementSibling) {
              img.parentNode.nextElementSibling.style.display = 'none';
            }
          }
        };
        if (img.complete) {
          showLogo();
        } else {
          img.addEventListener('load', showLogo);
        }
      });

      root.querySelectorAll('[data-mode]').forEach(btn => {
        btn.addEventListener('click', e => {
          e.preventDefault();
          setMode(btn.getAttribute('data-mode'));
        });
      });

      root.querySelectorAll('[data-seg]').forEach(btn => {
        btn.addEventListener('click', () => {
          state.segment = btn.getAttribute('data-seg');
          state.showAllClosed = false;
          renderRoot();
        });
      });

      const bbToggleBtn = root.querySelector('#wb-bb-toggle');
      if (bbToggleBtn) {
        bbToggleBtn.addEventListener('click', () => {
          state.onlyBookBuilding = !state.onlyBookBuilding;
          state.showAllClosed = false;
          if (state.mode !== 'overview') {
            setMode('overview');
          } else {
            renderRoot();
          }
        });
      }

      const searchInput = root.querySelector('#wb-search-field');
      if (searchInput) {
        searchInput.addEventListener('input', e => {
          state.search = e.target.value || '';
          state.showAllClosed = false;
          const caret = e.target.selectionStart;
          renderRoot();
          const newInput = document.getElementById('wb-search-field');
          if (newInput) {
            newInput.focus();
            try { newInput.setSelectionRange(caret, caret); } catch (_) {}
          }
        });
      }

      root.querySelectorAll('[data-dossier]').forEach(el => {
        el.addEventListener('click', () => openDossier(el.getAttribute('data-dossier')));
      });

      root.querySelectorAll('[data-nfo]').forEach(el => {
        el.addEventListener('click', () => openNfoDossier(el.getAttribute('data-nfo')));
      });

      root.querySelectorAll('[data-nfo-filter]').forEach(btn => {
        btn.addEventListener('click', () => {
          state.nfoFilter = btn.getAttribute('data-nfo-filter') || 'all';
          renderRoot();
        });
      });

      const backNfoBtn = root.querySelector('#wb-back-nfo');
      if (backNfoBtn) {
        backNfoBtn.addEventListener('click', () => setMode('nfo'));
      }

      root.querySelectorAll('[data-jump]').forEach(el => {
        el.addEventListener('click', () => {
          const sel = el.getAttribute('data-jump');
          const target = root.querySelector(sel);
          if (target) target.scrollIntoView({ behavior: 'smooth', block: 'start' });
        });
      });

      root.querySelectorAll('[data-status]').forEach(el => {
        el.addEventListener('click', e => {
          e.preventDefault();
          const st = el.getAttribute('data-status') || 'all';
          const isKpi = el.classList.contains('wb-kpi-card');
          if (isKpi && state.statusFilter === st && st !== 'all') {
            setStatusFilter('all');
          } else {
            setStatusFilter(st);
          }
        });
      });

      const upBtn = root.querySelector('#wb-toggle-upcoming');
      if (upBtn) {
        upBtn.addEventListener('click', () => {
          state.showAllUpcoming = !state.showAllUpcoming;
          renderRoot();
        });
      }

      const closedBtn = root.querySelector('#wb-more-closed');
      if (closedBtn) {
        closedBtn.addEventListener('click', () => {
          const cur = Number(closedBtn.getAttribute('data-cur') || state.closedLimit) || 25;
          state.closedLimit = Math.max(state.closedLimit, cur) + 50;
          renderRoot();
        });
      }

      const allClosedBtn = root.querySelector('#wb-all-closed');
      if (allClosedBtn) {
        allClosedBtn.addEventListener('click', () => {
          state.showAllClosed = !state.showAllClosed;
          renderRoot();
        });
      }

      root.querySelectorAll('[data-sebi-type]').forEach(btn => {
        btn.addEventListener('click', () => {
          state.sebiFilter = btn.getAttribute('data-sebi-type');
          renderRoot();
        });
      });

      const backBtn = root.querySelector('#wb-back-overview');
      if (backBtn) {
        backBtn.addEventListener('click', () => setMode('overview'));
      }

      root.querySelectorAll('[data-fin-idx]').forEach(btn => {
        btn.addEventListener('click', () => {
          state.activeFinMetric = Number(btn.getAttribute('data-fin-idx')) || 0;
          renderRoot();
        });
      });

      root.querySelectorAll('[data-sr-tab]').forEach(btn => {
        btn.addEventListener('click', () => {
          state.activeStrengthTab = btn.getAttribute('data-sr-tab');
          renderRoot();
        });
      });

      root.querySelectorAll('[data-about-idx]').forEach(btn => {
        btn.addEventListener('click', () => {
          const i = btn.getAttribute('data-about-idx');
          state.aboutOpenIdx[i] = !state.aboutOpenIdx[i];
          renderRoot();
        });
      });

      root.querySelectorAll('[data-faq-idx]').forEach(btn => {
        btn.addEventListener('click', () => {
          const i = btn.getAttribute('data-faq-idx');
          state.faqOpenIdx[i] = !state.faqOpenIdx[i];
          renderRoot();
        });
      });
    }

    function renderRoot() {
      const root = document.getElementById('wisbees-ipo-terminal');
      if (!root || !state.data) return;

      let bodyHtml = '';
      if (state.mode === 'dossier') {
        bodyHtml = renderDossier(findIpoBySlug(state.dossierSlug));
      } else if (state.mode === 'nfo_dossier') {
        bodyHtml = renderNfoDossier(findNfoByKey(state.nfoDetailId));
      } else if (state.mode === 'nfo') {
        bodyHtml = renderNfoTracker(state.data);
      } else if (state.mode === 'sebi') {
        bodyHtml = renderSebiVault(state.data);
      } else if (state.mode === 'about') {
        bodyHtml = renderAboutGuideSection();
      } else {
        bodyHtml = renderOverview(state.data);
      }

      root.innerHTML = renderMasthead(state.data) + bodyHtml;
      bindEvents(root);
    }

    function mountContainer() {
      const mountPoint = document.querySelector('.category-heading') ||
                         document.querySelector('.list-controls') ||
                         document.querySelector('#list-area') ||
                         document.querySelector('#main-outlet');
      if (!mountPoint) return;

      let root = document.getElementById('wisbees-ipo-terminal');
      if (!root) {
        root = document.createElement('div');
        root.id = 'wisbees-ipo-terminal';
        root.className = 'wb-ipo-shell';
        if (mountPoint.id === 'main-outlet') {
          mountPoint.insertBefore(root, mountPoint.firstChild);
        } else {
          mountPoint.parentNode.insertBefore(root, mountPoint);
        }
        syncFromHash();
        renderRoot();
      }
    }

    function isDashboardRoute() {
      const path = window.location.pathname;
      return path === '/ipo' || (path.includes('/c/ipo-nfo') && !path.includes('closed-past-ipos'));
    }

    function getTagStripRoute() {
      const path = window.location.pathname || '';
      if (/^\/tag\/open-ipo(\/|$)/.test(path)) return 'open';
      if (/^\/tag\/upcoming-ipo(\/|$)/.test(path)) return 'upcoming';
      if (/^\/tag\/closed-ipo(\/|$)/.test(path) || path.includes('closed-past-ipos')) return 'closed';
      if (/^\/tag\/ipo(\/|$)/.test(path)) return 'all';
      if (/^\/tag\/open-nfo(\/|$)/.test(path)) return 'nfo_open';
      if (/^\/tag\/closed-nfo(\/|$)/.test(path)) return 'nfo_closed';
      if (/^\/tag\/nfo(\/|$)/.test(path)) return 'nfo_all';
      return null;
    }

    function mountTagFilterStrip() {
      const activeKey = getTagStripRoute();
      if (!activeKey || !state.data) return;
      const mountPoint = document.querySelector('.list-controls') ||
                         document.querySelector('#list-area') ||
                         document.querySelector('#main-outlet');
      if (!mountPoint) return;

      let strip = document.getElementById('wisbees-ipo-filter-strip');
      if (strip && strip.getAttribute('data-route-key') === activeKey) return;
      if (!strip) {
        strip = document.createElement('div');
        strip.id = 'wisbees-ipo-filter-strip';
        strip.className = 'wb-ipo-shell wb-tag-strip-wrap';
        strip.style.margin = '10px auto 14px auto';
        if (mountPoint.id === 'main-outlet') {
          mountPoint.insertBefore(strip, mountPoint.firstChild);
        } else {
          mountPoint.parentNode.insertBefore(strip, mountPoint);
        }
      }
      strip.setAttribute('data-route-key', activeKey);

      const s = state.data.stats || {};
      const tagUrls = state.data.tag_urls || {};

      if (activeKey.startsWith('nfo_')) {
        const nfoList = state.data.nfos || [];
        const openNfoCnt = s.open_nfo_count != null ? s.open_nfo_count : nfoList.filter(x => x.status !== 'CLOSED').length;
        const closedNfoCnt = s.closed_nfo_count != null ? s.closed_nfo_count : nfoList.filter(x => x.status === 'CLOSED').length;
        const totalNfoCnt = s.total_nfo_count != null ? s.total_nfo_count : nfoList.length;

        strip.innerHTML = `
          <div class="wb-tag-strip-left">
            <span class="wb-tag-strip-title">AMFI NFO Filters</span>
            <a href="${esc(tagUrls.nfo_all || '/tag/nfo')}" class="wb-status-btn ${activeKey === 'nfo_all' ? 'active' : ''}">
              <span class="wb-status-dot all"></span>
              <span>All NFOs</span>
              <span class="wb-status-count">${esc(totalNfoCnt)}</span>
            </a>
            <a href="${esc(tagUrls.nfo_open || '/tag/open-nfo')}" class="wb-status-btn ${activeKey === 'nfo_open' ? 'active' : ''}">
              <span class="wb-status-dot open"></span>
              <span>Open NFOs</span>
              <span class="wb-status-count">${esc(openNfoCnt)}</span>
            </a>
            <a href="${esc(tagUrls.nfo_closed || '/tag/closed-nfo')}" class="wb-status-btn ${activeKey === 'nfo_closed' ? 'active' : ''}">
              <span class="wb-status-dot closed"></span>
              <span>Closed NFOs</span>
              <span class="wb-status-count">${esc(closedNfoCnt)}</span>
            </a>
          </div>
          <a href="/c/ipo-nfo/5#wb-view--nfo" class="wb-btn-dossier">Open Live NFO Terminal &rarr;</a>
        `;
        return;
      }

      const openCnt = s.open_count != null ? s.open_count : (state.data.open_ipos || []).length;
      const upCnt = s.upcoming_count != null ? s.upcoming_count : (state.data.upcoming_ipos || []).length;
      const closedCnt = s.closed_count != null ? s.closed_count : (state.data.closed_ipos || []).length;
      const totalCnt = openCnt + upCnt + closedCnt;

      const termHref = activeKey === 'all' ? '/c/ipo-nfo/5' : `/c/ipo-nfo/5#wb-status--${activeKey}`;
      const termLabel = activeKey === 'open'
        ? 'Open Live BSE Terminal &rarr;'
        : (activeKey === 'upcoming'
          ? 'Open Upcoming Terminal &rarr;'
          : (activeKey === 'closed' ? 'Open Closed IPO Terminal &rarr;' : 'Open Full IPO Terminal &rarr;'));

      strip.innerHTML = `
        <div class="wb-tag-strip-left">
          <span class="wb-tag-strip-title">IPO Filters</span>
          <a href="${esc(tagUrls.all || '/tag/ipo')}" class="wb-status-btn ${activeKey === 'all' ? 'active' : ''}">
            <span class="wb-status-dot all"></span>
            <span>All IPOs</span>
            <span class="wb-status-count">${esc(totalCnt)}</span>
          </a>
          <a href="${esc(tagUrls.open || '/tag/open-ipo')}" class="wb-status-btn ${activeKey === 'open' ? 'active' : ''}">
            <span class="wb-status-dot open"></span>
            <span>Open IPOs</span>
            <span class="wb-status-count">${esc(openCnt)}</span>
          </a>
          <a href="${esc(tagUrls.upcoming || '/tag/upcoming-ipo')}" class="wb-status-btn ${activeKey === 'upcoming' ? 'active' : ''}">
            <span class="wb-status-dot upcoming"></span>
            <span>Upcoming IPOs</span>
            <span class="wb-status-count">${esc(upCnt)}</span>
          </a>
          <a href="${esc(tagUrls.closed || '/tag/closed-ipo')}" class="wb-status-btn ${activeKey === 'closed' ? 'active' : ''}">
            <span class="wb-status-dot closed"></span>
            <span>Closed IPOs</span>
            <span class="wb-status-count">${esc(closedCnt)}</span>
          </a>
        </div>
        <a href="${esc(termHref)}" class="wb-btn-dossier">${termLabel}</a>
      `;
    }

    function enhancePostApplyButtons() {
      document.querySelectorAll('.topic-body .cooked a').forEach(a => {
        if (a.classList.contains('wb-post-apply-cta')) return;
        const txt = (a.textContent || '').trim();
        const href = (a.getAttribute('href') || '').toLowerCase();
        if (/^apply\b/i.test(txt) && (href.includes('bseindia.com') || txt.toLowerCase().includes('amfi') || txt.toLowerCase().includes('nfo'))) {
          a.classList.add('wb-post-apply-cta');
          const p = a.parentElement;
          if (p && (p.tagName === 'DIV' || p.tagName === 'P')) {
            p.classList.add('wb-post-apply-wrap');
          }
        }
      });
    }

    function checkAndAttach() {
      enhancePostApplyButtons();
      const isIpo = isDashboardRoute();
      const tagStripRoute = !isIpo ? getTagStripRoute() : null;
      const existing = document.getElementById('wisbees-ipo-terminal');
      const existingStrip = document.getElementById('wisbees-ipo-filter-strip');
      const legacy = document.getElementById('groww-ipo-dash');
      if (legacy) legacy.remove();

      if (isIpo) {
        if (existingStrip) existingStrip.remove();
        if (!existing) {
          if (state.data) {
            mountContainer();
          } else if (!state.fetching) {
            state.fetching = true;
            fetch('/ipo_dashboard_data.json?v=' + Date.now(), { cache: 'no-store' })
              .then(resp => {
                if (!resp.ok) throw new Error('HTTP ' + resp.status);
                return resp.json();
              })
              .then(data => {
                state.data = data;
                state.fetching = false;
                if (isDashboardRoute()) {
                  mountContainer();
                } else if (getTagStripRoute()) {
                  mountTagFilterStrip();
                }
              })
              .catch(err => {
                state.fetching = false;
                console.error('Failed to load live IPO dashboard JSON:', err);
              });
          }
        }
      } else if (tagStripRoute) {
        if (existing) existing.remove();
        if (state.data) {
          mountTagFilterStrip();
        } else if (!state.fetching) {
          state.fetching = true;
          fetch('/ipo_dashboard_data.json?v=' + Date.now(), { cache: 'no-store' })
            .then(resp => {
              if (!resp.ok) throw new Error('HTTP ' + resp.status);
              return resp.json();
            })
            .then(data => {
              state.data = data;
              state.fetching = false;
              if (getTagStripRoute()) {
                mountTagFilterStrip();
              } else if (isDashboardRoute()) {
                mountContainer();
              }
            })
            .catch(err => {
              state.fetching = false;
              console.error('Failed to load IPO dashboard JSON:', err);
            });
        }
      } else {
        if (existing) existing.remove();
        if (existingStrip) existingStrip.remove();
      }
    }

    window.addEventListener('hashchange', () => {
      if (isDashboardRoute()) {
        syncFromHash();
        renderRoot();
      }
    });
    setInterval(checkAndAttach, 350);
    window.addEventListener('load', checkAndAttach);
    document.addEventListener('DOMContentLoaded', checkAndAttach);
  })();
  </script>
JS

component.set_field(target: :common, name: "scss", value: scss)
component.set_field(target: :common, name: "head_tag", value: script_content)
component.set_field(target: :common, name: "after_header", value: "")
component.save!

Stylesheet::Manager.cache.clear(after_commit: false)
StylesheetCache.where("target LIKE ?", "%theme%").delete_all
Theme.expire_site_cache!

puts "Wisbees Native IPO Terminal & SEBI Dossier component installed cleanly!"
