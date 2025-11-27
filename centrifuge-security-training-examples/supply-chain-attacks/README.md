# ⛓️ Supply Chain Attack Examples

> **Demonstrating malicious code in package managers and build systems**

## 🎯 Overview

Supply chain attacks target the software distribution pipeline. Instead of attacking an application directly, attackers compromise:

- **Package registries** - npm, PyPI, crates.io, RubyGems
- **Build systems** - build.rs, setup.py, Makefiles
- **CI/CD pipelines** - GitHub Actions, GitLab CI, Jenkins
- **Browser extensions** - Chrome Web Store, Firefox Add-ons

## ⚠️ Safety Notice

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  ALL EXAMPLES IN THIS SECTION ARE COMPLETELY SAFE                          │
│                                                                             │
│  • No data is exfiltrated                                                  │
│  • No files are modified                                                   │
│  • All malicious actions are SIMULATED                                     │
│  • Heavy commentary explains each attack                                   │
└─────────────────────────────────────────────────────────────────────────────┘
```

## 📁 Contents

```
supply-chain-attacks/
├── README.md                    # This file
├── python/
│   ├── malicious_setup.py       # Malicious setup.py demo
│   └── README.md                # Python-specific documentation
├── rust/
│   ├── build.rs                 # Malicious build script demo
│   └── README.md                # Rust-specific documentation
└── browser-extensions/
    ├── README.md                # Extension security overview
    └── extension/
        ├── manifest.json        # Suspicious permissions example
        ├── background.js        # Simulated attacks
        └── README.md            # Detailed documentation
```

## 🔍 Attack Vectors by Ecosystem

### npm / Node.js

| Attack Point | Execution Trigger |
|--------------|-------------------|
| `postinstall` script | `npm install` |
| `preinstall` script | `npm install` |
| Main entry point | `require('package')` |
| Bin scripts | `npx package` |

**Example Attack Flow:**
1. Attacker publishes malicious package
2. User runs `npm install package-name`
3. postinstall.js executes automatically
4. Credentials harvested and exfiltrated

### Python / PyPI

| Attack Point | Execution Trigger |
|--------------|-------------------|
| `setup.py` | `pip install` |
| `__init__.py` | `import package` |
| Entry points | Running console scripts |

**Example Attack Flow:**
1. Attacker publishes typosquatted package
2. User mistypes `pip install reuqests` (instead of requests)
3. setup.py runs malicious code
4. Backdoor installed

### Rust / crates.io

| Attack Point | Execution Trigger |
|--------------|-------------------|
| `build.rs` | `cargo build` |
| Proc macros | Compile time |
| Main code | Runtime |

**Example Attack Flow:**
1. Attacker compromises popular crate
2. Adds malicious build.rs
3. User runs `cargo build`
4. Build script harvests credentials

### Browser Extensions

| Attack Point | Execution Trigger |
|--------------|-------------------|
| Background script | Extension installed |
| Content scripts | Page loaded |
| Event listeners | User interaction |

**Example Attack Flow:**
1. Attacker publishes "productivity tool"
2. User installs extension
3. Background script monitors browsing
4. Cookies, passwords, crypto addresses stolen

## 📊 Real-World Incidents

| Year | Attack | Ecosystem | Impact |
|------|--------|-----------|--------|
| 2024 | xz utils backdoor | Linux | Near-miss SSH compromise |
| 2023 | PyTorch nightly | Python | Dependency confusion |
| 2022 | node-ipc | npm | Data deletion (protestware) |
| 2022 | ctx | Python | AWS credential theft |
| 2021 | ua-parser-js | npm | Cryptominer injection |
| 2021 | Codecov | Bash | CI secret theft |
| 2018 | event-stream | npm | Bitcoin theft |

## 🚀 Running the Demos

### Python Demo

```bash
cd python
python malicious_setup.py demo
```

### Rust Demo

```bash
cd rust
cat build.rs
# Or create a cargo project and run cargo build
```

### Browser Extension Demo

1. Open `chrome://extensions/`
2. Enable Developer mode
3. Load unpacked → select `browser-extensions/extension/`
4. Open DevTools Console to see simulated attacks

## 🛡️ Defense Strategies

### Package Vetting

```bash
# npm
npm audit
npx socket npm@package-name

# Python
pip-audit
pip download package-name --no-deps  # inspect before install

# Rust
cargo audit
cargo crev verify
```

### Lockfiles & Pinning

```bash
# npm - use package-lock.json
npm ci  # Install from lockfile only

# Python - use pip-compile or Poetry
pip install -r requirements.txt --require-hashes

# Rust - use Cargo.lock
cargo build --locked
```

### Sandboxing

```bash
# Run installations in containers
docker run -it --rm python pip install suspicious-package

# Use virtual environments
python -m venv test-env
source test-env/bin/activate
pip install package-to-test
```

### Private Registries

- npm Enterprise / Verdaccio
- PyPI mirrors with vetting
- Private crates.io mirrors
- Organization-only extension policies

## 📚 Further Reading

- [Socket.dev - Package Security](https://socket.dev/)
- [Snyk - Vulnerability Database](https://snyk.io/vuln/)
- [SLSA Framework](https://slsa.dev/)
- [Sigstore - Supply Chain Security](https://www.sigstore.dev/)
- [npm Security Best Practices](https://docs.npmjs.com/packages-and-modules/securing-your-code)

---

**Remember**: Every `install` command is arbitrary code execution. Treat it with the same caution as running a script from the internet!
