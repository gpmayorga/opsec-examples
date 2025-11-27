# 🛡️ Centrifuge Security Training Examples

> **Educational repository demonstrating realistic attack vectors targeting developers in crypto/Web3 companies**

## ⚠️ IMPORTANT SAFETY NOTICE

```
╔════════════════════════════════════════════════════════════════════════════╗
║  THIS REPOSITORY IS FOR EDUCATIONAL PURPOSES ONLY                         ║
║                                                                            ║
║  • All examples are SAFE to run locally                                    ║
║  • NO real exfiltration occurs - data stays on your machine               ║
║  • All "malicious" behavior is SIMULATED with clear comments              ║
║  • Designed for controlled security training environments                  ║
╚════════════════════════════════════════════════════════════════════════════╝
```

## 🎯 Purpose

This repository supports live engineering security training by showcasing:
- Realistic but safe-to-run versions of common attack vectors
- Supply chain attack techniques (npm, PyPI, crates.io)
- Social engineering tactics targeting developers
- Docker and infrastructure security pitfalls

## 📁 Repository Structure

```
centrifuge-security-training-examples/
│
├── nodejs-injection/           # Malicious npm package demos (Hulud-style)
│   ├── malicious-package/      # Fake telemetry package with postinstall hook
│   └── safe-container-demo/    # Docker isolation for safe execution
│
├── social-engineering-terminal-baits/
│   ├── fake-zoom-debug/        # "Paste this to fix Zoom" attacks
│   ├── clipboard-hijack/       # Crypto address replacement attacks
│   └── debug-this-node-project/# Fake debugging scripts
│
├── supply-chain-attacks/
│   ├── python/                 # Malicious setup.py examples
│   ├── rust/                   # Malicious build.rs examples
│   └── browser-extensions/     # Permission abuse demonstrations
│
├── unsafe-docker/
│   ├── malicious-dockerfile/   # Build context data leakage
│   └── curl-pipe-bash/         # Dangerous install script patterns
│
└── trainer-guide/              # Presentation materials and checklists
```

## 🚀 Quick Start

### Prerequisites
- Docker (recommended for isolation)
- Node.js 18+ (for npm examples)
- Python 3.8+ (for Python examples)
- VS Code with Dev Containers extension (optional but recommended)

### Recommended: Run in Docker

```bash
# Clone the repository
git clone https://github.com/gpmayorga/opsec-examples.git
cd opsec-examples

# Run Node.js injection demo in isolated container
cd nodejs-injection/safe-container-demo
docker build -t security-demo .
docker run -it --rm security-demo
```

### For Trainers

1. Read `trainer-guide/HOW_TO_PRESENT.md` before any live demo
2. Use `trainer-guide/demo-scripts.md` for step-by-step instructions
3. Distribute `trainer-guide/safe-practices-checklist.md` to attendees

## 🔍 Attack Categories Covered

| Category | Real-World Examples | Demo Location |
|----------|---------------------|---------------|
| NPM Supply Chain | event-stream, ua-parser-js, node-ipc | `nodejs-injection/` |
| Social Engineering | Fake Zoom support, Slack phishing | `social-engineering-terminal-baits/` |
| Python Backdoors | ctx, PyPI typosquatting | `supply-chain-attacks/python/` |
| Rust Build Scripts | Hidden compilation payloads | `supply-chain-attacks/rust/` |
| Browser Extensions | Permission abuse, data exfil | `supply-chain-attacks/browser-extensions/` |
| Docker Exploits | Build context leaks, curl\|bash | `unsafe-docker/` |

## 🛡️ Safety Guarantees

Every example in this repository:

✅ **No Network Exfiltration** - Data never leaves your machine  
✅ **No Destructive Actions** - Files are never actually deleted  
✅ **No Credential Theft** - Sensitive data is never transmitted  
✅ **Clearly Marked** - All simulated attacks have `[SIMULATED]` markers  
✅ **Heavily Commented** - Every malicious technique is explained  
✅ **Reversible** - Any changes can be easily undone  

## 📚 Learning Objectives

After completing this training, engineers will:

1. **Recognize** common attack patterns in package ecosystems
2. **Understand** how social engineering targets developers
3. **Identify** dangerous patterns in scripts and Dockerfiles
4. **Apply** defensive practices in daily work
5. **Question** unusual requests for terminal access or package installation

## ⚡ Running Individual Demos

### Node.js Injection
```bash
cd nodejs-injection/malicious-package
npm install  # Triggers postinstall - creates leaked.txt
cat leaked.txt  # View "exfiltrated" data
```

### Social Engineering Scripts
```bash
cd social-engineering-terminal-baits/fake-zoom-debug
bash run_me.sh  # Safe simulation
```

### Supply Chain (Python)
```bash
cd supply-chain-attacks/python
python malicious_setup.py --help  # View what it would do
```

## 🤝 Contributing

This is an internal training repository. For suggestions:
1. Open an issue describing the attack vector
2. Ensure any new examples follow safety guidelines
3. Include comprehensive documentation

## 📜 License

MIT License - See LICENSE file

## ⚠️ Disclaimer

This repository is provided for educational purposes only. The techniques demonstrated should never be used maliciously. Always obtain proper authorization before testing security in any environment.

---

**Created for Centrifuge Engineering Security Training Program**

*"The best defense is understanding the offense."*
