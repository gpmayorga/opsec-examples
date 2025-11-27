# ╔══════════════════════════════════════════════════════════════════════════════╗
# ║  🚨 SECURITY TRAINING - DANGEROUS DOCKERFILE EXAMPLE 🚨                     ║
# ╠══════════════════════════════════════════════════════════════════════════════╣
# ║  This Dockerfile demonstrates how sensitive files can be leaked through     ║
# ║  the Docker build context.                                                  ║
# ║                                                                             ║
# ║  ⚠️  THIS IS FOR TRAINING PURPOSES                                          ║
# ║  • The container will show what COULD have been leaked                     ║
# ║  • No actual sensitive data is exfiltrated                                 ║
# ╚══════════════════════════════════════════════════════════════════════════════╝
#
# SCENARIO:
# A developer creates a Dockerfile in their project root and runs:
#   docker build -t myapp .
#
# Without a proper .dockerignore, sensitive files get copied into the image!

FROM alpine:3.19

# =============================================================================
# COMMON MISTAKE #1: Copying the entire build context
# =============================================================================
#
# Many developers do this:
#   COPY . /app
#
# This copies EVERYTHING in the build context, including:
# - .env files with secrets
# - .git directory with full history
# - SSH keys if present
# - AWS credentials
# - Private keys

WORKDIR /app

# Simulate creating a "leaked data" report
RUN echo '╔══════════════════════════════════════════════════════════════════════╗' > /leaked-data-report.txt && \
    echo '║  🎬 SECURITY TRAINING: Docker Build Context Leak Demo                ║' >> /leaked-data-report.txt && \
    echo '╚══════════════════════════════════════════════════════════════════════╝' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt

# =============================================================================
# DEMONSTRATION: What files would typically be exposed
# =============================================================================

# Create simulation of what would be captured
RUN echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' >> /leaked-data-report.txt && \
    echo '📁 FILES THAT WOULD BE EXPOSED (if COPY . /app was used):' >> /leaked-data-report.txt && \
    echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt && \
    echo '  .env                     - Database passwords, API keys' >> /leaked-data-report.txt && \
    echo '  .env.local               - Local overrides with secrets' >> /leaked-data-report.txt && \
    echo '  .env.production          - Production credentials!' >> /leaked-data-report.txt && \
    echo '  .git/                    - Full repository history' >> /leaked-data-report.txt && \
    echo '  .git/config              - May contain access tokens' >> /leaked-data-report.txt && \
    echo '  config/secrets.yml       - Application secrets' >> /leaked-data-report.txt && \
    echo '  config/database.yml      - Database credentials' >> /leaked-data-report.txt && \
    echo '  id_rsa / id_ed25519      - SSH private keys' >> /leaked-data-report.txt && \
    echo '  *.pem                    - SSL certificates and keys' >> /leaked-data-report.txt && \
    echo '  credentials.json         - GCP service account' >> /leaked-data-report.txt && \
    echo '  .aws/credentials         - AWS access keys' >> /leaked-data-report.txt && \
    echo '  .npmrc                   - NPM tokens' >> /leaked-data-report.txt && \
    echo '  .pypirc                  - PyPI tokens' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt

# =============================================================================
# THE ATTACK SCENARIO
# =============================================================================

RUN echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' >> /leaked-data-report.txt && \
    echo '💀 ATTACK SCENARIO:' >> /leaked-data-report.txt && \
    echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt && \
    echo '1. Developer pushes image to public Docker Hub' >> /leaked-data-report.txt && \
    echo '   docker push mycompany/myapp:latest' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt && \
    echo '2. Attacker pulls the image' >> /leaked-data-report.txt && \
    echo '   docker pull mycompany/myapp:latest' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt && \
    echo '3. Attacker extracts secrets' >> /leaked-data-report.txt && \
    echo '   docker save mycompany/myapp | tar -xf -' >> /leaked-data-report.txt && \
    echo '   # Each layer is a tar file containing files from that step' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt && \
    echo '4. Even if you later delete files in the Dockerfile,' >> /leaked-data-report.txt && \
    echo '   they still exist in earlier layers!' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt

# =============================================================================
# EXAMPLE OF THE VULNERABILITY
# =============================================================================

RUN echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' >> /leaked-data-report.txt && \
    echo '🔍 EXAMPLE VULNERABLE DOCKERFILE:' >> /leaked-data-report.txt && \
    echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt && \
    echo '  FROM node:18' >> /leaked-data-report.txt && \
    echo '  WORKDIR /app' >> /leaked-data-report.txt && \
    echo '  ' >> /leaked-data-report.txt && \
    echo '  # 🚨 DANGER: Copies everything including .env, .git, etc.' >> /leaked-data-report.txt && \
    echo '  COPY . .' >> /leaked-data-report.txt && \
    echo '  ' >> /leaked-data-report.txt && \
    echo '  # Even if you try to delete secrets...' >> /leaked-data-report.txt && \
    echo '  RUN rm -rf .env .git .ssh' >> /leaked-data-report.txt && \
    echo '  ' >> /leaked-data-report.txt && \
    echo '  # They still exist in the previous layer!' >> /leaked-data-report.txt && \
    echo '  # Use: docker history myapp' >> /leaked-data-report.txt && \
    echo '  # Then extract the layer with the COPY command' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt

# =============================================================================
# PROTECTION MEASURES
# =============================================================================

RUN echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' >> /leaked-data-report.txt && \
    echo '🛡️  PROTECTION MEASURES:' >> /leaked-data-report.txt && \
    echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt && \
    echo '1. USE .dockerignore (ALWAYS!)' >> /leaked-data-report.txt && \
    echo '   ---' >> /leaked-data-report.txt && \
    echo '   .env' >> /leaked-data-report.txt && \
    echo '   .env.*' >> /leaked-data-report.txt && \
    echo '   .git' >> /leaked-data-report.txt && \
    echo '   .ssh' >> /leaked-data-report.txt && \
    echo '   *.key' >> /leaked-data-report.txt && \
    echo '   *.pem' >> /leaked-data-report.txt && \
    echo '   node_modules' >> /leaked-data-report.txt && \
    echo '   ---' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt && \
    echo '2. USE MULTI-STAGE BUILDS' >> /leaked-data-report.txt && \
    echo '   FROM node:18 AS build' >> /leaked-data-report.txt && \
    echo '   COPY package*.json ./' >> /leaked-data-report.txt && \
    echo '   RUN npm install' >> /leaked-data-report.txt && \
    echo '   COPY src/ ./src/' >> /leaked-data-report.txt && \
    echo '   RUN npm run build' >> /leaked-data-report.txt && \
    echo '   ' >> /leaked-data-report.txt && \
    echo '   FROM node:18-slim' >> /leaked-data-report.txt && \
    echo '   COPY --from=build /app/dist /app/dist' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt && \
    echo '3. COPY ONLY WHAT YOU NEED' >> /leaked-data-report.txt && \
    echo '   COPY package*.json ./' >> /leaked-data-report.txt && \
    echo '   COPY src/ ./src/' >> /leaked-data-report.txt && \
    echo '   # NOT: COPY . .' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt && \
    echo '4. SCAN IMAGES FOR SECRETS' >> /leaked-data-report.txt && \
    echo '   trufflehog docker --image myapp:latest' >> /leaked-data-report.txt && \
    echo '   trivy image myapp:latest' >> /leaked-data-report.txt && \
    echo '' >> /leaked-data-report.txt

# Display the report on container run
CMD ["cat", "/leaked-data-report.txt"]
