<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>BUZZERS - Ultimate Interactive Game Show System</title>
  <style>
    /* ==========================================================================
       1. GLOBAL RESET & BASE THEME VARIABLES (20 DISTINCT THEMES)
       ========================================================================== */
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      user-select: none;
      -webkit-user-select: none;
    }

    :root {
      --bg-gradient: radial-gradient(circle at center, #1b1035 0%, #080314 100%);
      --accent-color: #00f0ff;
      --accent-glow: rgba(0, 240, 255, 0.6);
      --panel-bg: rgba(20, 15, 45, 0.75);
      --panel-border: rgba(0, 240, 255, 0.3);
      --text-main: #ffffff;
      --text-muted: #8a99ad;
      --font-family: 'Montserrat', 'Segoe UI', system-ui, sans-serif;
      --buzzer-red: #ff2a5f;
      --buzzer-ring: #ffd700;
      --card-bg: rgba(255, 255, 255, 0.08);
      --card-border: rgba(255, 255, 255, 0.15);
    }

    /* --- THEMES (1 TO 20) --- */
    body[data-theme="1"] { /* Neon Arcade */
      --bg-gradient: radial-gradient(circle, #0d001a 0%, #020005 100%);
      --accent-color: #ff007f; --accent-glow: rgba(255,0,127,0.7);
      --panel-bg: rgba(25, 0, 40, 0.85); --panel-border: #ff007f;
    }
    body[data-theme="2"] { /* Classic Game Show */
      --bg-gradient: radial-gradient(circle, #001f54 0%, #000814 100%);
      --accent-color: #ffc300; --accent-glow: rgba(255, 195, 0, 0.8);
      --panel-bg: rgba(0, 29, 61, 0.85); --panel-border: #ffb703;
    }
    body[data-theme="3"] { /* Cyberpunk */
      --bg-gradient: linear-gradient(135deg, #120024 0%, #000000 100%);
      --accent-color: #00ff66; --accent-glow: rgba(0, 255, 102, 0.8);
      --panel-bg: rgba(20, 0, 30, 0.9); --panel-border: #00ff66;
    }
    body[data-theme="4"] { /* Galaxy */
      --bg-gradient: radial-gradient(circle at 50% 50%, #2b004f 0%, #050014 100%);
      --accent-color: #b5179e; --accent-glow: rgba(181, 23, 158, 0.8);
      --panel-bg: rgba(30, 0, 55, 0.85); --panel-border: #7209b7;
    }
    body[data-theme="5"] { /* Space */
      --bg-gradient: radial-gradient(circle, #101428 0%, #020308 100%);
      --accent-color: #4cc9f0; --accent-glow: rgba(76, 201, 240, 0.8);
      --panel-bg: rgba(15, 23, 42, 0.85); --panel-border: #4cc9f0;
    }
    body[data-theme="6"] { /* Rainbow */
      --bg-gradient: linear-gradient(45deg, #2b1055, #7597de, #2b1055);
      --accent-color: #ff0055; --accent-glow: rgba(255, 0, 85, 0.8);
      --panel-bg: rgba(40, 20, 60, 0.85); --panel-border: #ffdd00;
    }
    body[data-theme="7"] { /* Candy */
      --bg-gradient: radial-gradient(circle, #590d22 0%, #200007 100%);
      --accent-color: #ff85a1; --accent-glow: rgba(255, 133, 161, 0.8);
      --panel-bg: rgba(80, 15, 35, 0.85); --panel-border: #ffb3c6;
    }
    body[data-theme="8"] { /* Ocean */
      --bg-gradient: radial-gradient(circle, #003049 0%, #000e1a 100%);
      --accent-color: #669bbc; --accent-glow: rgba(102, 155, 188, 0.8);
      --panel-bg: rgba(0, 48, 73, 0.85); --panel-border: #669bbc;
    }
    body[data-theme="9"] { /* Fire */
      --bg-gradient: radial-gradient(circle, #3d0000 0%, #100000 100%);
      --accent-color: #ff4800; --accent-glow: rgba(255, 72, 0, 0.8);
      --panel-bg: rgba(60, 10, 0, 0.85); --panel-border: #ff7b00;
    }
    body[data-theme="10"] { /* Ice */
      --bg-gradient: radial-gradient(circle, #002b36 0%, #001018 100%);
      --accent-color: #90e0ef; --accent-glow: rgba(144, 224, 239, 0.8);
      --panel-bg: rgba(0, 40, 55, 0.85); --panel-border: #00b4d8;
    }
    body[data-theme="11"] { /* Electric */
      --bg-gradient: radial-gradient(circle, #1a0033 0%, #050010 100%);
      --accent-color: #3a86ff; --accent-glow: rgba(58, 134, 255, 0.8);
      --panel-bg: rgba(30, 0, 60, 0.85); --panel-border: #8338ec;
    }
    body[data-theme="12"] { /* Retro Arcade */
      --bg-gradient: radial-gradient(circle, #1f1f1f 0%, #050505 100%);
      --accent-color: #39ff14; --accent-glow: rgba(57, 255, 20, 0.8);
      --panel-bg: rgba(25, 25, 25, 0.9); --panel-border: #39ff14;
    }
    body[data-theme="13"] { /* Futuristic */
      --bg-gradient: radial-gradient(circle, #0b132b 0%, #020611 100%);
      --accent-color: #6fffe9; --accent-glow: rgba(111, 255, 233, 0.8);
      --panel-bg: rgba(11, 19, 43, 0.85); --panel-border: #5bc0be;
    }
    body[data-theme="14"] { /* Jungle */
      --bg-gradient: radial-gradient(circle, #062c19 0%, #010d07 100%);
      --accent-color: #52b788; --accent-glow: rgba(82, 183, 136, 0.8);
      --panel-bg: rgba(8, 45, 26, 0.85); --panel-border: #74c69d;
    }
    body[data-theme="15"] { /* Cosmic Purple */
      --bg-gradient: radial-gradient(circle, #240046 0%, #0a0015 100%);
      --accent-color: #9d4edd; --accent-glow: rgba(157, 78, 221, 0.8);
      --panel-bg: rgba(36, 0, 70, 0.85); --panel-border: #c77dff;
    }
    body[data-theme="16"] { /* Golden Royale */
      --bg-gradient: radial-gradient(circle, #2b1e00 0%, #0d0900 100%);
      --accent-color: #ffae00; --accent-glow: rgba(255, 174, 0, 0.8);
      --panel-bg: rgba(45, 30, 0, 0.85); --panel-border: #ffae00;
    }
    body[data-theme="17"] { /* Dark Neon */
      --bg-gradient: radial-gradient(circle, #121212 0%, #000000 100%);
      --accent-color: #00f5d4; --accent-glow: rgba(0, 245, 212, 0.8);
      --panel-bg: rgba(20, 20, 20, 0.9); --panel-border: #7b2cbf;
    }
    body[data-theme="18"] { /* Cartoon Classroom */
      --bg-gradient: radial-gradient(circle, #2a6f97 0%, #012a4a 100%);
      --accent-color: #ffb703; --accent-glow: rgba(255, 183, 3, 0.8);
      --panel-bg: rgba(1, 42, 74, 0.85); --panel-border: #ffb703;
    }
    body[data-theme="19"] { /* Festival */
      --bg-gradient: radial-gradient(circle, #4a0033 0%, #15000e 100%);
      --accent-color: #ff006e; --accent-glow: rgba(255, 0, 110, 0.8);
      --panel-bg: rgba(50, 0, 35, 0.85); --panel-border: #ffbe0b;
    }
    body[data-theme="20"] { /* Ultimate Quiz Show */
      --bg-gradient: radial-gradient(circle, #0f172a 0%, #020617 100%);
      --accent-color: #38bdf8; --accent-glow: rgba(56, 189, 248, 0.85);
      --panel-bg: rgba(15, 23, 42, 0.9); --panel-border: #f43f5e;
    }

    body {
      font-family: var(--font-family);
      background: var(--bg-gradient);
      color: var(--text-main);
      min-height: 100vh;
      width: 100vw;
      overflow: hidden;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      transition: background 0.5s ease;
    }

    #canvas-bg {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      pointer-events: none;
      z-index: 0;
    }

    /* Screen Management */
    .screen {
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      opacity: 0;
      pointer-events: none;
      transition: opacity 0.4s ease, transform 0.4s ease;
      transform: scale(0.96);
      z-index: 1;
      padding: 1rem;
    }

    .screen.active {
      opacity: 1;
      pointer-events: auto;
      transform: scale(1);
      z-index: 2;
    }

    /* Common Buttons & UI Components */
    .btn {
      background: linear-gradient(135deg, rgba(255,255,255,0.15), rgba(255,255,255,0.02));
      border: 2px solid var(--panel-border);
      color: #fff;
      padding: 0.8rem 1.8rem;
      font-size: 1.1rem;
      font-weight: 700;
      border-radius: 50px;
      cursor: pointer;
      box-shadow: 0 4px 15px rgba(0,0,0,0.3), inset 0 0 10px rgba(255,255,255,0.1);
      transition: all 0.25s ease;
      text-transform: uppercase;
      letter-spacing: 1.5px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 0.5rem;
      backdrop-filter: blur(8px);
    }

    .btn:hover {
      transform: translateY(-3px) scale(1.03);
      box-shadow: 0 8px 25px var(--accent-glow), inset 0 0 15px rgba(255,255,255,0.3);
      border-color: var(--accent-color);
      background: var(--accent-color);
      color: #000;
    }

    .btn:active {
      transform: translateY(1px) scale(0.98);
    }

    /* ==========================================================================
       2. HOME SCREEN
       ========================================================================== */
    .home-title-container {
      text-align: center;
      cursor: pointer;
      padding: 2.5rem;
      background: var(--panel-bg);
      border: 2px solid var(--panel-border);
      border-radius: 30px;
      box-shadow: 0 0 50px var(--accent-glow);
      backdrop-filter: blur(15px);
      transition: transform 0.3s ease, box-shadow 0.3s ease;
      animation: floatPulse 4s infinite ease-in-out;
    }

    .home-title-container:hover {
      transform: scale(1.05);
      box-shadow: 0 0 80px var(--accent-color);
    }

    .main-title {
      font-size: 5.5rem;
      font-weight: 900;
      letter-spacing: 12px;
      background: linear-gradient(180deg, #ffffff 0%, var(--accent-color) 60%, #ff007f 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      text-shadow: 0 10px 30px rgba(0,0,0,0.5);
      margin-bottom: 0.5rem;
    }

    .subtitle {
      font-size: 1.2rem;
      color: var(--text-muted);
      letter-spacing: 4px;
      text-transform: uppercase;
    }

    @keyframes floatPulse {
      0%, 100% { transform: translateY(0px); }
      50% { transform: translateY(-12px); }
    }

    /* ==========================================================================
       3. SETUP SCREEN
       ========================================================================== */
    .setup-card {
      background: var(--panel-bg);
      border: 2px solid var(--panel-border);
      padding: 2.5rem;
      border-radius: 25px;
      width: 100%;
      max-width: 650px;
      box-shadow: 0 15px 35px rgba(0,0,0,0.5);
      backdrop-filter: blur(15px);
      display: flex;
      flex-direction: column;
      gap: 2rem;
    }

    .setup-title {
      text-align: center;
      font-size: 2.5rem;
      color: var(--accent-color);
      letter-spacing: 3px;
      text-shadow: 0 0 15px var(--accent-glow);
    }

    .setup-group {
      display: flex;
      flex-direction: column;
      gap: 0.8rem;
    }

    .setup-label {
      font-size: 1.1rem;
      font-weight: 600;
      letter-spacing: 1px;
      color: var(--text-main);
    }

    .selector-grid {
      display: grid;
      grid-template-columns: repeat(6, 1fr);
      gap: 0.6rem;
    }

    .opt-btn {
      background: var(--card-bg);
      border: 1px solid var(--card-border);
      color: #fff;
      padding: 0.8rem 0;
      border-radius: 12px;
      font-size: 1.3rem;
      font-weight: 800;
      cursor: pointer;
      transition: all 0.2s ease;
    }

    .opt-btn:hover {
      background: rgba(255,255,255,0.2);
    }

    .opt-btn.selected {
      background: var(--accent-color);
      color: #000;
      border-color: var(--accent-color);
      box-shadow: 0 0 15px var(--accent-glow);
    }

    .setup-actions {
      display: flex;
      justify-content: space-between;
      gap: 1rem;
      margin-top: 1rem;
    }

    /* ==========================================================================
       4. MAIN BUZZER BOARD
       ========================================================================== */
    .board-layout {
      width: 100%;
      height: 100%;
      display: flex;
      flex-direction: column;
      position: relative;
    }

    /* Top & Side Controls Container */
    .side-controls-bar {
      position: absolute;
      top: 15px;
      right: 20px;
      display: flex;
      gap: 0.6rem;
      z-index: 10;
      background: rgba(0,0,0,0.4);
      padding: 8px 15px;
      border-radius: 30px;
      border: 1px solid var(--panel-border);
      backdrop-filter: blur(10px);
    }

    .ctrl-btn {
      background: var(--card-bg);
      border: 1px solid var(--card-border);
      color: #fff;
      width: 42px;
      height: 42px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      font-size: 1.2rem;
      transition: all 0.2s ease;
    }

    .ctrl-btn:hover {
      background: var(--accent-color);
      color: #000;
      box-shadow: 0 0 10px var(--accent-glow);
    }

    /* Main Equal-Divided Columns */
    .columns-wrapper {
      flex: 1;
      display: flex;
      width: 100%;
      height: calc(100% - 70px);
      gap: 10px;
      padding: 10px 15px 5px 15px;
    }

    .group-column {
      flex: 1;
      display: flex;
      flex-direction: column;
      background: var(--panel-bg);
      border: 1.5px solid var(--panel-border);
      border-radius: 20px;
      overflow: hidden;
      position: relative;
      backdrop-filter: blur(10px);
      transition: all 0.3s ease;
    }

    /* FIXED GROUP HEADER AT THE TOP */
    .group-header-fixed {
      width: 100%;
      padding: 1rem 0.5rem;
      text-align: center;
      background: rgba(0,0,0,0.4);
      border-bottom: 2px solid var(--panel-border);
      font-size: 1.4rem;
      font-weight: 900;
      letter-spacing: 2px;
      color: var(--accent-color);
      text-shadow: 0 0 10px var(--accent-glow);
      z-index: 5;
      flex-shrink: 0;
    }

    /* ACTIVE BUZZER ZONE WITH HIGH VERTICAL BOUNCE */
    .buzzer-active-zone {
      flex: 1;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      position: relative;
      width: 100%;
      overflow: hidden;
    }

    .buzzer-mover {
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 1.5rem;
      animation: energeticBounce 1.8s ease-in-out infinite alternate;
      cursor: pointer;
      width: 100%;
    }

    .paused .buzzer-mover {
      animation-play-state: paused !important;
    }

    @keyframes energeticBounce {
      0% {
        transform: translateY(-28px) scale(0.98);
      }
      100% {
        transform: translateY(28px) scale(1.02);
      }
    }

    /* REALISTIC 3D ARCADE GAME-SHOW BUZZER */
    .buzzer-3d-wrapper {
      position: relative;
      width: clamp(100px, 14vw, 190px);
      height: clamp(100px, 14vw, 190px);
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .led-ring {
      position: absolute;
      width: 100%;
      height: 100%;
      border-radius: 50%;
      background: radial-gradient(circle, transparent 55%, var(--accent-color) 70%, transparent 100%);
      box-shadow: 0 0 25px var(--accent-glow);
      animation: ledPulse 1.5s infinite alternate;
    }

    @keyframes ledPulse {
      0% { opacity: 0.4; transform: scale(0.95); }
      100% { opacity: 1; transform: scale(1.05); }
    }

    .buzzer-base {
      width: 88%;
      height: 88%;
      border-radius: 50%;
      background: radial-gradient(circle at 30% 30%, #444, #111);
      box-shadow: 0 12px 25px rgba(0,0,0,0.8), inset 0 -5px 10px rgba(0,0,0,0.9);
      display: flex;
      align-items: center;
      justify-content: center;
      position: relative;
      border: 3px solid #555;
    }

    .buzzer-cap {
      width: 82%;
      height: 82%;
      border-radius: 50%;
      background: radial-gradient(circle at 35% 25%, #ff6b8b, var(--buzzer-red) 65%, #800020 100%);
      box-shadow: inset 0 8px 15px rgba(255,255,255,0.6), inset 0 -10px 20px rgba(0,0,0,0.7), 0 8px 20px rgba(255,42,95,0.5);
      cursor: pointer;
      transition: all 0.15s cubic-bezier(0.175, 0.885, 0.32, 1.275);
      position: relative;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .buzzer-cap::after {
      content: '';
      position: absolute;
      top: 12%;
      left: 20%;
      width: 60%;
      height: 35%;
      border-radius: 50%;
      background: linear-gradient(180deg, rgba(255,255,255,0.7), rgba(255,255,255,0));
      pointer-events: none;
    }

    .buzzer-cap:hover {
      transform: scale(1.04);
      box-shadow: inset 0 8px 15px rgba(255,255,255,0.8), inset 0 -10px 20px rgba(0,0,0,0.7), 0 0 30px #ff2a5f;
    }

    .buzzer-cap:active, .buzzer-cap.pressed {
      transform: translateY(6px) scale(0.95);
      box-shadow: inset 0 2px 5px rgba(0,0,0,0.9), 0 2px 5px rgba(0,0,0,0.5);
    }

    /* PLACEMENT / INDICATOR BADGE */
    .placement-badge {
      background: rgba(0,0,0,0.6);
      border: 2px solid var(--panel-border);
      padding: 0.6rem 1.2rem;
      border-radius: 15px;
      font-size: clamp(1rem, 2vw, 1.5rem);
      font-weight: 800;
      color: var(--text-main);
      text-align: center;
      box-shadow: 0 4px 15px rgba(0,0,0,0.4);
      min-width: 120px;
      backdrop-filter: blur(5px);
      transition: all 0.3s ease;
    }

    /* PLACEMENT STATUS COLORS & WINNING EFFECTS */
    .group-column.place-1st .buzzer-cap { background: radial-gradient(circle at 35% 25%, #a8ff78, #78ffd6 100%); }
    .group-column.place-1st .led-ring { background: radial-gradient(circle, transparent 55%, #00ff87 70%, transparent 100%); box-shadow: 0 0 35px #00ff87; }
    .group-column.place-1st .placement-badge { background: #00ff87; color: #000; border-color: #00ff87; box-shadow: 0 0 25px #00ff87; }

    .group-column.place-2nd .buzzer-cap { background: radial-gradient(circle at 35% 25%, #ffe066, #f59e0b 100%); }
    .group-column.place-2nd .placement-badge { background: #fbbf24; color: #000; border-color: #fbbf24; box-shadow: 0 0 25px #fbbf24; }

    .group-column.place-3rd .buzzer-cap { background: radial-gradient(circle at 35% 25%, #60a5fa, #2563eb 100%); }
    .group-column.place-3rd .placement-badge { background: #3b82f6; color: #fff; border-color: #3b82f6; box-shadow: 0 0 25px #3b82f6; }

    .group-column.place-other .buzzer-cap { background: radial-gradient(circle at 35% 25%, #9ca3af, #4b5563 100%); }
    .group-column.place-other .placement-badge { background: rgba(255,255,255,0.15); color: #fff; }

    .group-column.winner-active {
      animation: winningGlow 1s infinite alternate;
    }

    @keyframes winningGlow {
      0% { box-shadow: 0 0 15px var(--accent-glow); }
      100% { box-shadow: 0 0 40px var(--accent-color), inset 0 0 20px var(--accent-glow); }
    }

    /* BOTTOM CONTROLS BAR */
    .bottom-bar {
      height: 60px;
      width: 100%;
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 1.5rem;
      background: rgba(0,0,0,0.5);
      border-top: 1px solid var(--panel-border);
      backdrop-filter: blur(10px);
      z-index: 10;
    }

    /* ==========================================================================
       5. SETTINGS MODAL & THEME SELECTOR
       ========================================================================== */
    .modal-overlay {
      position: fixed;
      top: 0;
      left: 0;
      width: 100vw;
      height: 100vh;
      background: rgba(0,0,0,0.8);
      backdrop-filter: blur(12px);
      z-index: 100;
      display: flex;
      align-items: center;
      justify-content: center;
      opacity: 0;
      pointer-events: none;
      transition: opacity 0.3s ease;
    }

    .modal-overlay.active {
      opacity: 1;
      pointer-events: auto;
    }

    .modal-card {
      background: var(--panel-bg);
      border: 2px solid var(--panel-border);
      border-radius: 25px;
      padding: 2rem;
      width: 90%;
      max-width: 850px;
      max-height: 85vh;
      overflow-y: auto;
      box-shadow: 0 20px 50px rgba(0,0,0,0.8);
    }

    .modal-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 1.5rem;
    }

    .modal-title {
      font-size: 2rem;
      color: var(--accent-color);
    }

    .close-btn {
      background: none;
      border: none;
      color: #fff;
      font-size: 2rem;
      cursor: pointer;
    }

    .settings-section {
      margin-bottom: 1.8rem;
    }

    .settings-section h3 {
      font-size: 1.2rem;
      margin-bottom: 0.8rem;
      color: var(--text-muted);
    }

    .theme-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
      gap: 0.8rem;
    }

    .theme-card {
      background: rgba(255,255,255,0.05);
      border: 1px solid rgba(255,255,255,0.1);
      border-radius: 12px;
      padding: 0.8rem;
      text-align: center;
      cursor: pointer;
      font-weight: 600;
      font-size: 0.85rem;
      transition: all 0.2s ease;
    }

    .theme-card:hover, .theme-card.active {
      border-color: var(--accent-color);
      background: rgba(255,255,255,0.15);
      box-shadow: 0 0 10px var(--accent-glow);
    }

    .setting-row {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 1rem;
    }

    select, input[type="range"] {
      background: var(--card-bg);
      border: 1px solid var(--card-border);
      color: #fff;
      padding: 0.5rem 1rem;
      border-radius: 10px;
      outline: none;
    }

    /* Scrollbar */
    ::-webkit-scrollbar { width: 8px; }
    ::-webkit-scrollbar-track { background: rgba(0,0,0,0.2); }
    ::-webkit-scrollbar-thumb { background: var(--panel-border); border-radius: 4px; }
  </style>
</head>
<body data-theme="1">

  <!-- BACKGROUND CANVAS FOR PARTICLES & CONFETTI -->
  <canvas id="canvas-bg"></canvas>

  <!-- ==========================================================================
       1. HOME SCREEN
       ========================================================================== -->
  <div id="home-screen" class="screen active">
    <div class="home-title-container" onclick="app.showSetup()">
      <h1 class="main-title">BUZZERS</h1>
      <p class="subtitle">Click Anywhere To Enter Setup</p>
    </div>
  </div>

  <!-- ==========================================================================
       2. SETUP SCREEN
       ========================================================================== -->
  <div id="setup-screen" class="screen">
    <div class="setup-card">
      <h2 class="setup-title">BUZZERS SETUP</h2>

      <div class="setup-group">
        <label class="setup-label">How Many Groups?</label>
        <div class="selector-grid" id="groups-selector">
          <button class="opt-btn" onclick="app.setGroups(1)">1</button>
          <button class="opt-btn" onclick="app.setGroups(2)">2</button>
          <button class="opt-btn" onclick="app.setGroups(3)">3</button>
          <button class="opt-btn" onclick="app.setGroups(4)">4</button>
          <button class="opt-btn" onclick="app.setGroups(5)">5</button>
          <button class="opt-btn selected" onclick="app.setGroups(6)">6</button>
        </div>
      </div>

      <div class="setup-group">
        <label class="setup-label">How Many Teams Can Earn Points?</label>
        <div class="selector-grid" id="winners-selector">
          <button class="opt-btn" onclick="app.setWinners(1)">1</button>
          <button class="opt-btn" onclick="app.setWinners(2)">2</button>
          <button class="opt-btn selected" onclick="app.setWinners(3)">3</button>
          <button class="opt-btn" onclick="app.setWinners(4)">4</button>
          <button class="opt-btn" onclick="app.setWinners(5)">5</button>
          <button class="opt-btn" onclick="app.setWinners(6)">6</button>
        </div>
      </div>

      <div class="setup-actions">
        <button class="btn" onclick="app.showHome()">🏠 Home</button>
        <button class="btn" onclick="app.toggleFullscreen()">⛶ Fullscreen</button>
        <button class="btn" style="background: var(--accent-color); color: #000;" onclick="app.startGame()">▶ START</button>
      </div>
    </div>
  </div>

  <!-- ==========================================================================
       3. MAIN BUZZER BOARD SCREEN
       ========================================================================== -->
  <div id="board-screen" class="screen">
    <div class="board-layout" id="board-layout">
      
      <!-- Top Side Controls -->
      <div class="side-controls-bar">
        <button class="ctrl-btn" title="Play/Resume" onclick="app.resumeRound()">▶</button>
        <button class="ctrl-btn" title="Pause" onclick="app.pauseRound()">⏸</button>
        <button class="ctrl-btn" title="Stop" onclick="app.stopRound()">⏹</button>
        <button class="ctrl-btn" title="Restart Round" onclick="app.restartRound()">🔄</button>
        <button class="ctrl-btn" title="Settings" onclick="app.openSettings()">⚙️</button>
      </div>

      <!-- Equal Divided Columns Container -->
      <div class="columns-wrapper" id="columns-wrapper">
        <!-- Columns dynamically populated by JS -->
      </div>

      <!-- Bottom Controls -->
      <div class="bottom-bar">
        <button class="btn" onclick="app.toggleFullscreen()">⛶ Full Screen</button>
        <button class="btn" onclick="app.showHome()">🏠 Home</button>
        <button class="btn" onclick="app.showSetup()">👥 Groups</button>
      </div>
    </div>
  </div>

  <!-- ==========================================================================
       4. SETTINGS MODAL
       ========================================================================== -->
  <div id="settings-modal" class="modal-overlay">
    <div class="modal-card">
      <div class="modal-header">
        <h2 class="modal-title">Settings</h2>
        <button class="close-btn" onclick="app.closeSettings()">&times;</button>
      </div>

      <div class="settings-section">
        <h3>Sound Settings</h3>
        <div class="setting-row">
          <label>Sound Pack:</label>
          <select id="sound-pack-select" onchange="soundSystem.setPack(this.value)">
            <option value="classic">Classic Game Show</option>
            <option value="arcade">Arcade</option>
            <option value="futuristic">Futuristic</option>
            <option value="electronic">Electronic</option>
            <option value="cartoon">Cartoon</option>
            <option value="celebration">Celebration</option>
            <option value="classroom">Classroom</option>
          </select>
        </div>
        <div class="setting-row">
          <label>Master Volume:</label>
          <input type="range" id="volume-slider" min="0" max="1" step="0.1" value="0.8" oninput="soundSystem.setVolume(this.value)">
        </div>
        <div class="setting-row">
          <label>Mute Sound:</label>
          <button class="btn" id="mute-btn" onclick="soundSystem.toggleMute()">🔊 Sound ON</button>
        </div>
      </div>

      <div class="settings-section">
        <h3>20 Visual Themes</h3>
        <div class="theme-grid" id="theme-grid">
          <!-- 20 Themes Rendered Dynamically -->
        </div>
      </div>
    </div>
  </div>

  <!-- ==========================================================================
       5. JAVASCRIPT LOGIC & ENGINE
       ========================================================================== -->
  <script>
    /* ==========================================================================
       A. WEB AUDIO SYNTHESIZER (Customizable Sound Packs)
       ========================================================================== */
    class SoundSystem {
      constructor() {
        this.ctx = null;
        this.pack = 'classic';
        this.volume = 0.8;
        this.isMuted = false;
      }

      init() {
        if (!this.ctx) {
          const AudioContext = window.AudioContext || window.webkitAudioContext;
          this.ctx = new AudioContext();
        }
      }

      setPack(pack) { this.pack = pack; }
      setVolume(vol) { this.volume = parseFloat(vol); }
      toggleMute() {
        this.isMuted = !this.isMuted;
        document.getElementById('mute-btn').innerText = this.isMuted ? '🔇 Muted' : '🔊 Sound ON';
      }

      playTone(freq, type, duration, startDelay = 0) {
        if (this.isMuted) return;
        this.init();
        
        const osc = this.ctx.createOscillator();
        const gain = this.ctx.createGain();
        
        osc.type = type;
        osc.frequency.setValueAtTime(freq, this.ctx.currentTime + startDelay);
        
        gain.gain.setValueAtTime(this.volume, this.ctx.currentTime + startDelay);
        gain.gain.exponentialRampToValueAtTime(0.001, this.ctx.currentTime + startDelay + duration);
        
        osc.connect(gain);
        gain.connect(this.ctx.destination);
        
        osc.start(this.ctx.currentTime + startDelay);
        osc.stop(this.ctx.currentTime + startDelay + duration);
      }

      playClick() {
        this.playTone(800, 'sine', 0.05);
      }

      playBuzzer(isWinner, place) {
        if (this.isMuted) return;
        this.init();

        if (isWinner) {
          // Winning Fanfare Chord based on Sound Pack
          const baseFreq = this.pack === 'arcade' ? 523.25 : this.pack === 'futuristic' ? 659.25 : 440;
          this.playTone(baseFreq, 'triangle', 0.2, 0);
          this.playTone(baseFreq * 1.25, 'triangle', 0.2, 0.1);
          this.playTone(baseFreq * 1.5, 'triangle', 0.4, 0.2);
        } else {
          // Non-winning low buzzer sound
          const osc = this.ctx.createOscillator();
          const gain = this.ctx.createGain();
          osc.type = 'sawtooth';
          osc.frequency.setValueAtTime(130, this.ctx.currentTime);
          osc.frequency.exponentialRampToValueAtTime(70, this.ctx.currentTime + 0.4);
          
          gain.gain.setValueAtTime(this.volume, this.ctx.currentTime);
          gain.gain.exponentialRampToValueAtTime(0.01, this.ctx.currentTime + 0.4);
          
          osc.connect(gain);
          gain.connect(this.ctx.destination);
          osc.start();
          osc.stop(this.ctx.currentTime + 0.4);
        }
      }
    }

    const soundSystem = new SoundSystem();

    /* ==========================================================================
       B. CANVAS PARTICLES & CONFETTI SYSTEM
       ========================================================================== */
    class ParticleEngine {
      constructor() {
        this.canvas = document.getElementById('canvas-bg');
        this.ctx = this.canvas.getContext('2d');
        this.particles = [];
        this.confetti = [];
        this.resize();
        window.addEventListener('resize', () => this.resize());
        this.initAmbientParticles();
        this.animate();
      }

      resize() {
        this.canvas.width = window.innerWidth;
        this.canvas.height = window.innerHeight;
      }

      initAmbientParticles() {
        this.particles = [];
        for (let i = 0; i < 50; i++) {
          this.particles.push({
            x: Math.random() * this.canvas.width,
            y: Math.random() * this.canvas.height,
            radius: Math.random() * 3 + 1,
            vx: (Math.random() - 0.5) * 0.5,
            vy: (Math.random() - 0.5) * 0.5,
            alpha: Math.random() * 0.5 + 0.2
          });
        }
      }

      triggerConfetti() {
        for (let i = 0; i < 80; i++) {
          this.confetti.push({
            x: this.canvas.width / 2,
            y: this.canvas.height / 2,
            vx: (Math.random() - 0.5) * 15,
            vy: (Math.random() - 0.7) * 15,
            size: Math.random() * 8 + 4,
            color: `hsl(${Math.random() * 360}, 100%, 50%)`,
            life: 1
          });
        }
      }

      animate() {
        this.ctx.clearRect(0, 0, this.canvas.width, this.canvas.height);

        // Ambient particles
        this.ctx.fillStyle = 'rgba(255, 255, 255, 0.5)';
        this.particles.forEach(p => {
          p.x += p.vx;
          p.y += p.vy;
          if (p.x < 0 || p.x > this.canvas.width) p.vx *= -1;
          if (p.y < 0 || p.y > this.canvas.height) p.vy *= -1;

          this.ctx.beginPath();
          this.ctx.arc(p.x, p.y, p.radius, 0, Math.PI * 2);
          this.ctx.fill();
        });

        // Confetti particles
        this.confetti.forEach((c, index) => {
          c.x += c.vx;
          c.y += c.vy;
          c.vy += 0.2; // Gravity
          c.life -= 0.015;

          this.ctx.fillStyle = c.color;
          this.ctx.fillRect(c.x, c.y, c.size, c.size);

          if (c.life <= 0) this.confetti.splice(index, 1);
        });

        requestAnimationFrame(() => this.animate());
      }
    }

    /* ==========================================================================
       C. APPLICATION CONTROLLER
       ========================================================================== */
    class App {
      constructor() {
        this.numGroups = 6;
        this.maxWinners = 3;
        this.currentPlace = 1;
        this.isRoundActive = true;
        this.buzzedGroups = new Set();
        this.themeNames = [
          "Neon Arcade", "Classic Game Show", "Cyberpunk", "Galaxy", "Space",
          "Rainbow", "Candy", "Ocean", "Fire", "Ice",
          "Electric", "Retro Arcade", "Futuristic", "Jungle", "Cosmic Purple",
          "Golden Royale", "Dark Neon", "Cartoon Classroom", "Festival", "Ultimate Quiz Show"
        ];
        
        this.initThemesModal();
      }

      showScreen(id) {
        document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
        document.getElementById(id).classList.add('active');
        soundSystem.playClick();
      }

      showHome() { this.showScreen('home-screen'); }
      showSetup() { this.showScreen('setup-screen'); }

      setGroups(val) {
        this.numGroups = val;
        this.updateSelectorUI('groups-selector', val);
      }

      setWinners(val) {
        this.maxWinners = val;
        this.updateSelectorUI('winners-selector', val);
      }

      updateSelectorUI(containerId, value) {
        const btns = document.querySelectorAll(`#${containerId} .opt-btn`);
        btns.forEach((btn, idx) => {
          btn.classList.toggle('selected', idx + 1 === value);
        });
        soundSystem.playClick();
      }

      startGame() {
        this.renderBuzzerBoard();
        this.showScreen('board-screen');
        this.restartRound();
      }

      renderBuzzerBoard() {
        const wrapper = document.getElementById('columns-wrapper');
        wrapper.innerHTML = '';

        for (let i = 1; i <= this.numGroups; i++) {
          const col = document.createElement('div');
          col.className = 'group-column';
          col.id = `group-col-${i}`;

          col.innerHTML = `
            <div class="group-header-fixed">GROUP ${i}</div>
            <div class="buzzer-active-zone">
              <div class="buzzer-mover" onclick="app.handleBuzzerClick(${i})">
                <div class="buzzer-3d-wrapper">
                  <div class="led-ring"></div>
                  <div class="buzzer-base">
                    <div class="buzzer-cap" id="buzzer-cap-${i}"></div>
                  </div>
                </div>
                <div class="placement-badge" id="badge-${i}">BUZZER ${i}</div>
              </div>
            </div>
          `;
          wrapper.appendChild(col);
        }
      }

      handleBuzzerClick(groupNum) {
        if (!this.isRoundActive || this.buzzedGroups.has(groupNum)) return;

        this.buzzedGroups.add(groupNum);
        const place = this.currentPlace;
        this.currentPlace++;

        const col = document.getElementById(`group-col-${groupNum}`);
        const cap = document.getElementById(`buzzer-cap-${groupNum}`);
        const badge = document.getElementById(`badge-${groupNum}`);

        // Press animation
        cap.classList.add('pressed');
        setTimeout(() => cap.classList.remove('pressed'), 200);

        // Determine if winner
        const isWinner = place <= this.maxWinners;

        // Apply placement styles
        if (place === 1) col.classList.add('place-1st');
        else if (place === 2) col.classList.add('place-2nd');
        else if (place === 3) col.classList.add('place-3rd');
        else col.classList.add('place-other');

        if (isWinner) {
          col.classList.add('winner-active');
          particleEngine.triggerConfetti();
        }

        // Format ordinal placement text
        const suffix = ["st", "nd", "rd"][((place % 100) - 20) % 10] || ["st", "nd", "rd"][place - 1] || "th";
        badge.innerText = `${place}${suffix} Place`;

        soundSystem.playBuzzer(isWinner, place);
      }

      pauseRound() {
        this.isRoundActive = false;
        document.getElementById('board-layout').classList.add('paused');
        soundSystem.playClick();
      }

      resumeRound() {
        this.isRoundActive = true;
        document.getElementById('board-layout').classList.remove('paused');
        soundSystem.playClick();
      }

      stopRound() {
        this.pauseRound();
      }

      restartRound() {
        this.currentPlace = 1;
        this.buzzedGroups.clear();
        this.isRoundActive = true;
        document.getElementById('board-layout').classList.remove('paused');

        for (let i = 1; i <= this.numGroups; i++) {
          const col = document.getElementById(`group-col-${i}`);
          const badge = document.getElementById(`badge-${i}`);
          if (col) {
            col.className = 'group-column';
            badge.innerText = `BUZZER ${i}`;
          }
        }
        soundSystem.playClick();
      }

      toggleFullscreen() {
        if (!document.fullscreenElement) {
          document.documentElement.requestFullscreen().catch(err => console.log(err));
        } else {
          if (document.exitFullscreen) document.exitFullscreen();
        }
        soundSystem.playClick();
      }

      /* Settings & Theme Management */
      openSettings() {
        document.getElementById('settings-modal').classList.add('active');
        soundSystem.playClick();
      }

      closeSettings() {
        document.getElementById('settings-modal').classList.remove('active');
        soundSystem.playClick();
      }

      initThemesModal() {
        const grid = document.getElementById('theme-grid');
        grid.innerHTML = '';

        this.themeNames.forEach((name, index) => {
          const themeId = index + 1;
          const card = document.createElement('div');
          card.className = `theme-card ${themeId === 1 ? 'active' : ''}`;
          card.innerText = `${themeId}. ${name}`;
          card.onclick = () => this.setTheme(themeId, card);
          grid.appendChild(card);
        });
      }

      setTheme(id, element) {
        document.body.setAttribute('data-theme', id);
        document.querySelectorAll('.theme-card').forEach(c => c.classList.remove('active'));
        element.classList.add('active');
        soundSystem.playClick();
      }
    }

    // Initialize Global Instances
    const particleEngine = new ParticleEngine();
    const app = new App();
  </script>
</body>
</html>
