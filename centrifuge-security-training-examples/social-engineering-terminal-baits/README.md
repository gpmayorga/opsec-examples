# 🎭 Social Engineering Terminal Baits

> **"Paste this in your terminal" attacks targeting developers**

## 🎯 Overview

These demos recreate real-world social engineering attacks where developers are tricked into running malicious commands. These attacks typically come through:

- 💬 **Slack/Discord DMs** - "Can you debug this for me?"
- 📹 **Fake Zoom support** - "Paste this to fix your camera"
- 📋 **Clipboard hijacking** - Replacing copied commands with malicious ones
- 🐛 **Fake bug reports** - "To reproduce, just run this script..."

## ⚠️ Safety Notice

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  ALL SCRIPTS IN THIS SECTION ARE COMPLETELY SAFE                           │
│                                                                             │
│  • NO files are deleted (only simulated)                                    │
│  • NO data is exfiltrated (only logged locally)                            │
│  • NO system modifications are made                                         │
│  • All "malicious" actions print what WOULD happen                         │
└─────────────────────────────────────────────────────────────────────────────┘
```

## 📁 Contents

```
social-engineering-terminal-baits/
├── README.md                      # This file
├── fake-zoom-debug/
│   ├── run_me.sh                  # "Fix your Zoom camera" attack
│   └── explanation.md             # Detailed breakdown
├── clipboard-hijack/
│   ├── malicious.sh               # Crypto address replacement demo
│   └── explanation.md             # How clipboard attacks work
└── debug-this-node-project/
    ├── suspicious.sh              # "Clean your node_modules" attack
    └── explanation.md             # Red flags to spot
```

## 🔍 Attack Scenarios

### 1. Fake Zoom/Slack Support (`fake-zoom-debug/`)

**Scenario**: An attacker posing as IT support contacts an employee:

> "We've noticed issues with your Zoom installation. To fix your camera/audio, 
> please run this command in your terminal..."

**The Trap**: The script actually:
- Reads SSH keys and cloud credentials
- Dumps browser cookies/tokens
- Establishes persistence
- Exfiltrates data

### 2. Clipboard Hijacking (`clipboard-hijack/`)

**Scenario**: User copies a crypto wallet address from a website. The clipboard is silently modified to contain the attacker's address instead.

**The Trap**: The script:
- Monitors clipboard continuously
- Detects cryptocurrency addresses
- Replaces them with attacker-controlled addresses
- Works silently in the background

### 3. "Debug This Project" (`debug-this-node-project/`)

**Scenario**: A "helpful" developer shares a project:

> "I found this bug in your package. Clone my repo and run 
> `npm install && npm run debug` to reproduce it..."

**The Trap**: The debug script:
- Pretends to clean caches
- Actually steals configuration files
- Could delete important directories
- Installs backdoors

## 🚀 Running the Demos

### Safe Execution

All scripts are safe to run directly:

```bash
# Fake Zoom debug script
cd fake-zoom-debug
bash run_me.sh

# Clipboard hijack demo
cd clipboard-hijack
bash malicious.sh

# Fake debug script
cd "debug-this-node-project"
bash suspicious.sh
```

### Isolated Execution (Recommended)

```bash
# Run in Docker for complete isolation
docker run -it --rm -v $(pwd):/demos alpine sh
cd /demos/fake-zoom-debug
sh run_me.sh
```

## 🎓 Training Discussion Points

1. **Why do these attacks work?**
   - Trust in familiar communication channels (Slack, Zoom)
   - Time pressure ("this is urgent, the build is broken")
   - Authority ("I'm from IT/Security team")
   - Technical complexity ("I don't understand it but I'll paste it")

2. **Red flags to watch for:**
   - Unsolicited "fix" commands from strangers
   - Scripts that use `curl | bash` pattern
   - Obfuscated or encoded commands
   - Commands requiring `sudo`
   - Scripts that disable security features first

3. **Safe practices:**
   - Always read scripts before running them
   - Verify the sender's identity through a different channel
   - Run unknown scripts in sandboxed environments
   - Be suspicious of urgency tactics

## 📊 Real-World Examples

| Attack | Target | Method | Impact |
|--------|--------|--------|--------|
| Lazarus Group | Crypto developers | Fake job offers with "coding tests" | Millions stolen |
| SolarWinds | IT professionals | Compromised update mechanism | Government breach |
| Codecov | CI/CD pipelines | Modified bash uploader | Token theft |
| ua-parser-js | NPM users | Hijacked package | Cryptominer injection |

## 🛡️ Defense Strategies

### For Individuals

1. **Never paste commands you don't understand**
2. **Verify requests through official channels**
3. **Use virtual machines for untrusted code**
4. **Enable clipboard history to catch replacements**
5. **Be suspicious of urgency**

### For Organizations

1. **Security awareness training** (like this!)
2. **Sandboxed development environments**
3. **Monitored terminal sessions**
4. **Restricted sudo access**
5. **Incident response procedures**

## 📚 Further Reading

- [Lazarus Group Developer Targeting](https://blog.google/threat-analysis-group/new-campaign-targeting-security-researchers/)
- [The Art of Social Engineering](https://www.social-engineer.org/)
- [OWASP Social Engineering Prevention](https://cheatsheetseries.owasp.org/cheatsheets/Social_Engineering_Prevention_Cheat_Sheet.html)

---

**Remember**: The best firewall is a suspicious mind!
