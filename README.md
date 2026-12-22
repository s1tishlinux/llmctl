# ⚡ llmctl

> **On-Demand AI, Local LLM & Coding App Controller for macOS**  
> Prevent SSD swap thrashing, eliminate startup lag, and control all your local AI tools from a single CLI or 1-click Desktop dashboard.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platform: macOS](https://img.shields.io/badge/Platform-macOS%20Apple%20Silicon%20%7C%20Intel-black.svg)](#)
[![Python: 3.8+](https://img.shields.io/badge/Python-3.8%2B-brightgreen.svg)](#)

-----------------#######

## 🛑 The Problem

Modern AI development on macOS often involves running multiple heavy applications and background daemons:
* **Local LLM Engines**: Ollama, Spark MLX, LM Studio, Locally
* **API Gateways**: OmniRoute, OpenClaw
* **AI Coding IDEs**: Antigravity, Cursor, VS Code, Orca, Kiro
* **Desktop Assistants**: Claude Desktop, ChatGPT, Bionic, GitHub Copilot
* **CLI Agents**: Codex, Claude Code, Kiro CLI
* **Platforms**: Docker, Anaconda

Many of these tools install hidden **LaunchAgents**, background **helper watchdogs**, and **macOS Login Items**. Upon system restart, they quietly load gigabytes of weights into Unified Memory, creating massive swap file thrashing, CPU load spikes, and freezing the UI.

## 💡 The Solution: `llmctl`

`llmctl` gives you complete visibility and on-demand control over your entire AI stack:
1. **Disable Auto-Start on Reboot**: Prevents background LLM servers and helpers from waking up on boot.
2. **Real-time Memory & Port Dashboard**: Inspects which AI models/apps are running, their listening ports, and exact RAM consumption.
3. **1-Key Toggles**: Start or stop any engine or IDE by simply pressing its number.
4. **Solo Mode**: Instantly terminates all secondary AI engines and helpers to give **100% of system RAM** to your active IDE.
5. **1-Click Desktop Shortcut**: Run interactively from your terminal or double-click the desktop shortcut.

---

## 🖥️ Live Terminal Dashboard Preview

```text
====================================================================
               ALL AI APPS & TOOLS CONTROLLER (macOS)               
====================================================================

🧠 LOCAL LLM ENGINES & GATEWAYS
#   APPLICATION / TOOL             STATUS          PORT     RAM USAGE
--------------------------------------------------------------------
1   Spark MLX Server (LLM)         ○ Stopped        8080     -
2   Ollama (Daemon & App)          ○ Stopped        11434    -
3   LM Studio (Server & App)       ○ Stopped        1234     -
4   Locally (Offline AI App)       ○ Stopped        -        -
5   OmniRoute AI Gateway           ○ Stopped        20128    -
6   OpenClaw Gateway               ○ Stopped        18789    -

💻 AI CODING EDITORS & IDES
#   APPLICATION / TOOL             STATUS          PORT     RAM USAGE
--------------------------------------------------------------------
7   Antigravity IDE                ● RUNNING       -        1689.3 MB
8   Cursor AI Editor               ○ Stopped        -        -
9   Visual Studio Code             ○ Stopped        -        -
10  Orca AI IDE & Daemon           ○ Stopped        -        -
11  Kiro Desktop App               ○ Stopped        -        -

🤖 DESKTOP AI APPS
#   APPLICATION / TOOL             STATUS          PORT     RAM USAGE
--------------------------------------------------------------------
12  Claude Desktop App             ○ Stopped        -        -
13  ChatGPT Desktop App            ○ Stopped        -        -
14  Bionic AI App                  ○ Stopped        -        -
15  GitHub Copilot App             ○ Stopped        -        -

⚡ CLI AGENTS & TOOLS
#   APPLICATION / TOOL             STATUS          PORT     RAM USAGE
--------------------------------------------------------------------
16  Codex CLI Agent                ○ Stopped        -        -
17  Claude Code CLI                ○ Stopped        -        -
18  Kiro CLI Agent                 ○ Stopped        -        -

🐳 DEVELOPER & DATA PLATFORMS
#   APPLICATION / TOOL             STATUS          PORT     RAM USAGE
--------------------------------------------------------------------
19  Docker Desktop                 ○ Stopped        -        -
20  GitHub Desktop                 ○ Stopped        -        -
21  Anaconda Navigator             ○ Stopped        -        -
--------------------------------------------------------------------
Total Active AI Memory: 1689.3 MB (Antigravity only)
====================================================================
```

---

## 🚀 Quick Install

### One-line Git Clone & Install:
```bash
git clone https://github.com/s1tishlinux/llmctl.git
cd llmctl
chmod +x install.sh
./install.sh
```

---

## 📖 Usage Guide

### Interactive Menu
Simply run:
```bash
llmctl
```
Use the interactive hotkeys:
* `1-21`: Toggle the corresponding application on or off
* `K`: **Solo Mode** (Keep only primary IDE running, stop all other AI daemons)
* `A`: **Stop All** (Shut down all background LLMs and assistants to free maximum RAM)
* `D`: **Disable Reboot Autostart** (Disables LaunchAgents and Login Items)
* `R`: Refresh status
* `Q`: Quit

### Non-Interactive Command-Line
You can also use `llmctl` directly in scripts or aliases:

```bash
# View status and RAM usage
llmctl status

# Free maximum RAM (keep only primary IDE)
llmctl solo

# Start specific tools
llmctl start spark
llmctl start ollama
llmctl start omniroute
llmctl start cursor

# Stop specific tools
llmctl stop ollama
llmctl stop orca
llmctl stop all

# Protect your Mac on reboot
llmctl disable-autostart
```

---

## 🛠️ Supported Tools & Applications

| Category | Applications |
| :--- | :--- |
| **Local LLM Engines** | Spark MLX Server, Ollama, LM Studio, Locally |
| **Gateways** | OmniRoute, OpenClaw Gateway |
| **Editors & IDEs** | Antigravity IDE, Cursor, VS Code, Orca IDE & Daemon, Kiro Desktop |
| **Desktop Assistants** | Claude Desktop, ChatGPT / ChatGPT Classic, Bionic, GitHub Copilot |
| **CLI Agents** | Codex CLI, Claude Code CLI, Kiro CLI |
| **Dev Platforms** | Docker Desktop, GitHub Desktop, Anaconda Navigator |

---

## 🔒 Security & Architecture

* **Zero Cloud Dependencies**: `llmctl` is 100% local, lightweight, and uses standard macOS system tools (`ps`, `launchctl`, `lsof`, `osascript`).
* **Non-destructive**: Does not delete user data or application binaries. It only manages process states and user-level launch preferences.
* **Apple Silicon & Intel Compatible**: Tested on macOS Sonoma / Sequoia on both ARM64 and x86_64.

---

## 🤝 Contributing

Contributions are welcome! If you'd like to add support for a new AI engine, coding agent, or desktop assistant:
1. Fork the repository
2. Add your service configuration to `SERVICES` in `bin/llmctl`
3. Test start, stop, port, and memory reporting
4. Open a Pull Request on the `main` branch

---

## 📄 License

Distributed under the [MIT License](LICENSE).
