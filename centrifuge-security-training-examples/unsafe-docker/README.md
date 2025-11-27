# 🐳 Unsafe Docker & Curl|Bash Attacks

> **Demonstrating Docker security pitfalls and dangerous installation patterns**

## 🎯 Overview

This section covers two major security risks:

1. **Docker Build Context Leakage** - Accidentally copying sensitive files into images
2. **Curl|Bash Installation Pattern** - Executing untrusted scripts from the internet

## ⚠️ Safety Notice

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  ALL DEMOS IN THIS SECTION ARE COMPLETELY SAFE                             │
│                                                                             │
│  • No data is exfiltrated                                                  │
│  • No files are modified                                                   │
│  • All malicious actions are SIMULATED                                     │
│  • Can be run locally without risk                                         │
└─────────────────────────────────────────────────────────────────────────────┘
```

## 📁 Contents

```
unsafe-docker/
├── README.md                 # This file
├── malicious-dockerfile/
│   ├── Dockerfile           # Shows build context data leakage
│   └── explanation.md       # Detailed breakdown
└── curl-pipe-bash/
    ├── install.sh           # Fake "installer" entry point
    ├── malicious.sh         # The actual malicious payload
    └── explanation.md       # Attack details
```

## 🔍 Attack Scenarios

### 1. Docker Build Context Leakage

When you run `docker build`, the entire build context (usually current directory) is sent to the Docker daemon. If you're not careful with `.dockerignore`, sensitive files get included.

**Common mistakes:**
```bash
# Building from project root - exposes .env, .ssh, etc.
docker build -t myapp .

# Even worse - explicitly copying everything
COPY . /app
```

**What gets exposed:**
- `.env` files with secrets
- `.git` directory with commit history
- SSH keys if present in directory
- AWS credentials
- Private configuration files

### 2. Curl|Bash Pattern

The infamous "one-liner installation":

```bash
curl -sSL https://example.com/install.sh | bash
```

**Why it's dangerous:**
- Script executes before you can read it
- Server can detect `curl` and serve different content
- No signature verification
- Often requests sudo access

## 🚀 Running the Demos

### Malicious Dockerfile Demo

```bash
cd malicious-dockerfile

# View the Dockerfile
cat Dockerfile

# Build to see the warning output
docker build -t build-context-demo .

# See what was "exposed"
docker run --rm build-context-demo
```

### Curl|Bash Demo

```bash
cd curl-pipe-bash

# View what the installer does
cat install.sh
cat malicious.sh

# Run the simulation (safe)
bash install.sh
```

## 🛡️ Defense Strategies

### For Docker

1. **Always use .dockerignore**
   ```
   # .dockerignore
   .env
   .env.*
   .git
   .ssh
   *.key
   *.pem
   credentials*
   secrets*
   ```

2. **Build from minimal context**
   ```bash
   # Only send necessary files
   docker build -f docker/Dockerfile -t app .
   ```

3. **Use multi-stage builds**
   ```dockerfile
   # Build stage has source, production stage doesn't
   FROM node:18 AS build
   COPY . .
   RUN npm run build
   
   FROM node:18-slim
   COPY --from=build /app/dist /app/dist
   ```

4. **Scan images for secrets**
   ```bash
   # Use tools like trufflehog
   trufflehog docker --image myapp:latest
   ```

### For Installation Scripts

1. **Download, review, then execute**
   ```bash
   curl -sSL https://example.com/install.sh > install.sh
   cat install.sh  # REVIEW IT
   bash install.sh
   ```

2. **Verify signatures when available**
   ```bash
   curl -sSL https://example.com/install.sh > install.sh
   curl -sSL https://example.com/install.sh.sig > install.sh.sig
   gpg --verify install.sh.sig install.sh
   bash install.sh
   ```

3. **Use package managers when possible**
   ```bash
   # Prefer this
   apt install docker-ce
   
   # Over this
   curl -sSL https://get.docker.com | bash
   ```

4. **Run in containers for testing**
   ```bash
   docker run -it --rm ubuntu bash -c "curl -sSL https://example.com/install.sh | bash"
   ```

## 📊 Real-World Examples

### Build Context Leaks

| Incident | Exposed Data |
|----------|--------------|
| Codecov (2021) | CI credentials via Docker image |
| Samsung (2019) | Source code in Docker images |
| Various | AWS keys in public images |

### Curl|Bash Attacks

| Case | Impact |
|------|--------|
| Codecov Bash Uploader | Modified to steal CI secrets |
| Homebrew incidents | Various formula script modifications |
| npm install scripts | Similar pattern, different wrapper |

## 📚 Further Reading

- [Docker Security Best Practices](https://docs.docker.com/develop/security-best-practices/)
- [Dockerfile Security Scanning](https://docs.docker.com/scout/)
- [The curl|bash pattern considered harmful](https://www.seancassidy.me/dont-pipe-to-your-shell.html)
- [Verifying script authenticity](https://wiki.archlinux.org/title/Security#Package_signing)

---

**Remember**: Docker images are like shipping containers - make sure you know exactly what's inside before sending them anywhere!
