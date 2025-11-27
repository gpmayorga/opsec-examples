# 📋 How to Present This Security Training

> **A comprehensive guide for trainers delivering engineering security awareness sessions**

## 🎯 Training Objectives

By the end of this training, participants will be able to:

1. **Recognize** common attack patterns in package ecosystems (npm, PyPI, crates.io)
2. **Understand** how social engineering targets developers specifically
3. **Identify** dangerous patterns in scripts, Dockerfiles, and browser extensions
4. **Apply** defensive practices in daily development work
5. **Question** unusual requests for terminal access or package installation

## 👥 Audience

This training is designed for:
- Software Engineers (all levels)
- DevOps / SRE teams
- Security-aware developers
- Engineering managers
- Anyone who runs `npm install` or `pip install`

**Prerequisites**: Basic familiarity with command line and package managers.

## ⏱️ Recommended Duration

| Format | Duration | Coverage |
|--------|----------|----------|
| **Express** | 30 min | 1-2 demos + discussion |
| **Standard** | 60 min | 3-4 demos + Q&A |
| **Comprehensive** | 90-120 min | All demos + exercises |

## 📝 Session Outline

### Opening (5 minutes)

1. **Hook the audience**
   - "How many of you have ever run `curl ... | bash`?"
   - "Have you ever just clicked 'Allow' on a browser extension request?"
   - Share a recent real-world incident (Lazarus Group, ua-parser-js, etc.)

2. **Set expectations**
   - "Everything we show today is SAFE to run"
   - "No judgment - we've all done risky things"
   - "Goal is awareness, not paranoia"

### Demo Sections

Choose demos based on your audience and time:

#### Demo 1: NPM Injection (15-20 min)

**Talking Points:**
- "Every time you run `npm install`, you're executing code"
- "Postinstall scripts run automatically - no user interaction"
- "Attackers target popular packages or typosquat similar names"

**Live Demo:**
```bash
cd nodejs-injection/malicious-package
npm install
cat leaked.txt
```

**Discussion Questions:**
- How do you vet a new npm package before installing?
- Does your org have a private npm registry?
- When did you last check the postinstall scripts of your dependencies?

#### Demo 2: Social Engineering Terminal Baits (15-20 min)

**Talking Points:**
- "Attackers know engineers will run commands to fix problems"
- "Urgency and authority are powerful manipulation tools"
- "Your terminal has access to everything"

**Live Demo:**
```bash
cd social-engineering-terminal-baits/fake-zoom-debug
bash run_me.sh
```

**Discussion Questions:**
- Has anyone received a suspicious "paste this to fix" message?
- How would you verify if a message from "IT support" is legitimate?
- What's the worst thing someone could do with terminal access?

#### Demo 3: Clipboard Hijacking (10-15 min)

**Talking Points:**
- "Clipboard attacks are silent and effective"
- "Crypto addresses look similar - hard to spot differences"
- "Malware can monitor clipboard continuously"

**Live Demo:**
```bash
cd social-engineering-terminal-baits/clipboard-hijack
bash malicious.sh
```

**Discussion Questions:**
- Do you verify addresses after pasting?
- What clipboard managers do you use?
- Why is a hardware wallet more secure?

#### Demo 4: Python/Rust Supply Chain (10-15 min)

**Talking Points:**
- "`pip install` and `cargo build` are also code execution"
- "Python setup.py runs BEFORE package is installed"
- "Rust build.rs has full system access during compilation"

**Live Demo:**
```bash
cd supply-chain-attacks/python
python malicious_setup.py demo
```

**Discussion Questions:**
- How do you audit Python packages?
- Do you use virtual environments consistently?
- What about transitive dependencies?

#### Demo 5: Docker Security (10-15 min)

**Talking Points:**
- "Docker build context sends everything to the daemon"
- "Without .dockerignore, secrets can end up in images"
- "Layers persist - deletion doesn't remove from earlier layers"

**Live Demo:**
```bash
cd unsafe-docker/curl-pipe-bash
bash install.sh
```

**Discussion Questions:**
- Do you use .dockerignore in your projects?
- Have you ever scanned your Docker images for secrets?
- What's in your build context right now?

### Closing (10 minutes)

1. **Recap key takeaways**
   - `npm install` = code execution
   - Never paste commands you don't understand
   - Always verify before trusting

2. **Distribute the checklist**
   - Refer to `safe-practices-checklist.md`

3. **Q&A**

4. **Call to action**
   - "Run one of these demos with your team this week"
   - "Audit your .dockerignore today"
   - "Check your browser extensions tonight"

## 🎤 Presentation Tips

### Do's

✅ **Let the demos speak** - Show, don't just tell
✅ **Create psychological safety** - No judgment for past mistakes
✅ **Use real examples** - Reference recent incidents
✅ **Encourage questions** - Pause after each demo
✅ **Make it interactive** - Ask for show of hands
✅ **Relate to their work** - "Has this happened to you?"

### Don'ts

❌ **Don't lecture** - This isn't a compliance checkbox
❌ **Don't rush** - Better to cover less deeply
❌ **Don't be preachy** - Avoid "you should always..."
❌ **Don't assume knowledge** - Explain terminology
❌ **Don't skip the why** - Context matters

### Handling Questions

| Question Type | Response Strategy |
|---------------|-------------------|
| "Isn't this just for crypto companies?" | All companies have valuable data, credentials |
| "This seems paranoid" | Share real incident statistics |
| "Our security team handles this" | Defense is everyone's responsibility |
| "We don't have time for this" | One incident takes more time than prevention |

## 🖥️ Technical Setup

### Before the Session

1. **Clone the repository**
   ```bash
   git clone https://github.com/gpmayorga/opsec-examples.git
   cd opsec-examples
   ```

2. **Test all demos**
   ```bash
   cd nodejs-injection/malicious-package && npm install
   cd social-engineering-terminal-baits/fake-zoom-debug && bash run_me.sh
   # etc.
   ```

3. **Prepare Docker environment** (for isolated demos)
   ```bash
   cd nodejs-injection/safe-container-demo
   docker build -t security-demo .
   ```

4. **Set up terminal**
   - Large font size (16-20pt)
   - High contrast theme
   - Clear scrollback

### During the Session

- **Screen sharing**: Share terminal, not IDE
- **Zoom**: 150-200% so everyone can read
- **Take breaks**: Stand after each demo section

### Backup Plan

If live demos fail:
- Have screenshots ready
- Walk through code files
- Use explanation.md files as reference

## 📊 Measuring Success

### Immediate Feedback

After the session, ask:
1. "What's one thing you'll do differently?"
2. "What surprised you most?"
3. "What would you like to learn more about?"

### Follow-up Metrics

Track over the following weeks:
- Number of .dockerignore files created
- Dependencies audited
- Security questions in code reviews
- Browser extensions removed

## 🔄 Continuous Improvement

### After Each Session

1. Note questions that came up
2. Identify confusing parts
3. Add new real-world examples
4. Update demos for new attack vectors

### Quarterly Updates

1. Add recent incidents to the narrative
2. Update tool recommendations
3. Refresh demos for current package versions

## 📚 Additional Resources

### For Trainers

- [OWASP Developer Guide](https://owasp.org/www-project-developer-guide/)
- [Google Security Training Resources](https://security.googleblog.com/)
- [Phish.Report - Social Engineering Examples](https://phish.report/)

### For Participants

- Direct them to `safe-practices-checklist.md`
- Share repository link for self-study
- Recommend security newsletters (tl;dr sec, etc.)

---

## 📋 Quick Reference: Session Checklist

### Pre-Session

- [ ] Repository cloned and tested
- [ ] All demos working
- [ ] Docker environment ready
- [ ] Terminal configured for visibility
- [ ] Slides/notes prepared

### During Session

- [ ] Start with hook/recent incident
- [ ] Set safety expectations
- [ ] Run 3-4 demos based on time
- [ ] Pause for questions after each
- [ ] Distribute checklist

### Post-Session

- [ ] Send follow-up email with resources
- [ ] Share repository link
- [ ] Collect feedback
- [ ] Note improvements for next time

---

**Good luck with your training session! 🎓**

*"The best firewall is a suspicious mind."*
