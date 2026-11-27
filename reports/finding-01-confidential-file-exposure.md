# Finding 01: Unauthorized Access to Confidential Files

## Severity
Medium (provisional)

## Affected Asset
http://127.0.0.1:3000/ftp/acquisitions.md

## Description
The FTP directory exposes files without authentication.
The file acquisitions.md was retrieved successfully using
an unauthenticated HTTP GET request.

The document explicitly states that it is confidential and
contains information about planned competitor acquisitions.

## Evidence
- HTTP response: 200 OK
- Content-Type: text/markdown
- File: acquisitions.md
- Evidence files:
  - evidence/ftp-headers.txt
  - evidence/ftp-file-checks.txt
  - evidence/acquisitions-content.txt

## Impact
In a production environment, disclosure of confidential
acquisition plans could cause commercial and reputational
damage and expose sensitive business information.

## Recommendation
1. Move confidential files outside the public web root.
2. Enforce server-side authentication and authorization.
3. Disable public directory listing.
4. Review deployment artifacts for sensitive files.
5. Monitor access to sensitive resources.

## Reproduction
1. Send an unauthenticated GET request to:
   /ftp/acquisitions.md
2. Observe HTTP 200 OK.
3. Verify that the confidential document is returned.

## Scope
Testing was performed only against the local OWASP Juice Shop
instance at 127.0.0.1:3000.

## Status
Confirmed in the local lab.
