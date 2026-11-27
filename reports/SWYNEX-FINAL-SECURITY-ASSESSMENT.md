# SWYNEX – Security Fundamentals Assessment

**Research by:** NIKHIL  
**Assessment date:** 27 November 2026  
**Target:** OWASP Juice Shop  
**Target URL:** http://127.0.0.1:3000  
**Environment:** Kali Linux – local Docker lab  
**Assessment type:** Authorized local security assessment

---

## 1. Executive Summary

A security assessment was performed against a locally hosted
OWASP Juice Shop application.

The assessment identified publicly accessible files in the
application's FTP directory, including a document explicitly
marked confidential and a KeePass 2.x password database.

Two findings have been documented:

1. Unauthorized access to a confidential business document.
2. Public exposure of a KeePass password database.

These findings demonstrate weaknesses in the handling and
access control of files served by the application.

Testing was limited to the local lab environment.

## 2. Scope and Methodology

### In scope
- Local application at 127.0.0.1:3000
- HTTP response headers
- Public endpoint discovery
- robots.txt and security.txt
- FTP directory listing
- Unauthenticated file-access checks
- File type and size verification

### Methodology
1. Confirmed application availability.
2. Captured HTTP response headers.
3. Reviewed robots.txt and security.txt.
4. Inspected the FTP directory response.
5. Checked listed files using unauthenticated HTTP GET requests.
6. Reviewed the contents of the acquisitions document.
7. Identified the format of the exposed KDBX database.
8. Recorded evidence and documented remediation.

No credential cracking or use of discovered credentials was
performed.

## 3. Findings Summary

| ID | Finding | Severity |
|----|---------|----------|
| F-01 | Confidential document publicly accessible | Medium – provisional |
| F-02 | KeePass database publicly accessible | High – provisional |

Severity ratings are provisional and depend on the deployment
context, actual data sensitivity, and applicable threat model.

## 4. Finding F-01: Confidential Document Exposure

**Affected resource:** `/ftp/acquisitions.md`  
**Observed response:** HTTP 200 OK  
**Authentication:** None supplied  
**Severity:** Medium – provisional

### Description
An unauthenticated request retrieved a document titled
"Planned Acquisitions". The document explicitly labels itself
confidential and describes planned competitor acquisitions.

### Impact
In a production environment, disclosure of commercially
sensitive acquisition plans could cause business, reputational,
or market-related harm.

### Evidence
- `evidence/ftp-file-checks.txt`
- `evidence/acquisitions-content.txt`
- `evidence/ftp-response.html`

### Reproduction
Request the resource without authentication:

`GET /ftp/acquisitions.md`

The server returns HTTP 200 and the document content.

### Recommendation
- Remove confidential files from public web directories.
- Enforce server-side authentication and authorization.
- Review deployment packages for sensitive documents.
- Monitor access to sensitive resources.

## 5. Finding F-02: Public KeePass Database Exposure

**Affected resource:** `/ftp/incident-support.kdbx`  
**Observed response:** HTTP 200 OK  
**File format:** KeePass 2.x KDBX  
**File size:** 3,246 bytes  
**Authentication:** None supplied  
**Severity:** High – provisional

### Description
An unauthenticated request retrieved a file identified by
the system as a KeePass 2.x password database.

### Impact
Exposure of a password database creates a risk of credential
disclosure. The actual impact depends on the database contents,
encryption configuration, and protection of its master password.

The database was not cracked or opened during this assessment.
No credential compromise is claimed.

### Evidence
- `evidence/ftp-file-checks.txt`
- `evidence/incident-support.kdbx`

### Reproduction
Request the resource without authentication:

`GET /ftp/incident-support.kdbx`

The server returns HTTP 200 and a KDBX database file.

### Recommendation
- Remove password databases from public web directories.
- Store credential databases in access-controlled storage.
- Enforce server-side authorization.
- Review deployment artifacts for exposed secrets.
- Rotate affected credentials if a production exposure is confirmed.

## 6. Additional Observations

- The FTP directory response exposed file references.
- `announcement_encrypted.md` returned HTTP 200 and contained
  numeric data. Its encryption method and message contents
  were not verified.
- Several backup/configuration-like files returned HTTP 403.
- `robots.txt` disallowed `/ftp`; this is a crawler directive,
  not an access-control mechanism.
- The application returned a wildcard CORS header in the
  baseline response. This alone does not establish a CORS
  vulnerability; further resource-specific testing would be
  required.

## 7. Limitations

- Testing was performed against a local OWASP Juice Shop lab.
- No production system was tested.
- No password cracking, credential use, or exploitation was
  performed.
- The impact and severity ratings are provisional.
- No claim is made that the observed lab data represents
  real business information.

## 8. Remediation Priority

1. Remove sensitive files from public directories.
2. Enforce access controls on files and directories.
3. Review application deployment artifacts.
4. Check for exposed credentials and rotate them if necessary.
5. Add automated deployment checks for sensitive files.
6. Retest affected resources after remediation.

## 9. Conclusion

The local assessment confirmed that the application serves
confidential-looking content and a KeePass database from a
publicly accessible directory.

The two findings have been documented with HTTP response
evidence and remediation recommendations.

**Research by NIKHIL**
