# ╔══════════════════════════════════════════════════════════════════════════╗
# ║  SECURITY TRAINING - ISOLATED CONTAINER FOR NPM INJECTION DEMO          ║
# ╠══════════════════════════════════════════════════════════════════════════╣
# ║  This Dockerfile creates a safe, isolated environment to run the        ║
# ║  malicious npm package demo without any risk to your host system.       ║
# ╚══════════════════════════════════════════════════════════════════════════╝

FROM node:20-alpine

# Set up labels for documentation
LABEL maintainer="Security Training Team"
LABEL description="Isolated environment for npm supply chain attack demonstration"
LABEL safety="COMPLETELY SAFE - No network exfiltration, no host access"

# Create a non-root user for the demo
RUN addgroup -S demogroup && adduser -S demouser -G demogroup

# Create fake sensitive files to demonstrate what attackers look for
RUN mkdir -p /home/demouser/.ssh && \
    mkdir -p /home/demouser/.aws && \
    mkdir -p /home/demouser/.config/gcloud && \
    mkdir -p /home/demouser/.ethereum

# Create fake SSH key (obviously not real)
RUN echo "-----BEGIN OPENSSH PRIVATE KEY-----" > /home/demouser/.ssh/id_rsa && \
    echo "THIS_IS_A_FAKE_KEY_FOR_DEMO_PURPOSES_ONLY" >> /home/demouser/.ssh/id_rsa && \
    echo "DO_NOT_USE_THIS_IN_PRODUCTION" >> /home/demouser/.ssh/id_rsa && \
    echo "-----END OPENSSH PRIVATE KEY-----" >> /home/demouser/.ssh/id_rsa && \
    chmod 600 /home/demouser/.ssh/id_rsa

# Create fake AWS credentials
RUN echo "[default]" > /home/demouser/.aws/credentials && \
    echo "aws_access_key_id = AKIAIOSFODNN7EXAMPLE" >> /home/demouser/.aws/credentials && \
    echo "aws_secret_access_key = wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY" >> /home/demouser/.aws/credentials && \
    echo "" >> /home/demouser/.aws/credentials && \
    echo "# ⚠️  FAKE CREDENTIALS FOR DEMO - These are AWS example keys" >> /home/demouser/.aws/credentials

# Create fake .env file in home
RUN echo "# Fake environment file for demo" > /home/demouser/.env && \
    echo "DATABASE_URL=postgresql://fake:fake@localhost:5432/demo" >> /home/demouser/.env && \
    echo "PRIVATE_KEY=0xDEADBEEF1234567890FAKEKEYFORSECURITYDEMO" >> /home/demouser/.env && \
    echo "INFURA_API_KEY=fake_infura_key_for_demo_only" >> /home/demouser/.env

# Set some fake sensitive environment variables
ENV AWS_ACCESS_KEY_ID="DEMO_ACCESS_KEY_NOT_REAL"
ENV AWS_SECRET_ACCESS_KEY="demo_secret_key_not_real"
ENV GITHUB_TOKEN="ghp_demoToken1234567890NotReal"
ENV NPM_TOKEN="npm_demoTokenNotReal123456"
ENV PRIVATE_KEY="0xDEMO_PRIVATE_KEY_FOR_TRAINING"

# Set up working directory
WORKDIR /app

# Copy the malicious package demo
COPY ../malicious-package /app/malicious-package

# Fix ownership
RUN chown -R demouser:demogroup /home/demouser /app

# Switch to non-root user
USER demouser

# Set home directory
ENV HOME=/home/demouser

# Default command - interactive shell
CMD ["/bin/sh", "-c", "echo ''; \
    echo '╔══════════════════════════════════════════════════════════════════╗'; \
    echo '║  🛡️  SECURITY TRAINING - NPM INJECTION DEMO CONTAINER           ║'; \
    echo '╠══════════════════════════════════════════════════════════════════╣'; \
    echo '║  This is an ISOLATED container with fake sensitive data.        ║'; \
    echo '║  Nothing you do here affects your host machine.                 ║'; \
    echo '╚══════════════════════════════════════════════════════════════════╝'; \
    echo ''; \
    echo '📋 Instructions:'; \
    echo '   1. cd /app/malicious-package'; \
    echo '   2. npm install'; \
    echo '   3. cat leaked.txt'; \
    echo ''; \
    echo '🔍 Explore fake sensitive data:'; \
    echo '   - cat ~/.ssh/id_rsa'; \
    echo '   - cat ~/.aws/credentials'; \
    echo '   - cat ~/.env'; \
    echo '   - env | grep -E \"(KEY|TOKEN|SECRET)\"'; \
    echo ''; \
    exec /bin/sh"]
