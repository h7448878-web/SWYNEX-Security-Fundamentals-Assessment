# Finding 02: Publicly Accessible KeePass Database

## Severity
High (provisional; subject to environment and data sensitivity)

## Affected Asset
http://127.0.0.1:3000/ftp/incident-support.kdbx

## Description
The application serves a KeePass 2.x password database
from its publicly accessible FTP directory.

An unauthenticated HTTP GET request returned HTTP 200 OK.

## Evidence
- HTTP status: 200 OK
- File format: KeePass password database 2.x (KDBX)
- File size: 3,246 bytes
- Evidence:
  - evidence/ftp-file-checks.txt
  - evidence/incident-support.kdbx

## Impact
If deployed in production, exposure of a password database
could enable attackers to obtain sensitive stored credentials
if the database is weakly protected or its password is compromised.

## Recommendation
1. Remove password databases from public web directories.
2. Store credential databases in restricted storage.
3. Enforce authentication and authorization.
4. Rotate credentials if exposure is confirmed in production.
5. Review deployment artifacts for accidentally published secrets.

## Reproduction
1. Send an unauthenticated GET request to:
   /ftp/incident-support.kdbx
2. Observe HTTP 200 OK.
3. Verify the returned file signature identifies KDBX 2.x.

## Scope
Local OWASP Juice Shop instance at 127.0.0.1:3000.

## Status
File exposure confirmed. Database contents and password
strength were not tested.
