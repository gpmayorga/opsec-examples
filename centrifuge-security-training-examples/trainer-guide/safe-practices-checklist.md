# 🛡️ Safe Practices Checklist

> **A practical security guide for developers**

Print this checklist and keep it at your desk!

---

## 📦 Package Installation Safety

### Before Running `npm install` / `pip install` / `cargo add`

- [ ] **Check the package name** - Is it exactly right? (not a typosquat)
- [ ] **Verify the publisher** - Is it the official maintainer?
- [ ] **Check download count** - Does it match expectations?
- [ ] **Review recent updates** - Any suspicious changes?
- [ ] **Look at the source** - Check GitHub for postinstall scripts

### For New Dependencies

```bash
# NPM: Download and inspect before installing
npm pack package-name
tar -xzf package-name-*.tgz
cat package/package.json  # Check scripts section

# Python: Use pip download
pip download package-name --no-deps
unzip package-name-*.whl -d inspect/
cat inspect/setup.py  # If present

# Or use virtual environments
python -m venv test-env
source test-env/bin/activate
pip install package-name
# Test, then deactivate and delete if suspicious
```

### Red Flags in Packages 🚩

- [ ] Package name similar to popular package (typosquatting)
- [ ] Very recent first publish with few downloads
- [ ] postinstall/preinstall scripts that run commands
- [ ] Obfuscated or minified JavaScript in install scripts
- [ ] Requests for sudo/admin during install

---

## 🖥️ Terminal & Command Safety

### Never Run Commands You Don't Understand

- [ ] **Read scripts before running** - `cat script.sh` first
- [ ] **Don't pipe to bash** - `curl ... | bash` is dangerous
- [ ] **Be suspicious of urgency** - "Run this NOW to fix..."
- [ ] **Verify the source** - Is this really from IT/Support?

### Safe Pattern for Downloaded Scripts

```bash
# 1. Download first
curl -sSL https://example.com/install.sh > install.sh

# 2. Review the contents
cat install.sh
# Or: less install.sh

# 3. Look for red flags
grep -E "curl|wget|sudo|bashrc|crontab|base64" install.sh

# 4. Only then execute (if safe)
bash install.sh
```

### Verify Requests for Terminal Access

- [ ] Is this person actually from the team they claim?
- [ ] Can I verify through a different channel (Slack, email)?
- [ ] Does this request make sense for the problem?
- [ ] Why do they need sudo/admin access?

---

## 🐳 Docker Security

### Always Use .dockerignore

Create a `.dockerignore` file in every project:

```
# Secrets
.env
.env.*
*.key
*.pem
credentials*
secrets*

# Version control
.git
.gitignore

# Dependencies
node_modules
vendor

# Editor
.idea
.vscode
```

### Docker Build Best Practices

- [ ] **Never use `COPY . .`** without .dockerignore
- [ ] **Use multi-stage builds** to minimize final image
- [ ] **Scan images for secrets** before pushing
- [ ] **Don't store secrets in ENV** - use build-time secrets

```bash
# Scan for secrets before pushing
docker build -t myapp .
trufflehog docker --image myapp:latest
```

---

## 🔌 Browser Extension Safety

### Before Installing

- [ ] Is this from a trusted developer?
- [ ] Does it need ALL those permissions?
- [ ] Is the source code available?
- [ ] Check reviews for red flags

### Permission Red Flags 🚩

- [ ] "Read and change all your data on websites you visit"
- [ ] "Read and modify clipboard"
- [ ] "Access your tabs and browsing activity"
- [ ] "Manage your downloads"

### Ongoing Hygiene

- [ ] **Audit monthly** - Remove extensions you don't use
- [ ] **Separate profiles** - Financial activities in clean profile
- [ ] **Watch for behavior changes** - New popups, slowness?

---

## 💰 Cryptocurrency Safety

### Transaction Safety

- [ ] **Always verify addresses** after pasting
- [ ] Compare **first 6 and last 6** characters
- [ ] **Use hardware wallet** for large amounts
- [ ] **Enable address whitelisting** on exchanges

### Wallet Security

- [ ] **Hardware wallet** for significant holdings
- [ ] **Never store seed phrases digitally**
- [ ] **Separate browser profile** for crypto activities
- [ ] **Minimal browser extensions** in crypto profile

### Clipboard Hygiene

- [ ] Use clipboard manager to check history
- [ ] Verify pasted addresses match copied ones
- [ ] Consider QR codes instead of copy/paste

---

## 🔐 Credential Safety

### Environment Variables

- [ ] **Never commit .env files** - add to .gitignore
- [ ] **Use secret managers** for production
- [ ] **Rotate regularly** - especially after incidents
- [ ] **Minimal scope** - only necessary permissions

### SSH Keys

- [ ] **Use passphrases** on private keys
- [ ] **Use ed25519** (not RSA) for new keys
- [ ] **Separate keys** for different services
- [ ] **Audit authorized_keys** regularly

### API Keys

- [ ] **Minimal permissions** - principle of least privilege
- [ ] **Short expiration** where possible
- [ ] **Never in version control** - use secret managers
- [ ] **Monitor for exposure** - GitHub secret scanning

---

## 🔍 Red Flags Quick Reference

### In Messages/Requests

🚩 "Paste this in your terminal to fix..."
🚩 "Urgent: Run this immediately"
🚩 "I'm from IT/Security team" (unverified)
🚩 "Just install this package to help debug"
🚩 "Clone my repo and run the setup script"

### In Scripts

🚩 `curl ... | bash` or `wget ... | sh`
🚩 `eval $(echo "base64..." | base64 -d)`
🚩 Modifying `~/.bashrc` or `~/.zshrc`
🚩 Adding cron jobs
🚩 Accessing `~/.ssh` or `~/.aws`
🚩 Disabling security features

### In Packages

🚩 Postinstall scripts with network access
🚩 Recently created with few downloads
🚩 Name similar to popular package
🚩 Unmaintained/abandoned author
🚩 Requests sudo during install

---

## ✅ Daily Security Habits

### Start of Day

- [ ] Check for security advisories in your dependencies
- [ ] Review any pending dependency updates

### During Development

- [ ] Vet new dependencies before adding
- [ ] Use sandboxed environments for unknown code
- [ ] Don't commit secrets

### End of Day

- [ ] Lock workstation
- [ ] No sensitive data in clipboard
- [ ] Close unnecessary browser tabs

### Weekly

- [ ] Review installed browser extensions
- [ ] Check for exposed secrets in repos
- [ ] Update local dependencies

### Monthly

- [ ] Rotate any compromised credentials
- [ ] Audit API keys and tokens
- [ ] Review SSH authorized_keys

---

## 📞 When In Doubt

### Ask These Questions

1. Do I understand what this command/script does?
2. Am I being pressured to act quickly?
3. Can I verify this request through another channel?
4. What's the worst case if this is malicious?
5. Can I run this in an isolated environment first?

### If You Suspect Compromise

1. **Don't panic** - but act quickly
2. **Disconnect from network** (if severe)
3. **Report to security team**
4. **Document what happened**
5. **Don't destroy evidence**

### Security Team Contact

```
[Add your organization's security contact here]
security@company.com
#security-incidents Slack channel
```

---

## 📚 Resources

### Tools

- **npm audit** - Check npm dependencies
- **pip-audit** - Check Python dependencies
- **cargo-audit** - Check Rust dependencies
- **trufflehog** - Scan for secrets
- **dive** - Inspect Docker layers

### Learning

- [OWASP Developer Guide](https://owasp.org/www-project-developer-guide/)
- [Google Security Blog](https://security.googleblog.com/)
- [Socket.dev](https://socket.dev/) - Package security

### Stay Updated

- [tl;dr sec newsletter](https://tldrsec.com/)
- [@SockPuppets](https://twitter.com/SockPuppets) - Supply chain security
- [GitHub Security Advisories](https://github.com/advisories)

---

*"Security is not a product, but a process."* — Bruce Schneier

**Keep this checklist handy and stay safe! 🛡️**
