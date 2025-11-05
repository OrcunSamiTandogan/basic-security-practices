# Security Framework - Complete Usage Guide

## Overview

This is your **reproducible, Git-versioned security framework** that you can:
- ✅ Clone to any VPS
- ✅ Run automated security setup
- ✅ Apply consistent security standards
- ✅ Version control security configurations

## Quick Start Examples

### Example 1: New VPS Setup (Full Stack Next.js + FastAPI)

```bash
# On your new VPS
git clone https://github.com/YOUR_USERNAME/vps-security-framework.git
cd vps-security-framework

# Run full setup
./setup.sh --stack nextjs-fastapi --all

# This will:
# - Configure MongoDB authentication
# - Add Nginx security headers
# - Install input validation libraries
# - Setup rate limiting
# - Install OWASP ZAP for scanning
# - Create GitHub Actions security pipeline
# - Configure UFW firewall
# - Setup security logging
```

### Example 2: Existing Project (Just Add Security)

```bash
# Clone the framework
git clone https://github.com/YOUR_USERNAME/vps-security-framework.git
cd vps-security-framework

# Run specific components
./scripts/mongodb-auth.sh myapp_db
./scripts/nginx-headers.sh example.com
./scripts/install-validators.sh fastapi
```

### Example 3: Manual Checklist Mode

```bash
# Clone the framework
git clone https://github.com/YOUR_USERNAME/vps-security-framework.git
cd vps-security-framework

# Follow OWASP checklist manually
cat checklists/OWASP-Top-10.md

# Test each item one by one
# Check off completed items
```

### Example 4: CI/CD Integration Only

```bash
# Clone to your project
git clone https://github.com/YOUR_USERNAME/vps-security-framework.git security-framework

# Copy GitHub Actions workflow
cp security-framework/ci-cd/github-actions/security.yml .github/workflows/

# Commit and push
git add .github/workflows/security.yml
git commit -m "Add security scanning pipeline"
git push

# GitHub Actions will now scan every commit!
```

## Directory Structure Explained

```
vps-security-framework/
│
├── setup.sh                    # 🚀 Main entry point
│   Usage: ./setup.sh --stack nextjs-fastapi --all
│
├── scripts/                    # 🔧 Individual automation scripts
│   ├── mongodb-auth.sh         # MongoDB authentication setup
│   ├── nginx-headers.sh        # Nginx security headers
│   ├── install-validators.sh   # Input validation libraries
│   ├── setup-scanning.sh       # OWASP ZAP, Trivy, etc.
│   ├── firewall-setup.sh       # UFW configuration
│   └── logging-setup.sh        # Security logging
│
├── configs/                    # 📝 Configuration templates
│   ├── nginx/
│   │   ├── security-headers.conf
│   │   └── rate-limiting.conf
│   ├── mongod.conf             # MongoDB secure config
│   └── .env.security           # Environment variables template
│
├── templates/                  # 💻 Code templates
│   ├── fastapi/
│   │   ├── validators.py       # Pydantic validators
│   │   ├── rate_limiting.py    # FastAPI rate limiting
│   │   └── security_logger.py  # Security logging
│   ├── express/
│   │   ├── validators.ts       # Express validators
│   │   └── security.ts         # Security middleware
│   └── nextjs/
│       └── validators.ts       # Zod validators
│
├── checklists/                 # ✅ Security checklists
│   ├── OWASP-Top-10.md         # Complete OWASP checklist
│   ├── pre-deployment.md       # Pre-deployment checklist
│   └── incident-response.md    # IR checklist
│
├── ci-cd/                      # 🔄 CI/CD templates
│   ├── github-actions/
│   │   └── security.yml        # GitHub Actions workflow
│   ├── gitlab-ci/
│   │   └── .gitlab-ci.yml      # GitLab CI template
│   └── pre-commit-config.yaml  # Pre-commit hooks
│
└── docs/                       # 📚 Documentation
    ├── QUICK_START.md          # 30-minute wins
    ├── FULL_GUIDE.md           # 8-week guide
    └── TROUBLESHOOTING.md      # Common issues
```

## Usage Patterns

### Pattern 1: "Clone and Run" (Recommended)

**Use case:** Setting up security on a new VPS

```bash
# 1. Clone to VPS
ssh your-vps
git clone https://github.com/YOUR_USERNAME/vps-security-framework.git
cd vps-security-framework

# 2. Run setup
./setup.sh --interactive

# 3. Follow prompts
# 4. Done!
```

### Pattern 2: "À la carte" (Pick and Choose)

**Use case:** Adding specific security features to existing project

```bash
# Clone framework
git clone https://github.com/YOUR_USERNAME/vps-security-framework.git

# Run only what you need
./vps-security-framework/scripts/mongodb-auth.sh mydb
./vps-security-framework/scripts/nginx-headers.sh mysite.com

# Copy templates
cp vps-security-framework/templates/fastapi/validators.py my-app/
```

### Pattern 3: "Template Library" (Copy-Paste)

**Use case:** Using as a reference for code snippets

```bash
# Browse templates
cat vps-security-framework/templates/fastapi/validators.py

# Copy-paste into your code
# Adapt to your needs
```

### Pattern 4: "CI/CD Integration" (Automation)

**Use case:** Automated security scanning in your pipeline

```bash
# In your project root
git clone https://github.com/YOUR_USERNAME/vps-security-framework.git .security

# Copy workflow
cp .security/ci-cd/github-actions/security.yml .github/workflows/

# Customize for your stack
nano .github/workflows/security.yml

# Commit
git add .github/workflows/security.yml
git commit -m "Add security pipeline"
git push
```

## Workflow: Setting Up a New Project

**Step 1: Initial VPS Setup**
```bash
# SSH to new VPS
ssh root@your-vps-ip

# Clone framework
git clone https://github.com/YOUR_USERNAME/vps-security-framework.git
cd vps-security-framework

# Run infrastructure security
./scripts/firewall-setup.sh
./scripts/nginx-headers.sh your-domain.com
```

**Step 2: Application Security**
```bash
# MongoDB
./scripts/mongodb-auth.sh your_app_db

# Get credentials, update .env
cat ~/.mongodb-credentials-*.txt
```

**Step 3: Code-Level Security**
```bash
# Install validators
./scripts/install-validators.sh fastapi

# Copy templates to your project
cp templates/fastapi/*.py /path/to/your/app/
```

**Step 4: CI/CD**
```bash
# In your application repo
cp vps-security-framework/ci-cd/github-actions/security.yml .github/workflows/
git add .github/workflows/security.yml
git commit -m "Add security scanning"
git push
```

**Step 5: Verification**
```bash
# Run OWASP checklist
cat vps-security-framework/checklists/OWASP-Top-10.md

# Test security
# (Follow test commands in checklist)
```

## Customization

### Customizing for Your Stack

**Example: Adding Django Support**

1. Create template:
```bash
mkdir -p templates/django
cat > templates/django/validators.py << 'EOF'
from django.core.validators import EmailValidator
# Your Django-specific validators
EOF
```

2. Update setup.sh:
```bash
# Add Django to stack detection
case $STACK in
    django)
        echo "Django detected..."
        ;;
esac
```

3. Commit:
```bash
git add templates/django/
git commit -m "Add Django support"
git push
```

### Adding Custom Checks

**Example: Add PCI-DSS Checklist**

```bash
cat > checklists/PCI-DSS.md << 'EOF'
# PCI-DSS Compliance Checklist
# Your custom checklist here
EOF

git add checklists/PCI-DSS.md
git commit -m "Add PCI-DSS checklist"
git push
```

## Maintenance

### Keeping Framework Updated

```bash
# On your development machine
cd vps-security-framework
git pull origin main

# Update dependencies
./scripts/update-dependencies.sh

# Test changes
./setup.sh --help

# Commit and push
git add .
git commit -m "Update framework"
git push
```

### Syncing to Multiple VPS

```bash
# VPS 1
ssh vps1
cd vps-security-framework
git pull

# VPS 2
ssh vps2
cd vps-security-framework
git pull

# All VPS now have latest security configs!
```

## Advanced Usage

### Using with Docker

```bash
# Create Dockerfile
cat > Dockerfile << 'EOF'
FROM ubuntu:22.04
COPY vps-security-framework /security
RUN /security/setup.sh --stack nextjs-fastapi --all
EOF

docker build -t secure-vps .
```

### Using with Ansible

```bash
# Create playbook
cat > security-playbook.yml << 'EOF'
---
- hosts: all
  tasks:
    - name: Clone security framework
      git:
        repo: https://github.com/YOUR_USERNAME/vps-security-framework.git
        dest: /root/security-framework
    
    - name: Run setup
      command: /root/security-framework/setup.sh --all
EOF

ansible-playbook -i inventory security-playbook.yml
```

### Using with Terraform

```hcl
resource "null_resource" "security_setup" {
  provisioner "remote-exec" {
    inline = [
      "git clone https://github.com/YOUR_USERNAME/vps-security-framework.git",
      "cd vps-security-framework",
      "./setup.sh --stack nextjs-fastapi --all"
    ]
  }
}
```

## Troubleshooting

### Common Issues

**Issue: Script permissions**
```bash
# Fix
chmod +x setup.sh scripts/*.sh
```

**Issue: MongoDB already configured**
```bash
# Skip if already configured
./scripts/mongodb-auth.sh --skip-if-exists
```

**Issue: Nginx config conflict**
```bash
# Backup first
./scripts/nginx-headers.sh --backup-only
# Then manually merge
```

## Best Practices

1. **Version Control Everything**
   - Commit all changes to Git
   - Use branches for testing
   - Tag releases (v1.0, v2.0)

2. **Test Before Production**
   ```bash
   # Test on staging VPS first
   ./setup.sh --stack nextjs-fastapi --dry-run
   ```

3. **Document Customizations**
   ```bash
   # Add notes to README
   echo "## Our Customizations" >> README.md
   echo "- Added Django support" >> README.md
   ```

4. **Review Changes**
   ```bash
   # Before applying updates
   git diff origin/main
   ```

## Real-World Examples

### Example: E-commerce Site
```bash
./setup.sh \
  --stack nextjs-fastapi \
  --mongodb-auth \
  --nginx-headers \
  --rate-limiting \
  --input-validation \
  --scanning \
  --logging

# PCI-DSS specific
cat checklists/PCI-DSS.md
# Follow additional payment security steps
```

### Example: SaaS Application
```bash
./setup.sh \
  --stack vue-fastapi \
  --all

# Add MFA (manual)
# Add audit logging (manual)
# Follow OWASP checklist
```

### Example: Internal Tool
```bash
./setup.sh \
  --stack express \
  --mongodb-auth \
  --input-validation \
  --firewall

# Skip public-facing features
# Focus on access control
```

## Getting Help

- **README.md** - Main overview
- **docs/QUICK_START.md** - Fast start guide
- **docs/FULL_GUIDE.md** - Complete 8-week guide
- **checklists/** - Security checklists
- **GitHub Issues** - Report problems

## Contributing Back

If you improve this framework:

```bash
# Fork on GitHub
# Make improvements
git checkout -b feature/my-improvement
git commit -m "Add feature X"
git push origin feature/my-improvement
# Open Pull Request
```

---

**Created by:** Based on Alican Kiraz's methodologies  
**License:** MIT  
**Support:** Star the repo if it helps you!
