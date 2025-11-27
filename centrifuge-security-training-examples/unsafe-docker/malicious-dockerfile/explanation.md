# 🐳 Docker Build Context Leakage - Detailed Explanation

## 🎯 The Vulnerability

When you run `docker build`, Docker sends the entire "build context" (usually the current directory) to the Docker daemon before executing any instructions. This happens **before** your Dockerfile runs, meaning even files you don't explicitly COPY can be accessed during build.

### How It Works

```
$ docker build -t myapp .
Sending build context to Docker daemon  156.3MB  # <-- Everything is sent!
Step 1/5 : FROM node:18
...
```

That "156.3MB" might include:
- Your `.env` files
- Your `.git` directory
- SSH keys in the directory
- AWS credentials copied for "temporary" use
- Private keys

## 🔍 Attack Scenarios

### Scenario 1: Public Docker Hub

1. Developer builds image with `COPY . .`
2. Pushes to public Docker Hub
3. Attacker pulls image
4. Extracts layers and finds secrets

```bash
# Attacker's commands
docker pull company/app:latest
docker save company/app | tar -xf -

# Each layer is a separate tar file
# Find the one with the COPY command
cat manifest.json  # Shows layer order
tar -xf <layer-with-secrets>.tar

# Now attacker has your .env, .git, etc.
```

### Scenario 2: CI/CD Image Cache

1. CI system builds images with secrets in context
2. Images cached for faster builds
3. Anyone with CI access can extract secrets
4. Secrets persist even after "deletion"

### Scenario 3: Private Registry Breach

1. Company uses private registry
2. Registry is compromised or misconfigured
3. All images (with embedded secrets) are exposed

## 💀 Real-World Impact

### Files Commonly Exposed

| File | Contents | Impact |
|------|----------|--------|
| `.env` | API keys, DB passwords | Database breach |
| `.git/config` | GitHub tokens | Code repository access |
| `id_rsa` | SSH private key | Server access |
| `credentials.json` | GCP service account | Cloud infrastructure |
| `.aws/credentials` | AWS keys | Cloud infrastructure |
| `.npmrc` | NPM tokens | Package hijacking |

### The Layer Problem

Docker images are built in layers. Each instruction creates a new layer:

```dockerfile
FROM node:18
COPY . /app         # Layer 1: Contains ALL files including secrets
RUN rm .env .git    # Layer 2: Deletes files, but Layer 1 still has them!
```

**The deletion doesn't help!** The original layer still contains the secrets.

## 🔬 Demonstration

### Extracting Secrets from Layers

```bash
# Save the image to a tar file
docker save myapp:latest -o myapp.tar

# Extract the tar
mkdir extracted
cd extracted
tar -xf ../myapp.tar

# Look at the manifest to find layers
cat manifest.json | jq

# Extract each layer and look for secrets
for layer in */layer.tar; do
    echo "=== Checking $layer ==="
    tar -tf $layer | grep -E "\.(env|key|pem|git)"
done

# Extract the suspicious layer
tar -xf <layer-id>/layer.tar
cat app/.env  # There are your secrets!
```

### Using Dive to Inspect

```bash
# Install dive (https://github.com/wagoodman/dive)
dive myapp:latest

# Interactive TUI shows all layers and files
# You can see exactly what was added in each layer
```

## 🛡️ Protection Strategies

### 1. Always Use .dockerignore

Create a `.dockerignore` file in your project root:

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
.svn

# IDE and editor
.idea
.vscode
*.swp

# Dependencies (reinstall in image)
node_modules
vendor
__pycache__

# Build artifacts
dist
build
*.log

# Docker
Dockerfile*
docker-compose*
.dockerignore
```

### 2. Multi-Stage Builds

```dockerfile
# Stage 1: Build
FROM node:18 AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY src/ ./src/
RUN npm run build

# Stage 2: Production (clean image)
FROM node:18-slim
WORKDIR /app
# Only copy the built output
COPY --from=build /app/dist ./dist
COPY --from=build /app/node_modules ./node_modules
CMD ["node", "dist/index.js"]
```

### 3. Minimal COPY Instructions

```dockerfile
# BAD
COPY . .

# GOOD
COPY package*.json ./
RUN npm ci --production
COPY src/ ./src/
```

### 4. Secret Scanning in CI/CD

```yaml
# GitHub Actions example
- name: Scan for secrets
  uses: trufflesecurity/trufflehog@main
  with:
    path: ./
    
- name: Scan Docker image
  run: |
    docker build -t $IMAGE .
    trivy image $IMAGE
```

### 5. Build-Time Secrets (Docker BuildKit)

```dockerfile
# syntax=docker/dockerfile:1.4

FROM node:18
RUN --mount=type=secret,id=npm_token \
    NPM_TOKEN=$(cat /run/secrets/npm_token) npm ci
```

```bash
docker build --secret id=npm_token,src=.npmrc -t myapp .
```

## 📊 Scanning Tools

| Tool | Purpose |
|------|---------|
| [Dive](https://github.com/wagoodman/dive) | Explore image layers |
| [Trivy](https://github.com/aquasecurity/trivy) | Vulnerability + secret scanning |
| [Trufflehog](https://github.com/trufflesecurity/trufflehog) | Secret detection |
| [Dockle](https://github.com/goodwithtech/dockle) | Dockerfile linting |
| [Hadolint](https://github.com/hadolint/hadolint) | Dockerfile best practices |

## 📚 Further Reading

- [Docker Build Context Documentation](https://docs.docker.com/build/building/context/)
- [Docker Security Best Practices](https://docs.docker.com/develop/security-best-practices/)
- [Multi-Stage Builds](https://docs.docker.com/build/building/multi-stage/)
- [BuildKit Secrets](https://docs.docker.com/build/building/secrets/)

---

**Key Takeaway**: Treat your Docker build context like you're publishing it publicly - because you might be!
