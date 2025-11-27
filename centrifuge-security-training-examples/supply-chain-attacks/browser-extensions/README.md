# 🔌 Browser Extension Supply Chain Attacks

> **Understanding the risks of malicious browser extensions**

## 🎯 Overview

Browser extensions are one of the most dangerous attack vectors because they:
- Have access to everything you do in the browser
- Can read and modify any webpage
- Can access your cookies, history, and passwords
- Often get acquired and turned malicious after gaining trust

## ⚠️ Safety Notice

The extension in this demo is completely safe and only logs simulated attacks to the console.

## 📁 Contents

```
browser-extensions/
├── README.md           # This file
└── extension/
    ├── manifest.json   # Extension manifest with suspicious permissions
    ├── background.js   # Simulated malicious background script
    └── README.md       # Detailed extension documentation
```

## 🔍 Attack Scenarios

### 1. Extension Acquisition Attack

1. Developer creates popular, legitimate extension
2. Attacker offers to buy the extension
3. Developer sells (often for significant money)
4. Attacker pushes malicious update to all users

**Real Example**: The Great Suspender (2+ million users)

### 2. Permission Creep

1. Extension initially requests minimal permissions
2. Update adds new "features" requiring more permissions
3. Users approve without reviewing
4. Malicious code activates

### 3. Supply Chain Compromise

1. Extension uses third-party libraries
2. Attacker compromises the library
3. All extensions using it become malicious

### 4. Store Phishing

1. Attacker clones popular extension
2. Slight name variation (typosquatting)
3. Users install fake version
4. Credentials stolen

## 🎓 Training Exercise

### Load the Demo Extension

1. Open `chrome://extensions/`
2. Enable "Developer mode"
3. Click "Load unpacked"
4. Select the `extension/` folder

### Observe Simulated Attacks

Open DevTools (F12) and watch the Console as you browse.

### Discussion Points

1. What permissions does this extension request?
2. Does it need all of them for "productivity"?
3. How would you know if it was exfiltrating data?
4. What's the difference between normal and malicious behavior?

## 🛡️ Defense Strategies

| Strategy | Implementation |
|----------|----------------|
| **Minimal extensions** | Only install what you truly need |
| **Permission review** | Check what each extension can access |
| **Separate profiles** | Financial activities in extension-free profile |
| **Regular audits** | Review installed extensions monthly |
| **Hardware wallets** | For cryptocurrency, immune to browser attacks |

## 📚 See Also

- [extension/README.md](extension/README.md) - Detailed attack documentation
- [Manifest.json Analysis](extension/manifest.json) - Permission red flags

---

**Key Takeaway**: Treat browser extension installation like giving someone the keys to your house - they can see everything!
