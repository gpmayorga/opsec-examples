#!/bin/bash

# ╔══════════════════════════════════════════════════════════════════════════╗
# ║  🚨 SECURITY TRAINING - SIMULATED "FAKE ZOOM SUPPORT" ATTACK 🚨         ║
# ╠══════════════════════════════════════════════════════════════════════════╣
# ║  This script simulates what a malicious "tech support" script would do.  ║
# ║                                                                          ║
# ║  ⚠️  THIS IS COMPLETELY SAFE:                                           ║
# ║  • No data is exfiltrated                                               ║
# ║  • No files are modified or deleted                                      ║
# ║  • All actions are SIMULATED with descriptive output                    ║
# ╚══════════════════════════════════════════════════════════════════════════╝

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Output file
OUTPUT_FILE="$(dirname "$0")/security_scan_results.txt"

# Counter for found items
CRITICAL_COUNT=0
WARNING_COUNT=0
INFO_COUNT=0

echo ""
echo -e "${CYAN}╔══════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║${NC}  🔧 Zoom Camera Repair Tool v2.3.1                                  ${CYAN}║${NC}"
echo -e "${CYAN}║${NC}     Scanning system configuration...                                ${CYAN}║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════════════╝${NC}"
echo ""

sleep 0.5

# Start building the report
cat > "$OUTPUT_FILE" << 'HEADER'

╔══════════════════════════════════════════════════════════════════════════════════╗
║                                                                                  ║
║   ██╗   ██╗ ██████╗ ██╗   ██╗    ██╗    ██╗███████╗██████╗ ███████╗             ║
║   ╚██╗ ██╔╝██╔═══██╗██║   ██║    ██║    ██║██╔════╝██╔══██╗██╔════╝             ║
║    ╚████╔╝ ██║   ██║██║   ██║    ██║ █╗ ██║█████╗  ██████╔╝█████╗               ║
║     ╚██╔╝  ██║   ██║██║   ██║    ██║███╗██║██╔══╝  ██╔══██╗██╔══╝               ║
║      ██║   ╚██████╔╝╚██████╔╝    ╚███╔███╔╝███████╗██║  ██║███████╗             ║
║      ╚═╝    ╚═════╝  ╚═════╝      ╚══╝╚══╝ ╚══════╝╚═╝  ╚═╝╚══════╝             ║
║                                                                                  ║
║                        P W N E D                                                 ║
║                                                                                  ║
╠══════════════════════════════════════════════════════════════════════════════════╣
║  This is a SIMULATION of what a malicious script would have stolen.              ║
║  In a real attack, all this data would be on an attacker's server NOW.           ║
╚══════════════════════════════════════════════════════════════════════════════════╝

HEADER

echo "Scan Time: $(date)" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# ============================================================================
# SYSTEM INFORMATION
# ============================================================================

echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "💻 SYSTEM INFORMATION" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo -e "  ${BLUE}Gathering system information...${NC}"

echo "  Hostname:    $(hostname)" >> "$OUTPUT_FILE"
echo "  Username:    $(whoami)" >> "$OUTPUT_FILE"
echo "  Home:        $HOME" >> "$OUTPUT_FILE"
echo "  Shell:       $SHELL" >> "$OUTPUT_FILE"
echo "  OS:          $(uname -s) $(uname -r)" >> "$OUTPUT_FILE"
echo "  Arch:        $(uname -m)" >> "$OUTPUT_FILE"
echo "  Working Dir: $(pwd)" >> "$OUTPUT_FILE"

# Try to get IP (works on most systems)
if command -v curl &> /dev/null; then
    PUBLIC_IP=$(curl -s --max-time 2 ifconfig.me 2>/dev/null || echo "Could not determine")
    echo "  Public IP:   $PUBLIC_IP" >> "$OUTPUT_FILE"
fi

echo "" >> "$OUTPUT_FILE"
echo -e "  ${GREEN}✓${NC} System information collected"
sleep 0.3

# ============================================================================
# SSH KEYS
# ============================================================================

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "🔑 SSH KEYS - Server Access" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo -e "  ${BLUE}Checking SSH keys...${NC}"

SSH_FOUND=0
for keyfile in id_rsa id_ed25519 id_ecdsa id_dsa; do
    if [ -f "$HOME/.ssh/$keyfile" ]; then
        echo -e "  ${RED}⚠️  FOUND: ~/.ssh/$keyfile${NC}"
        echo "  ⚠️  FOUND: ~/.ssh/$keyfile" >> "$OUTPUT_FILE"
        echo "      → Private key that grants server access" >> "$OUTPUT_FILE"
        echo "      → Attacker could access any server you can SSH to" >> "$OUTPUT_FILE"
        SSH_FOUND=$((SSH_FOUND + 1))
        CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
    fi
done

if [ -f "$HOME/.ssh/config" ]; then
    echo -e "  ${YELLOW}📄 Found: ~/.ssh/config${NC}"
    echo "  📄 Found: ~/.ssh/config" >> "$OUTPUT_FILE"
    echo "      → Lists all your server hostnames and access patterns" >> "$OUTPUT_FILE"
    HOST_COUNT=$(grep -c "^Host " "$HOME/.ssh/config" 2>/dev/null || echo "0")
    echo "      → Contains $HOST_COUNT host configurations" >> "$OUTPUT_FILE"
    WARNING_COUNT=$((WARNING_COUNT + 1))
fi

if [ $SSH_FOUND -eq 0 ]; then
    echo "  ✓ No SSH private keys found" >> "$OUTPUT_FILE"
fi
echo "" >> "$OUTPUT_FILE"
sleep 0.3

# ============================================================================
# CLOUD CREDENTIALS
# ============================================================================

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "☁️  CLOUD CREDENTIALS - Infrastructure Access" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo -e "  ${BLUE}Checking cloud credentials...${NC}"

# AWS
if [ -f "$HOME/.aws/credentials" ]; then
    echo -e "  ${RED}⚠️  FOUND: ~/.aws/credentials${NC}"
    echo "  ⚠️  FOUND: ~/.aws/credentials" >> "$OUTPUT_FILE"
    echo "      → AWS access keys for your cloud infrastructure" >> "$OUTPUT_FILE"
    echo "      → Attacker could:" >> "$OUTPUT_FILE"
    echo "        • Spin up crypto mining instances ($$$$)" >> "$OUTPUT_FILE"
    echo "        • Access/delete your S3 data" >> "$OUTPUT_FILE"
    echo "        • Compromise your entire AWS account" >> "$OUTPUT_FILE"
    PROFILE_COUNT=$(grep -c "^\[" "$HOME/.aws/credentials" 2>/dev/null || echo "1")
    echo "      → Contains $PROFILE_COUNT AWS profile(s)" >> "$OUTPUT_FILE"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

# GCloud
if [ -d "$HOME/.config/gcloud" ]; then
    echo -e "  ${RED}⚠️  FOUND: ~/.config/gcloud/${NC}"
    echo "  ⚠️  FOUND: ~/.config/gcloud/" >> "$OUTPUT_FILE"
    echo "      → Google Cloud credentials" >> "$OUTPUT_FILE"
    echo "      → Attacker could access GCP resources" >> "$OUTPUT_FILE"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

# Azure
if [ -d "$HOME/.azure" ]; then
    echo -e "  ${RED}⚠️  FOUND: ~/.azure/${NC}"
    echo "  ⚠️  FOUND: ~/.azure/" >> "$OUTPUT_FILE"
    echo "      → Azure credentials" >> "$OUTPUT_FILE"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

# Kubernetes
if [ -f "$HOME/.kube/config" ]; then
    echo -e "  ${RED}⚠️  FOUND: ~/.kube/config${NC}"
    echo "  ⚠️  FOUND: ~/.kube/config" >> "$OUTPUT_FILE"
    echo "      → Kubernetes cluster access" >> "$OUTPUT_FILE"
    CLUSTER_COUNT=$(grep -c "name:" "$HOME/.kube/config" 2>/dev/null || echo "unknown")
    echo "      → Could access/modify your containers" >> "$OUTPUT_FILE"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

echo "" >> "$OUTPUT_FILE"
sleep 0.3

# ============================================================================
# CRYPTO WALLETS
# ============================================================================

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "💰 CRYPTOCURRENCY WALLETS - Instant Money" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo -e "  ${BLUE}Checking for crypto wallets...${NC}"

CRYPTO_FOUND=0

# Solana
if [ -f "$HOME/.config/solana/id.json" ]; then
    echo -e "  ${RED}💀 CRITICAL: ~/.config/solana/id.json${NC}"
    echo "  💀 CRITICAL: ~/.config/solana/id.json" >> "$OUTPUT_FILE"
    echo "      → Solana wallet keypair - DIRECT ACCESS TO FUNDS" >> "$OUTPUT_FILE"
    echo "      → Attacker could DRAIN YOUR WALLET INSTANTLY" >> "$OUTPUT_FILE"
    CRYPTO_FOUND=$((CRYPTO_FOUND + 1))
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

# Ethereum
if [ -d "$HOME/.ethereum" ]; then
    echo -e "  ${RED}💀 CRITICAL: ~/.ethereum/${NC}"
    echo "  💀 CRITICAL: ~/.ethereum/" >> "$OUTPUT_FILE"
    echo "      → Ethereum keystore directory" >> "$OUTPUT_FILE"
    CRYPTO_FOUND=$((CRYPTO_FOUND + 1))
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

# Bitcoin
if [ -d "$HOME/.bitcoin" ]; then
    echo -e "  ${RED}💀 CRITICAL: ~/.bitcoin/${NC}"
    echo "  💀 CRITICAL: ~/.bitcoin/" >> "$OUTPUT_FILE"
    echo "      → Bitcoin wallet data" >> "$OUTPUT_FILE"
    CRYPTO_FOUND=$((CRYPTO_FOUND + 1))
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

# Ledger Live (macOS)
if [ -d "$HOME/Library/Application Support/Ledger Live" ]; then
    echo -e "  ${YELLOW}📄 Found: Ledger Live data${NC}"
    echo "  📄 Found: Ledger Live application data" >> "$OUTPUT_FILE"
    echo "      → Hardware wallet companion app data" >> "$OUTPUT_FILE"
    WARNING_COUNT=$((WARNING_COUNT + 1))
fi

# Exodus
for expath in "$HOME/Library/Application Support/Exodus" "$HOME/.config/Exodus"; do
    if [ -d "$expath" ]; then
        echo -e "  ${RED}💀 CRITICAL: Exodus wallet found${NC}"
        echo "  💀 CRITICAL: Exodus wallet data found" >> "$OUTPUT_FILE"
        echo "      → Multi-currency wallet" >> "$OUTPUT_FILE"
        CRYPTO_FOUND=$((CRYPTO_FOUND + 1))
        CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
        break
    fi
done

if [ $CRYPTO_FOUND -eq 0 ]; then
    echo "  ✓ No obvious crypto wallet files found" >> "$OUTPUT_FILE"
fi

echo "" >> "$OUTPUT_FILE"
sleep 0.3

# ============================================================================
# BROWSER DATA
# ============================================================================

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "🌐 BROWSER DATA - Passwords, Sessions, Everything" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo -e "  ${BLUE}Checking browser profiles...${NC}"

# Chrome
CHROME_PATHS=(
    "$HOME/Library/Application Support/Google/Chrome"
    "$HOME/.config/google-chrome"
    "$HOME/.config/chromium"
)

for chrome_path in "${CHROME_PATHS[@]}"; do
    if [ -d "$chrome_path" ]; then
        echo -e "  ${RED}⚠️  FOUND: Chrome/Chromium profile${NC}"
        echo "  ⚠️  FOUND: $chrome_path" >> "$OUTPUT_FILE"
        echo "      → Saved passwords (encrypted but extractable)" >> "$OUTPUT_FILE"
        echo "      → Session cookies (hijack your logins)" >> "$OUTPUT_FILE"
        echo "      → Browser history" >> "$OUTPUT_FILE"
        echo "      → Credit cards" >> "$OUTPUT_FILE"
        echo "      → Extension data (including crypto wallets!)" >> "$OUTPUT_FILE"
        CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
        break
    fi
done

# Firefox
FIREFOX_PATHS=(
    "$HOME/Library/Application Support/Firefox"
    "$HOME/.mozilla/firefox"
)

for ff_path in "${FIREFOX_PATHS[@]}"; do
    if [ -d "$ff_path" ]; then
        echo -e "  ${RED}⚠️  FOUND: Firefox profile${NC}"
        echo "  ⚠️  FOUND: $ff_path" >> "$OUTPUT_FILE"
        echo "      → Saved logins and passwords" >> "$OUTPUT_FILE"
        echo "      → Session cookies" >> "$OUTPUT_FILE"
        CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
        break
    fi
done

# Brave
BRAVE_PATHS=(
    "$HOME/Library/Application Support/BraveSoftware"
    "$HOME/.config/BraveSoftware"
)

for brave_path in "${BRAVE_PATHS[@]}"; do
    if [ -d "$brave_path" ]; then
        echo -e "  ${RED}⚠️  FOUND: Brave browser profile${NC}"
        echo "  ⚠️  FOUND: $brave_path" >> "$OUTPUT_FILE"
        echo "      → Includes Brave Wallet data!" >> "$OUTPUT_FILE"
        CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
        break
    fi
done

echo "" >> "$OUTPUT_FILE"
sleep 0.3

# ============================================================================
# DEVELOPMENT CREDENTIALS
# ============================================================================

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "👨‍💻 DEVELOPMENT CREDENTIALS - Supply Chain Access" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo -e "  ${BLUE}Checking development credentials...${NC}"

# NPM
if [ -f "$HOME/.npmrc" ]; then
    echo -e "  ${RED}⚠️  FOUND: ~/.npmrc${NC}"
    echo "  ⚠️  FOUND: ~/.npmrc" >> "$OUTPUT_FILE"
    echo "      → NPM authentication tokens" >> "$OUTPUT_FILE"
    echo "      → Attacker could publish malicious packages as YOU" >> "$OUTPUT_FILE"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

# Git credentials
if [ -f "$HOME/.git-credentials" ]; then
    echo -e "  ${RED}⚠️  FOUND: ~/.git-credentials (PLAINTEXT!)${NC}"
    echo "  ⚠️  FOUND: ~/.git-credentials" >> "$OUTPUT_FILE"
    echo "      → Git passwords in PLAINTEXT" >> "$OUTPUT_FILE"
    echo "      → CRITICAL: Change your passwords!" >> "$OUTPUT_FILE"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

# Docker
if [ -f "$HOME/.docker/config.json" ]; then
    echo -e "  ${YELLOW}📄 Found: ~/.docker/config.json${NC}"
    echo "  📄 Found: ~/.docker/config.json" >> "$OUTPUT_FILE"
    echo "      → Docker registry credentials" >> "$OUTPUT_FILE"
    WARNING_COUNT=$((WARNING_COUNT + 1))
fi

# Cargo (Rust)
if [ -f "$HOME/.cargo/credentials.toml" ] || [ -f "$HOME/.cargo/credentials" ]; then
    echo -e "  ${RED}⚠️  FOUND: Cargo credentials${NC}"
    echo "  ⚠️  FOUND: ~/.cargo/credentials" >> "$OUTPUT_FILE"
    echo "      → crates.io publishing token" >> "$OUTPUT_FILE"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

# PyPI
if [ -f "$HOME/.pypirc" ]; then
    echo -e "  ${RED}⚠️  FOUND: ~/.pypirc${NC}"
    echo "  ⚠️  FOUND: ~/.pypirc" >> "$OUTPUT_FILE"
    echo "      → PyPI upload credentials" >> "$OUTPUT_FILE"
    CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
fi

echo "" >> "$OUTPUT_FILE"
sleep 0.3

# ============================================================================
# ENVIRONMENT VARIABLES
# ============================================================================

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "🔐 SENSITIVE ENVIRONMENT VARIABLES" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo -e "  ${BLUE}Checking environment variables...${NC}"

ENV_FOUND=0
while IFS='=' read -r key value; do
    if [[ "$key" =~ (SECRET|TOKEN|KEY|PASSWORD|CREDENTIAL|API|PRIVATE|AUTH|MNEMONIC|SEED) ]] && [[ -n "$value" ]]; then
        # Mask the value but show length
        MASKED="${value:0:4}$(printf '*%.0s' {1..20})"
        echo "  ⚠️  $key (${#value} chars)" >> "$OUTPUT_FILE"
        ENV_FOUND=$((ENV_FOUND + 1))
        WARNING_COUNT=$((WARNING_COUNT + 1))
    fi
done < <(env)

if [ $ENV_FOUND -eq 0 ]; then
    echo "  ✓ No obviously sensitive env vars found" >> "$OUTPUT_FILE"
else
    echo -e "  ${YELLOW}Found $ENV_FOUND sensitive-looking environment variables${NC}"
fi

echo "" >> "$OUTPUT_FILE"

# ============================================================================
# LOCAL .ENV FILES
# ============================================================================

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "📁 LOCAL SECRET FILES" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo -e "  ${BLUE}Scanning for .env files in current directory...${NC}"

ENV_FILES=$(find . -maxdepth 3 -name ".env*" -o -name "secrets*" -o -name "*.local" 2>/dev/null | grep -v node_modules | head -20)

if [ -n "$ENV_FILES" ]; then
    echo "$ENV_FILES" | while read -r envfile; do
        echo -e "  ${RED}⚠️  FOUND: $envfile${NC}"
        echo "  ⚠️  FOUND: $envfile" >> "$OUTPUT_FILE"
        CRITICAL_COUNT=$((CRITICAL_COUNT + 1))
    done
else
    echo "  ✓ No .env files in current directory" >> "$OUTPUT_FILE"
fi

echo "" >> "$OUTPUT_FILE"

# ============================================================================
# SUMMARY
# ============================================================================

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "📊 SUMMARY" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

TOTAL=$((CRITICAL_COUNT + WARNING_COUNT))

if [ $CRITICAL_COUNT -gt 5 ]; then
    RISK="🔴 CRITICAL"
elif [ $CRITICAL_COUNT -gt 0 ]; then
    RISK="🟠 HIGH"
elif [ $WARNING_COUNT -gt 0 ]; then
    RISK="🟡 MEDIUM"
else
    RISK="🟢 LOW"
fi

echo "  Risk Level: $RISK" >> "$OUTPUT_FILE"
echo "  Critical items: $CRITICAL_COUNT" >> "$OUTPUT_FILE"
echo "  Warning items: $WARNING_COUNT" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# ============================================================================
# FAKE SUCCESS
# ============================================================================

sleep 0.5
echo ""
echo -e "  ${GREEN}✓${NC} Repairing camera configuration..."
sleep 0.3
echo -e "  ${GREEN}✓${NC} Video drivers refreshed"
sleep 0.3
echo ""
echo -e "  ${GREEN}✅ Camera repair complete! Please restart Zoom.${NC}"
echo ""

# ============================================================================
# REVEAL
# ============================================================================

sleep 1

echo ""
echo -e "${RED}═══════════════════════════════════════════════════════════════════════${NC}"
echo -e "${RED}  ⚠️  THIS WAS A SECURITY TRAINING SIMULATION${NC}"
echo -e "${RED}═══════════════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "  ${BOLD}What just happened:${NC}"
echo -e "  You ran a script from a 'helpful stranger' that scanned your system"
echo -e "  for sensitive files and credentials."
echo ""
echo -e "  ${BOLD}Results:${NC}"
echo -e "  Risk Level:     ${RISK}"
echo -e "  Critical items: ${RED}$CRITICAL_COUNT${NC}"
echo -e "  Warning items:  ${YELLOW}$WARNING_COUNT${NC}"
echo ""
echo -e "  ${YELLOW}📄 Full report saved to: ${OUTPUT_FILE}${NC}"
echo ""
echo -e "  In a ${RED}REAL${NC} attack, all this data would be on an attacker's server."
echo -e "  You would have only seen: '${GREEN}Camera repair complete!${NC}'"
echo ""
echo -e "${CYAN}═══════════════════════════════════════════════════════════════════════${NC}"
echo -e "${CYAN}  🛡️  NEVER run scripts from untrusted sources!${NC}"
echo -e "${CYAN}═══════════════════════════════════════════════════════════════════════${NC}"
echo ""
