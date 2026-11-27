# SWYNEX – Security Fundamentals Assessment

**Research by NIKHIL DOGRA**

A beginner-level security assessment conducted using Kali Linux and OWASP Juice Shop in a local Docker lab.

## Project Overview

This project documents security testing methodology, HTTP reconnaissance, endpoint discovery, file exposure verification, evidence collection, and remediation recommendations.

**Lab target:** `http://127.0.0.1:3000`
**Platform:** Kali Linux
**Application:** OWASP Juice Shop
**Testing scope:** Local lab only

## Findings

| ID   | Finding                              | Severity             |
| ---- | ------------------------------------ | -------------------- |
| F-01 | Confidential document exposure       | Medium – provisional |
| F-02 | Publicly accessible KeePass database | High – provisional   |

Severity ratings are provisional. Refer to the detailed reports for limitations and impact analysis.

## Methodology

- HTTP response and header inspection
- Endpoint discovery
- `robots.txt` and `security.txt` inspection
- Directory listing assessment
- Unauthenticated file-access verification
- File-format identification
- Evidence documentation
- Remediation recommendations

## Repository Structure

```text
SWYNEX-Assessment/
├── README.md
├── .gitignore
├── evidence/
│   └── README.md
├── reports/
│   ├── SWYNEX-FINAL-SECURITY-ASSESSMENT.md
│   ├── finding-01-confidential-file-exposure.md
│   └── finding-02-public-keepass-database.md
└── scripts/
    └── recon.sh
```

## Reports

- [Final Security Assessment](reports/SWYNEX-FINAL-SECURITY-ASSESSMENT.md)
- [Finding 01 – Confidential File Exposure](reports/finding-01-confidential-file-exposure.md)
- [Finding 02 – KeePass Database Exposure](reports/finding-02-public-keepass-database.md)

## Disclaimer

This project was conducted against a locally hosted OWASP Juice Shop instance for educational purposes. No public or third-party systems were tested.

**Research by NIKHIL DOGRA**
