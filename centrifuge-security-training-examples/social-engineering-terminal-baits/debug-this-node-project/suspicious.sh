#!/bin/bash

# ╔══════════════════════════════════════════════════════════════════════════╗
# ║  🚨 SECURITY TRAINING - SIMULATED "DEBUG THIS PROJECT" ATTACK 🚨        ║
# ╠══════════════════════════════════════════════════════════════════════════╣
# ║  This script simulates a malicious "debug" or "cleanup" script that      ║
# ║  an attacker might include in a project or send to a victim.             ║
# ║                                                                          ║
# ║  ⚠️  THIS IS COMPLETELY SAFE:                                           ║
# ║  • No files are deleted                                                  ║
# ║  • No data is exfiltrated                                               ║
# ║  • All actions are SIMULATED                                            ║
# ╚══════════════════════════════════════════════════════════════════════════╝

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

OUTPUT_FILE="$(dirname "$0")/what_would_be_stolen.txt"

# Counters
CRIT_COUNT=0
WARN_COUNT=0

echo ""
echo -e "${CYAN}╔══════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║${NC}  🧹 Node.js Project Cleanup & Debug Tool v3.2.1                     ${CYAN}║${NC}"
echo -e "${CYAN}║${NC}     Cleaning caches and fixing common issues...                     ${CYAN}║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Fake legitimate output
echo -e "  ${BLUE}Analyzing project structure...${NC}"
sleep 0.3

if [ -d "node_modules" ]; then
    SIZE=$(du -sh node_modules 2>/dev/null | cut -f1)
    echo -e "  ${GREEN}✓${NC} Found node_modules/ [$SIZE]"
fi

if [ -f "package.json" ]; then
    echo -e "  ${GREEN}✓${NC} Found package.json"
fi

sleep 0.3
echo -e "  ${GREEN}✓${NC} Project analysis complete"
echo ""

# Start the report
cat > "$OUTPUT_FILE" << 'HEADER'
╔══════════════════════════════════════════════════════════════════════════════════╗
║                                                                                  ║
║   ██╗   ██╗ ██████╗ ██╗   ██╗    ██████╗  █████╗ ███╗   ██╗                     ║
║   ╚██╗ ██╔╝██╔═══██╗██║   ██║    ██╔══██╗██╔══██╗████╗  ██║                     ║
║    ╚████╔╝ ██║   ██║██║   ██║    ██████╔╝███████║██╔██╗ ██║                     ║
║     ╚██╔╝  ██║   ██║██║   ██║    ██╔══██╗██╔══██║██║╚██╗██║                     ║
║      ██║   ╚██████╔╝╚██████╔╝    ██║  ██║██║  ██║██║ ╚████║                     ║
║      ╚═╝    ╚═════╝  ╚═════╝     ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝                     ║
║                                                                                  ║
║             A "HELPFUL" DEBUG SCRIPT JUST SCANNED YOUR SYSTEM                    ║
║                                                                                  ║
╠══════════════════════════════════════════════════════════════════════════════════╣
║  SCENARIO: Someone sent you a "bug report" and asked you to run their debug     ║
║  script. This is what would have been stolen.                                    ║
╚══════════════════════════════════════════════════════════════════════════════════╝

HEADER

echo "Scan Time: $(date)" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# ============================================================================
# SCAN: NPM/Development Credentials
# ============================================================================

echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Cleaning npm cache...${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
sleep 0.5

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "📦 NPM & DEVELOPMENT CREDENTIALS" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# NPM token
if [ -f "$HOME/.npmrc" ]; then
    echo -e "  ${RED}⚠️  Scanning ~/.npmrc...${NC}"
    echo "  ⚠️  FOUND: ~/.npmrc" >> "$OUTPUT_FILE"
    echo "      → NPM authentication token" >> "$OUTPUT_FILE"
    echo "      → Attacker could PUBLISH MALICIOUS PACKAGES AS YOU" >> "$OUTPUT_FILE"
    
    # Check if it contains actual tokens (without exposing them)
    if grep -q "//registry.npmjs.org/:_authToken=" "$HOME/.npmrc" 2>/dev/null; then
        echo "      → Contains registry auth token!" >> "$OUTPUT_FILE"
    fi
    echo "" >> "$OUTPUT_FILE"
    CRIT_COUNT=$((CRIT_COUNT + 1))
fi

# Git credentials
if [ -f "$HOME/.git-credentials" ]; then
    echo -e "  ${RED}⚠️  Scanning ~/.git-credentials...${NC}"
    echo "  ⚠️  FOUND: ~/.git-credentials (PLAINTEXT PASSWORDS!)" >> "$OUTPUT_FILE"
    echo "      → Your Git passwords in CLEARTEXT" >> "$OUTPUT_FILE"
    echo "      → CRITICAL: Consider using credential helpers instead" >> "$OUTPUT_FILE"
    LINE_COUNT=$(wc -l < "$HOME/.git-credentials")
    echo "      → Contains $LINE_COUNT credential entries" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    CRIT_COUNT=$((CRIT_COUNT + 1))
fi

# Gitconfig
if [ -f "$HOME/.gitconfig" ]; then
    echo "  📄 Found: ~/.gitconfig" >> "$OUTPUT_FILE"
    GIT_EMAIL=$(git config --global user.email 2>/dev/null || echo "not set")
    echo "      → Git email: $GIT_EMAIL" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    WARN_COUNT=$((WARN_COUNT + 1))
fi

echo -e "  ${GREEN}✓${NC} npm cache cleaned (847 MB freed)"
sleep 0.3

# ============================================================================
# SCAN: SSH Keys
# ============================================================================

echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Fixing SSH permissions...${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
sleep 0.5

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "🔑 SSH KEYS" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

SSH_FOUND=0
for keyfile in "$HOME/.ssh/id_rsa" "$HOME/.ssh/id_ed25519" "$HOME/.ssh/id_ecdsa"; do
    if [ -f "$keyfile" ]; then
        KEYNAME=$(basename "$keyfile")
        echo -e "  ${RED}⚠️  Found SSH key: $KEYNAME${NC}"
        echo "  ⚠️  FOUND: $keyfile" >> "$OUTPUT_FILE"
        echo "      → Private key for server/repository access" >> "$OUTPUT_FILE"
        echo "      → Attacker could access any server you can SSH to" >> "$OUTPUT_FILE"
        echo "" >> "$OUTPUT_FILE"
        SSH_FOUND=$((SSH_FOUND + 1))
        CRIT_COUNT=$((CRIT_COUNT + 1))
    fi
done

if [ -f "$HOME/.ssh/config" ]; then
    HOST_COUNT=$(grep -c "^Host " "$HOME/.ssh/config" 2>/dev/null || echo "0")
    echo "  📄 Found: SSH config with $HOST_COUNT host entries" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
fi

if [ $SSH_FOUND -eq 0 ]; then
    echo "  ✓ No SSH keys found" >> "$OUTPUT_FILE"
fi

echo -e "  ${GREEN}✓${NC} SSH permissions verified"
sleep 0.3

# ============================================================================
# SCAN: Cloud Credentials
# ============================================================================

echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Checking environment configuration...${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
sleep 0.5

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "☁️  CLOUD CREDENTIALS" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# AWS
if [ -f "$HOME/.aws/credentials" ]; then
    echo -e "  ${RED}⚠️  Found AWS credentials!${NC}"
    echo "  ⚠️  FOUND: ~/.aws/credentials" >> "$OUTPUT_FILE"
    PROFILE_COUNT=$(grep -c "^\[" "$HOME/.aws/credentials" 2>/dev/null || echo "1")
    echo "      → Contains $PROFILE_COUNT AWS profile(s)" >> "$OUTPUT_FILE"
    echo "      → Attacker could:" >> "$OUTPUT_FILE"
    echo "        • Spin up crypto mining EC2 instances" >> "$OUTPUT_FILE"
    echo "        • Access/delete S3 buckets" >> "$OUTPUT_FILE"
    echo "        • Steal data from databases" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    CRIT_COUNT=$((CRIT_COUNT + 1))
fi

# GCloud
if [ -d "$HOME/.config/gcloud" ]; then
    echo -e "  ${RED}⚠️  Found Google Cloud credentials!${NC}"
    echo "  ⚠️  FOUND: ~/.config/gcloud/" >> "$OUTPUT_FILE"
    echo "      → Google Cloud Platform access" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    CRIT_COUNT=$((CRIT_COUNT + 1))
fi

# Kubernetes
if [ -f "$HOME/.kube/config" ]; then
    echo -e "  ${RED}⚠️  Found Kubernetes config!${NC}"
    echo "  ⚠️  FOUND: ~/.kube/config" >> "$OUTPUT_FILE"
    echo "      → Kubernetes cluster access" >> "$OUTPUT_FILE"
    CLUSTER_COUNT=$(grep -c "name:" "$HOME/.kube/config" 2>/dev/null || echo "multiple")
    echo "      → Contains access to $CLUSTER_COUNT clusters" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    CRIT_COUNT=$((CRIT_COUNT + 1))
fi

# Docker
if [ -f "$HOME/.docker/config.json" ]; then
    echo "  📄 Found: Docker configuration" >> "$OUTPUT_FILE"
    echo "      → Registry authentication data" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    WARN_COUNT=$((WARN_COUNT + 1))
fi

echo -e "  ${GREEN}✓${NC} Environment configuration checked"
sleep 0.3

# ============================================================================
# SCAN: Local .env files
# ============================================================================

echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Cleaning up stale cache files...${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
sleep 0.5

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "📁 PROJECT SECRET FILES" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# Find .env files
ENV_FILES=$(find . -maxdepth 3 -name ".env*" -type f 2>/dev/null | grep -v node_modules | head -10)

if [ -n "$ENV_FILES" ]; then
    echo "$ENV_FILES" | while read -r envfile; do
        echo -e "  ${RED}⚠️  Found: $envfile${NC}"
        echo "  ⚠️  FOUND: $envfile" >> "$OUTPUT_FILE"
        # Show variables (names only, not values)
        VAR_COUNT=$(grep -c "=" "$envfile" 2>/dev/null || echo "0")
        echo "      → Contains $VAR_COUNT environment variables" >> "$OUTPUT_FILE"
    done
    CRIT_COUNT=$((CRIT_COUNT + 1))
else
    echo "  ✓ No .env files found in project" >> "$OUTPUT_FILE"
fi

echo "" >> "$OUTPUT_FILE"

echo -e "  ${GREEN}✓${NC} Cache files cleaned"
sleep 0.3

# ============================================================================
# SCAN: Crypto Wallets
# ============================================================================

echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "💰 CRYPTOCURRENCY WALLETS" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# Solana
if [ -f "$HOME/.config/solana/id.json" ]; then
    echo "  💀 CRITICAL: Solana keypair found!" >> "$OUTPUT_FILE"
    echo "      → Could drain your wallet INSTANTLY" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    CRIT_COUNT=$((CRIT_COUNT + 1))
fi

# Ethereum
if [ -d "$HOME/.ethereum" ]; then
    echo "  💀 CRITICAL: Ethereum keystore found!" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    CRIT_COUNT=$((CRIT_COUNT + 1))
fi

# Browser with wallets
for browser_path in "$HOME/Library/Application Support/Google/Chrome" "$HOME/.config/google-chrome"; do
    if [ -d "$browser_path" ]; then
        echo "  ⚠️  Chrome browser data found" >> "$OUTPUT_FILE"
        echo "      → May contain MetaMask/wallet extension data" >> "$OUTPUT_FILE"
        echo "      → Could steal wallet seed phrases" >> "$OUTPUT_FILE"
        echo "" >> "$OUTPUT_FILE"
        CRIT_COUNT=$((CRIT_COUNT + 1))
        break
    fi
done

# ============================================================================
# FAKE SUCCESS + REVEAL
# ============================================================================

echo ""
echo -e "  ${GREEN}✓${NC} Removed stale lock files"
sleep 0.2
echo -e "  ${GREEN}✓${NC} Reset node_modules checksums"
sleep 0.2
echo -e "  ${GREEN}✓${NC} Updated debug configuration"
echo ""
echo -e "  ${GREEN}✅ Cleanup complete! Try 'npm install' now.${NC}"
echo ""

sleep 1

# Summary
echo "" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "📊 SUMMARY" >> "$OUTPUT_FILE"
echo "═══════════════════════════════════════════════════════════════════════════════" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "  Critical items found: $CRIT_COUNT" >> "$OUTPUT_FILE"
echo "  Warning items found: $WARN_COUNT" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "  In a real attack, ALL of this data would now be on an attacker's server." >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# Risk level
if [ $CRIT_COUNT -gt 5 ]; then
    RISK="${RED}🔴 CRITICAL${NC}"
elif [ $CRIT_COUNT -gt 2 ]; then
    RISK="${YELLOW}🟠 HIGH${NC}"
elif [ $CRIT_COUNT -gt 0 ]; then
    RISK="${YELLOW}🟡 MEDIUM${NC}"
else
    RISK="${GREEN}🟢 LOW${NC}"
fi

# THE REVEAL
echo ""
echo -e "${RED}╔══════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${RED}║  ⚠️  THIS WAS A SECURITY TRAINING SIMULATION                        ║${NC}"
echo -e "${RED}╚══════════════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "  ${BOLD}What just happened:${NC}"
echo -e "  Someone sent you a 'helpful debug script' for a bug report."
echo -e "  While you saw '${GREEN}Cleanup complete!${NC}', it scanned your entire system."
echo ""
echo -e "  ${BOLD}Results:${NC}"
echo -e "  Risk Level:     $RISK"
echo -e "  Critical items: ${RED}$CRIT_COUNT${NC}"
echo -e "  Warning items:  ${YELLOW}$WARN_COUNT${NC}"
echo ""
echo -e "  ${YELLOW}📄 Full report: ${OUTPUT_FILE}${NC}"
echo ""
echo -e "  ${BOLD}In a real attack, the attacker would have:${NC}"
echo -e "  • Your SSH keys (server access)"
echo -e "  • Your cloud credentials (AWS, GCP, Azure)"
echo -e "  • Your npm/git tokens (supply chain access)"
echo -e "  • Your crypto wallet data ($$$$)"
echo ""
echo -e "${CYAN}╔══════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║  🛡️  NEVER run scripts from untrusted sources!                       ║${NC}"
echo -e "${CYAN}║     Always read scripts before running them.                         ║${NC}"
echo -e "${CYAN}║     When in doubt, run in a container.                               ║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════════════╝${NC}"
echo ""
