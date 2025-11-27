# 🐳 Safe Container Demo

> **Run the npm injection demo in complete isolation**

## 🎯 Purpose

This container provides a completely isolated environment to safely run and observe the npm supply chain attack demonstration without any risk to your host system.

## 🛡️ Safety Features

| Feature | Description |
|---------|-------------|
| **Fake Credentials** | All SSH keys, AWS credentials, etc. are fake demo data |
| **Non-root User** | Container runs as `demouser`, not root |
| **Dropped Capabilities** | All Linux capabilities are dropped |
| **No Privilege Escalation** | Security option prevents privilege escalation |
| **Isolated Filesystem** | No access to host filesystem |

## 🚀 Usage Options

### Option 1: Docker CLI

```bash
# Build the container
docker build -t npm-injection-demo .

# Run interactively
docker run -it --rm npm-injection-demo

# Inside the container:
cd /app/malicious-package
npm install
cat leaked.txt
```

### Option 2: VS Code Dev Container

1. Install the "Dev Containers" extension in VS Code
2. Open this `safe-container-demo` folder in VS Code
3. Press `F1` and select "Dev Containers: Reopen in Container"
4. Wait for the container to build
5. Open the integrated terminal

### Option 3: Docker Compose (for teams)

Create a `docker-compose.yml`:

```yaml
version: '3.8'
services:
  security-demo:
    build: .
    stdin_open: true
    tty: true
    security_opt:
      - no-new-privileges:true
    cap_drop:
      - ALL
```

Then run:
```bash
docker-compose run security-demo
```

## 📁 What's Pre-configured in the Container

### Fake Sensitive Files

```
/home/demouser/
├── .ssh/
│   └── id_rsa          # Fake SSH private key
├── .aws/
│   └── credentials     # Fake AWS credentials (example keys)
├── .config/
│   └── gcloud/         # Empty (simulates GCloud dir existence)
├── .ethereum/          # Empty (simulates Ethereum keystore)
└── .env                # Fake environment variables
```

### Fake Environment Variables

| Variable | Value |
|----------|-------|
| `AWS_ACCESS_KEY_ID` | `DEMO_ACCESS_KEY_NOT_REAL` |
| `AWS_SECRET_ACCESS_KEY` | `demo_secret_key_not_real` |
| `GITHUB_TOKEN` | `ghp_demoToken1234567890NotReal` |
| `NPM_TOKEN` | `npm_demoTokenNotReal123456` |
| `PRIVATE_KEY` | `0xDEMO_PRIVATE_KEY_FOR_TRAINING` |

## 📋 Demo Script

1. **Start the container**
   ```bash
   docker run -it --rm npm-injection-demo
   ```

2. **Explore the fake sensitive data**
   ```bash
   cat ~/.ssh/id_rsa
   cat ~/.aws/credentials
   env | grep -E "(KEY|TOKEN|SECRET)"
   ```

3. **Run the malicious package install**
   ```bash
   cd /app/malicious-package
   npm install
   ```

4. **View what was "stolen"**
   ```bash
   cat leaked.txt
   ```

5. **Discuss findings**
   - How did the package find these files?
   - What would happen in a real attack?
   - How can we prevent this?

## 🔧 Customization

### Adding More Fake Data

Edit the `Dockerfile` to add additional fake sensitive files:

```dockerfile
# Add fake database credentials
RUN echo "MONGO_URI=mongodb://fake:fake@localhost/demo" >> /home/demouser/.env

# Add fake blockchain config
RUN mkdir -p /home/demouser/.config/solana && \
    echo '{"keypair": "fake-solana-keypair"}' > /home/demouser/.config/solana/id.json
```

### Enabling Network Access

To demonstrate network exfiltration (to your own test server):

1. Comment out `--network=none` in `devcontainer.json`
2. Modify `postinstall.js` to actually make HTTP requests
3. Run a local HTTP server to receive the data

```bash
# Terminal 1: Start a simple HTTP server
python3 -m http.server 8080

# Terminal 2: Run container with network
docker run -it --rm --network=host npm-injection-demo
```

## ⚠️ Important Notes

- **Never use real credentials** in this container
- **This is for training only** - don't use these techniques maliciously
- **The fake credentials** are AWS example keys and won't work anywhere

## 🎓 Learning Points

After running this demo, engineers should understand:

1. ✅ Why `npm install` can be dangerous
2. ✅ What data attackers typically target
3. ✅ How postinstall scripts execute silently
4. ✅ The importance of dependency auditing
5. ✅ Why sandboxed environments matter

---

**Next Step**: Read the `/app/malicious-package/scripts/postinstall.js` source code to understand exactly how the attack works!
