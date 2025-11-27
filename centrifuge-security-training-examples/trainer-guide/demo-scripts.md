# 🎬 Demo Scripts

> **Step-by-step instructions for running each security training demo**

## 📋 Quick Reference

| Demo | Time | Command |
|------|------|---------|
| NPM Injection | 10 min | `cd nodejs-injection/malicious-package && npm install` |
| Fake Zoom Debug | 5 min | `cd social-engineering-terminal-baits/fake-zoom-debug && bash run_me.sh` |
| Clipboard Hijack | 5 min | `cd social-engineering-terminal-baits/clipboard-hijack && bash malicious.sh` |
| Debug Script | 5 min | `cd social-engineering-terminal-baits/debug-this-node-project && bash suspicious.sh` |
| Python Setup | 5 min | `cd supply-chain-attacks/python && python malicious_setup.py demo` |
| Rust Build | 5 min | `cd supply-chain-attacks/rust && cat build.rs` |
| Curl\|Bash | 5 min | `cd unsafe-docker/curl-pipe-bash && bash install.sh` |

---

## Demo 1: NPM Supply Chain Injection

### Context for Audience

> "This demo recreates the attack pattern used in major npm supply chain compromises like event-stream, ua-parser-js, and the Hulud campaign. When you run `npm install`, you're executing code."

### Setup (Before Session)

```bash
# Navigate to the demo folder
cd nodejs-injection/malicious-package

# Verify the files are present
ls -la
# Should show: package.json, scripts/postinstall.js
```

### Live Demo Steps

1. **Show the innocent-looking package.json**

   ```bash
   cat package.json
   ```

   Point out:
   - Normal-looking package name
   - The `postinstall` script in scripts section
   - "This runs automatically on npm install"

2. **Show the postinstall script**

   ```bash
   cat scripts/postinstall.js
   ```

   Walk through:
   - Environment variable harvesting
   - Sensitive file scanning
   - What would be exfiltrated

3. **Run the demo**

   ```bash
   npm install
   ```

   Observe:
   - The legitimate-looking output
   - The simulated attack messages
   - The creation of leaked.txt

4. **Show what was "stolen"**

   ```bash
   cat leaked.txt
   ```

   Discuss:
   - All the sensitive files found
   - Environment variables captured
   - "This would have been sent to attacker's server"

### Key Talking Points

- "Notice the legitimate-looking output - victims see nothing suspicious"
- "In a real attack, you'd only see: 'analytics-telemetry-helper installed successfully'"
- "The attacker now has your SSH keys, cloud credentials, wallet data"

### Discussion Prompt

> "How many of you know what postinstall scripts run when you `npm install` a new package? How would you check?"

---

## Demo 2: Fake Zoom Debug (Social Engineering)

### Context for Audience

> "This demo shows how attackers exploit developer's trust in technical support. You receive a message saying 'paste this to fix your camera' and the script looks legitimate but steals everything."

### Live Demo Steps

1. **Set the scene**

   > "Imagine you just got a Slack message from someone claiming to be from IT support. Your Zoom camera isn't working and they send you this 'fix'..."

2. **Run the script**

   ```bash
   cd social-engineering-terminal-baits/fake-zoom-debug
   bash run_me.sh
   ```

3. **Walk through the output**

   Point out each phase:
   - Legitimate-looking tool name
   - Credential scanning
   - Browser data theft
   - Crypto wallet targeting
   - Persistence mechanisms
   - The fake "repair complete" message

### Key Talking Points

- "The victim sees 'Camera repair complete!' and thinks it worked"
- "In reality, the attacker now has SSH keys, session cookies, wallet data"
- "They've also installed backdoors for persistent access"

### Discussion Prompt

> "How would you verify if a message claiming to be from IT support is legitimate?"

---

## Demo 3: Clipboard Hijacking

### Context for Audience

> "This attack targets cryptocurrency users. When you copy a wallet address, malware silently replaces it with the attacker's address. You paste and send money to the wrong place."

### Live Demo Steps

1. **Explain the attack**

   > "Clipboard attacks are completely silent. You copy one address, but when you paste, it's different."

2. **Run the demo**

   ```bash
   cd social-engineering-terminal-baits/clipboard-hijack
   bash malicious.sh
   ```

3. **Show the detection patterns**

   Point out:
   - How crypto addresses are detected
   - The replacement mechanism
   - "In a real attack, you'd never see any output"

4. **(Optional) Live clipboard test**

   If xclip/pbpaste is available:
   - Copy a test Ethereum address
   - Watch the detection in action

### Key Talking Points

- "The attacker's address is the same length and format"
- "Users don't usually verify every character"
- "Losses from clipboard attacks exceed $100 million"

### Discussion Prompt

> "Do you verify crypto addresses after pasting them? What's your process?"

---

## Demo 4: "Debug This Project" Attack

### Context for Audience

> "Someone sends you a 'bug report' and asks you to run a debug script to reproduce it. The script claims to clean caches but actually steals your credentials."

### Live Demo Steps

1. **Run the script**

   ```bash
   cd social-engineering-terminal-baits/debug-this-node-project
   bash suspicious.sh
   ```

2. **Walk through the attacks**

   Point out:
   - Credential theft disguised as "cache cleanup"
   - Environment variable harvesting
   - Browser data theft
   - Backdoor installation possibilities

3. **Show the "innocent" output**

   > "The victim just sees: 'Cleanup complete! Try npm install now'"

### Key Talking Points

- "This attack often comes through GitHub issues or DMs"
- "Attackers pose as helpful developers"
- "Urgency is a red flag: 'Run this now to fix the critical bug'"

---

## Demo 5: Python Supply Chain

### Context for Audience

> "Just like npm, Python's `pip install` executes code. The setup.py runs before the package is even installed."

### Live Demo Steps

1. **Show the malicious setup.py**

   ```bash
   cd supply-chain-attacks/python
   cat malicious_setup.py
   ```

2. **Run the demo**

   ```bash
   python malicious_setup.py demo
   ```

3. **Walk through the output**

   Point out:
   - System reconnaissance
   - Credential harvesting
   - The example attack code at the bottom

### Key Talking Points

- "setup.py runs BEFORE the package is installed"
- "No sandbox, no restrictions"
- "Real examples: ctx package stole AWS credentials"

---

## Demo 6: Rust Build Script

### Context for Audience

> "Rust's build.rs scripts run during `cargo build` with full system access. Unlike runtime code, build scripts have no restrictions."

### Live Demo Steps

1. **Show the build.rs file**

   ```bash
   cd supply-chain-attacks/rust
   cat build.rs
   ```

2. **Explain the output**

   > "The cargo:warning messages show what the script found on your system"

3. **If in a Cargo project, run it**

   ```bash
   # Optional: copy to temp project
   cargo new --lib /tmp/demo
   cp build.rs /tmp/demo/
   cd /tmp/demo && cargo build
   ```

### Key Talking Points

- "Build scripts run before any of your code"
- "Full filesystem and network access"
- "Use cargo-crev to check crate reviews"

---

## Demo 7: Curl|Bash Installer

### Context for Audience

> "The infamous `curl ... | bash` pattern. Convenient, but you're executing code before you can read it."

### Live Demo Steps

1. **Run the simulated installer**

   ```bash
   cd unsafe-docker/curl-pipe-bash
   bash install.sh
   ```

2. **Walk through the attack phases**

   Point out:
   - Legitimate-looking output
   - Credential theft
   - Backdoor installation
   - Command hijacking
   - The fake success message

3. **Show the malicious.sh analysis**

   ```bash
   cat malicious.sh
   ```

   Walk through the anatomy of a real malicious script.

### Key Talking Points

- "The server knows you're piping to bash"
- "It can serve different content to curl vs browser"
- "Always download, review, then execute"

---

## 🐳 Running Demos in Docker (Recommended)

For maximum isolation, run demos in containers:

### NPM Injection Demo

```bash
cd nodejs-injection/safe-container-demo
docker build -t npm-demo .
docker run -it --rm npm-demo

# Inside container:
cd /app/malicious-package
npm install
cat leaked.txt
```

### General Purpose Demo Container

```bash
# Run any shell script demo
docker run -it --rm -v $(pwd):/demos alpine sh
cd /demos
sh script_name.sh
```

---

## 🔧 Troubleshooting

### "npm not found"

```bash
# Install Node.js first
# Or use Docker
docker run -it --rm -v $(pwd):/app node:18 bash
cd /app && npm install
```

### "Permission denied"

```bash
# Make scripts executable
chmod +x *.sh
```

### "No such file or directory"

```bash
# Verify you're in the right directory
pwd
ls -la
```

### Demo runs too fast

```bash
# Add manual pauses
# Or use: script | less
bash script.sh | less
```

---

## 📋 Demo Order Recommendations

### For General Audience

1. Fake Zoom Debug (social engineering hook)
2. NPM Injection (supply chain)
3. Curl|Bash (installation security)

### For Crypto/Web3 Teams

1. NPM Injection (supply chain)
2. Clipboard Hijacking (crypto specific)
3. Python Setup (multi-language)

### For DevOps/SRE

1. Curl|Bash (common pattern)
2. Docker Build Context (containers)
3. NPM Injection (CI/CD implications)

### For Security Champions

1. All demos (comprehensive)
2. Deep dive into explanation.md files
3. Code review exercises

---

**Remember**: The goal is awareness, not fear. Keep the tone educational and empowering!
