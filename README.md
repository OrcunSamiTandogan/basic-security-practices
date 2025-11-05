# VPS Security Framework
**Reproducible Security Implementation for Web Applications**

Based on Alican Kiraz's methodologies and OWASP best practices.

## What is This?

A **one-command security setup** you can clone to any VPS and automatically implement:
- MongoDB authentication
- Input validation
- Rate limiting
- Security headers
- Automated vulnerability scanning
- CI/CD security pipelines
- Incident response templates

## Quick Start

```bash
# Clone to your VPS
git clone https://github.com/YOUR_USERNAME/vps-security-framework.git
cd vps-security-framework

# Run automated setup
./setup.sh --project-type fullstack --stack nextjs-fastapi

# Or interactive mode
./setup.sh --interactive
```

## What Gets Configured

✅ **Infrastructure Security**
- MongoDB authentication
- Nginx security headers
- Firewall rules (UFW)
- SSH hardening

✅ **Application Security**
- Input validation (Pydantic/Express-validator)
- Rate limiting
- JWT hardening
- File upload security

✅ **DevSecOps**
- GitHub Actions security pipeline
- Pre-commit hooks
- Dependency scanning
- OWASP ZAP integration

✅ **Monitoring**
- Security logging
- Log rotation
- Alert scripts

## Directory Structure

```
security-framework/
├── setup.sh                 # Main automation script
├── scripts/                 # Security implementation scripts
│   ├── mongodb-auth.sh      # MongoDB authentication
│   ├── nginx-headers.sh     # Nginx security headers
│   ├── install-validators.sh # Input validation libraries
│   ├── setup-scanning.sh    # OWASP ZAP, npm audit
│   ├── firewall-setup.sh    # UFW configuration
│   └── logging-setup.sh     # Security logging
├── configs/                 # Configuration templates
│   ├── nginx/               # Nginx security configs
│   ├── mongod.conf          # MongoDB config
│   ├── .env.security        # Environment variables template
│   └── logging.json         # Logging configuration
├── templates/               # Code templates
│   ├── fastapi/             # FastAPI security patterns
│   ├── express/             # Express.js security patterns
│   ├── nextjs/              # Next.js security patterns
│   └── vue/                 # Vue.js security patterns
├── checklists/              # Security checklists
│   ├── OWASP-Top-10.md      # OWASP checklist
│   ├── pre-deployment.md    # Pre-deployment checklist
│   └── incident-response.md # IR checklist
├── ci-cd/                   # CI/CD templates
│   ├── github-actions/      # GitHub Actions workflows
│   ├── gitlab-ci/           # GitLab CI templates
│   └── pre-commit-config.yaml # Pre-commit hooks
└── docs/                    # Documentation
    ├── QUICK_START.md       # 30-min security wins
    ├── FULL_GUIDE.md        # 8-week implementation
    └── TROUBLESHOOTING.md   # Common issues
```

## Supported Stacks

- ✅ Next.js + FastAPI + MongoDB
- ✅ Vue.js + FastAPI + MongoDB
- ✅ Express.js + MongoDB
- ✅ React + Node.js + PostgreSQL
- ✅ Any combination (custom mode)

## Usage Examples

### Full Stack Setup
```bash
./setup.sh --stack nextjs-fastapi --mongodb-auth --nginx-headers --rate-limiting
```

### Individual Components
```bash
# Just MongoDB authentication
./scripts/mongodb-auth.sh --db-name myapp_db

# Just Nginx headers
./scripts/nginx-headers.sh --domain example.com

# Just input validation
./scripts/install-validators.sh --backend fastapi --frontend nextjs
```

### Interactive Checklist
```bash
# Follow step-by-step checklist
./scripts/run-checklist.sh OWASP-Top-10
```

## Requirements

- Ubuntu 20.04+ / Debian 11+
- sudo access
- Git installed
- Internet connection

## What This Doesn't Do

❌ Replace security expertise (always hire professionals for audits)
❌ Guarantee 100% security (security is continuous)
❌ Auto-fix code vulnerabilities (you need to review)
❌ Handle compliance (PCI-DSS, HIPAA, etc.)

## Credits

Based on methodologies from:
- **Alican Kiraz** - [@AlicanKiraz0](https://x.com/AlicanKiraz0)
- **OWASP** - [owasp.org](https://owasp.org)
- **NIST Cybersecurity Framework**

## License

MIT License - Free to use, modify, and distribute

## Support

- 📖 Read [FULL_GUIDE.md](docs/FULL_GUIDE.md) for detailed instructions
- 🐛 Report issues on GitHub
- 💬 Star the repo if it helped you!

---

**⚠️ Important:** Review and test all scripts in a staging environment first!

## Project Tracking

Track security implementation progress for your different projects (OST, SenlikBuddy, etc.).

### Quick Start

```bash
# Copy the template for your project
cd projects/
cp project_example.md my-project-name.md

# Edit with your project details
nano my-project-name.md

# Track progress by checking off items
# This file stays LOCAL (not pushed to Git)
```

### What's Tracked

Each project can track:
- ✅ OWASP Top 10 implementation progress
- ✅ Security scanning results
- ✅ Infrastructure security (MongoDB, Nginx, Firewall)
- ✅ CI/CD pipeline status
- ✅ Incident response readiness
- ✅ Quarterly security reviews

### Privacy

- `projects/project_example.md` - Template (committed to Git) ✅
- `projects/README.md` - Instructions (committed to Git) ✅
- `projects/*.md` - Your actual projects (LOCAL only) ❌

See `projects/README.md` for detailed instructions.

