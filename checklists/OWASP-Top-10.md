# OWASP Top 10 Security Checklist

**Last Updated:** 2023 (OWASP Top 10 2021)
**For:** Web Applications (Full Stack)

Use this checklist to verify your application is protected against the most critical web application security risks.

---

## A01:2021 - Broken Access Control

- [ ] **Authentication Required**: All sensitive endpoints require authentication
- [ ] **Authorization Checks**: Users can only access their own resources
- [ ] **JWT Validation**: JWTs are properly validated and not expired
- [ ] **Role-Based Access**: RBAC implemented for admin/user separation
- [ ] **Session Management**: Sessions expire after inactivity
- [ ] **CORS Configuration**: CORS headers properly configured
- [ ] **No Default Credentials**: All default passwords changed

**Test:**
```bash
# Try accessing other user's data
curl -H "Authorization: Bearer USER1_TOKEN" https://api.example.com/users/USER2_ID
# Should return 403 Forbidden
```

---

## A02:2021 - Cryptographic Failures

- [ ] **HTTPS Enforced**: All traffic over HTTPS (TLS 1.2+)
- [ ] **HSTS Enabled**: Strict-Transport-Security header configured
- [ ] **Password Hashing**: bcrypt/argon2 for password storage
- [ ] **Secrets in .env**: No secrets in code, use environment variables
- [ ] **Database Encryption**: MongoDB TLS enabled
- [ ] **JWT Secret Strong**: 256+ bit secret for JWT signing
- [ ] **No Weak Algorithms**: No MD5/SHA1 usage

**Test:**
```bash
# Verify HTTPS redirect
curl -I http://example.com
# Should return 301/302 to https://

# Check HSTS header
curl -I https://example.com | grep -i "strict-transport"
```

---

## A03:2021 - Injection

- [ ] **Input Validation**: All user input validated (Pydantic/express-validator)
- [ ] **Parameterized Queries**: No string concatenation in DB queries
- [ ] **MongoDB Sanitization**: express-mongo-sanitize installed
- [ ] **NoSQL Injection Prevention**: Query operators ($ne, $gt) blocked
- [ ] **Command Injection**: No user input in system commands
- [ ] **XSS Prevention**: HTML sanitization (DOMPurify)
- [ ] **SQL Injection**: Using ORM/prepared statements

**Test:**
```bash
# Try NoSQL injection
curl -X POST https://api.example.com/login \
  -d '{"username":{"$ne":null},"password":{"$ne":null}}'
# Should return 400 Bad Request

# Try XSS
curl -X POST https://api.example.com/comments \
  -d '{"content":"<script>alert(1)</script>"}'
# Should be sanitized/rejected
```

---

## A04:2021 - Insecure Design

- [ ] **Rate Limiting**: Implemented on auth endpoints (5 attempts/min)
- [ ] **File Upload Limits**: Max 5MB, allowed types only
- [ ] **Image Validation**: Using sharp/Pillow to validate images
- [ ] **File Type Verification**: MIME type + magic bytes checked
- [ ] **Business Logic**: No race conditions, no integer overflow
- [ ] **Threat Modeling**: Documented threat model exists
- [ ] **Security Requirements**: Security requirements defined

**Test:**
```bash
# Try rate limiting
for i in {1..20}; do 
  curl -X POST https://api.example.com/login -d '{"email":"test@test.com","password":"wrong"}'
done
# Should return 429 Too Many Requests after ~5-10 attempts
```

---

## A05:2021 - Security Misconfiguration

- [ ] **Error Handling**: No stack traces in production
- [ ] **Debug Mode Off**: DEBUG=False in production
- [ ] **Unnecessary Features**: Disabled unused endpoints
- [ ] **Security Headers**: X-Frame-Options, CSP, etc. configured
- [ ] **MongoDB Auth**: Authentication enabled
- [ ] **Firewall Rules**: UFW configured (only 22, 80, 443)
- [ ] **Default Accounts**: All default accounts removed/disabled
- [ ] **Server Tokens**: Nginx version hidden

**Test:**
```bash
# Check security headers
curl -I https://example.com | grep -E "X-Frame|X-Content|Strict-Transport"

# Check for exposed MongoDB
nmap -p 27017 your-vps-ip
# Should be filtered/closed from external
```

---

## A06:2021 - Vulnerable and Outdated Components

- [ ] **Dependency Scanning**: npm audit / safety check configured
- [ ] **Auto Updates**: Dependabot enabled
- [ ] **Version Pinning**: Exact versions in package.json/requirements.txt
- [ ] **CVE Monitoring**: Subscribed to security advisories
- [ ] **Regular Updates**: Dependencies updated monthly
- [ ] **Unused Dependencies**: Removed unused packages
- [ ] **CI/CD Scanning**: Security scans in GitHub Actions

**Test:**
```bash
# Run dependency audits
cd frontend && npm audit --audit-level=moderate
cd backend && safety check

# Check for outdated packages
npm outdated
pip list --outdated
```

---

## A07:2021 - Identification and Authentication Failures

- [ ] **Strong Passwords**: Min 8 chars, upper+lower+digit required
- [ ] **MFA Available**: 2FA/MFA implemented or planned
- [ ] **Session Timeout**: 30 min inactivity timeout
- [ ] **Password Reset**: Secure password reset flow
- [ ] **Account Lockout**: 5 failed attempts = 15 min lockout
- [ ] **Credential Stuffing**: Protection against automated attacks
- [ ] **Weak Credential Check**: Common passwords blocked

**Test:**
```bash
# Try weak password
curl -X POST https://api.example.com/register \
  -d '{"email":"test@test.com","password":"password123"}'
# Should be rejected for being weak
```

---

## A08:2021 - Software and Data Integrity Failures

- [ ] **Subresource Integrity**: SRI hashes for CDN scripts
- [ ] **Code Signing**: Commits signed with GPG
- [ ] **CI/CD Security**: Pipeline secrets not exposed
- [ ] **Deserialization**: No insecure deserialization (pickle)
- [ ] **Update Verification**: Dependencies verified before install
- [ ] **Immutable Infrastructure**: Infrastructure as Code
- [ ] **Backup Verification**: Backups tested monthly

**Test:**
```bash
# Check SRI in frontend
curl https://example.com | grep -i "integrity="

# Verify git signatures
git log --show-signature
```

---

## A09:2021 - Security Logging and Monitoring Failures

- [ ] **Security Logging**: Login attempts, auth failures logged
- [ ] **Log Format**: JSON format with timestamp, IP, action
- [ ] **Log Retention**: 90 days minimum
- [ ] **Log Protection**: Logs not publicly accessible
- [ ] **Alert System**: Alerts for suspicious activity
- [ ] **Monitoring**: Uptime monitoring configured
- [ ] **Audit Trail**: All admin actions logged

**Test:**
```bash
# Check if security events are logged
tail -f /var/log/security.log
# Should show login attempts, auth failures

# Verify log rotation
ls -lh /var/log/ | grep security
```

---

## A10:2021 - Server-Side Request Forgery (SSRF)

- [ ] **URL Validation**: User-provided URLs validated
- [ ] **Whitelist Domains**: Only allowed domains accessible
- [ ] **No Internal IPs**: localhost/127.0.0.1 blocked
- [ ] **Metadata Protection**: Cloud metadata endpoints blocked
- [ ] **Network Segmentation**: Backend isolated from DMZ
- [ ] **Input Sanitization**: URL inputs sanitized
- [ ] **Response Validation**: External responses validated

**Test:**
```bash
# Try SSRF to internal services
curl -X POST https://api.example.com/fetch-url \
  -d '{"url":"http://localhost:27017"}'
# Should be blocked

curl -X POST https://api.example.com/fetch-url \
  -d '{"url":"http://169.254.169.254/latest/meta-data/"}'
# Should be blocked (AWS metadata)
```

---

## Checklist Summary

**Total Items:** 70+

**Completion:**
- [ ] A01: Broken Access Control (7 items)
- [ ] A02: Cryptographic Failures (7 items)
- [ ] A03: Injection (7 items)
- [ ] A04: Insecure Design (7 items)
- [ ] A05: Security Misconfiguration (8 items)
- [ ] A06: Vulnerable Components (7 items)
- [ ] A07: Authentication Failures (7 items)
- [ ] A08: Data Integrity Failures (7 items)
- [ ] A09: Logging and Monitoring (7 items)
- [ ] A10: Server-Side Request Forgery (7 items)

**Progress:** _____ / 70 items completed

---

## How to Use This Checklist

1. **Walk through each item** for your application
2. **Test** each vulnerability with the provided commands
3. **Mark complete** only when verified working
4. **Retest quarterly** to ensure ongoing compliance
5. **Update** this checklist as OWASP updates

---

## Resources

- **OWASP Top 10:** https://owasp.org/Top10/
- **OWASP Cheat Sheets:** https://cheatsheetseries.owasp.org/
- **Alican Kiraz:** [@AlicanKiraz0](https://x.com/AlicanKiraz0)
- **Your Framework:** /security-framework/

---

**Created:** Based on OWASP Top 10 2021 & Alican Kiraz's methodologies
**Maintainer:** Update this file as you discover new vulnerabilities
