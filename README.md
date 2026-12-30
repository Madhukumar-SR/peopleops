# PeopleOps — Employee management workspace

## Live demos

- [Railway](https://peopleops-production-cc85ec3a.up.railway.app) — latest independent build succeeded.
- [Render](https://madhu-peopleops-v2.onrender.com) — configured independent service; check build status before use.


Independent original HTML/CSS/JavaScript interface with searchable directory, attendance, leave approval, department distribution, CSV export and browser sample mode.

## Stack
Java 21 · Spring Boot · JDBC · H2 (optional MySQL)

Design reference: BambooHR employee directory and reporting patterns. No proprietary code copied.

## Run locally
```sh
mvn spring-boot:run
```
Open http://localhost:8080. All server-side employee operations require EMPLOYEE_API_KEY and X-API-Key; public sample data is browser-local. Configure JDBC_URL, DB_USER and DB_PASSWORD for an authorized database. Default H2 is in-memory, not persistent. Use fictional information only.

## Deploy
Dockerfile at repo root; /health. See VALIDATION.md.

## Deployment recovery — 30 December 2026
Render's previous build failed while retrieving Spring Boot 3.4.5 from Maven Central (HTTP 429). The Docker build now makes at most three Maven invocations with bounded backoff (20 and 60 seconds between retries), without changing Java, dependencies, API authentication or database support. This mitigates transient rate limiting; it does not guarantee that Maven Central will accept the next request. The public endpoint and full functionality still require independent verification. The existing Railway URL remains an alternative, not a verified working deployment.
