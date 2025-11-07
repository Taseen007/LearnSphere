Dependency triage decisions — LearnSphere

Module: backend/learnsphere-platform
Date: 2025-11-07

Summary
- Performed a controlled upgrade to Spring Boot 3.5.0 and applied a few low-risk dependency pins in the module POM.

Pins applied
- org.projectlombok:lombok -> 1.18.42 (direct dev dependency)
- com.fasterxml.jackson.core:jackson-databind -> 2.19.4 (patch within 2.19.x)
- io.micrometer:micrometer-core -> 1.15.2 (patch within 1.15.x)

MongoDB driver decision
- Current (managed) version: org.mongodb:mongodb-driver-sync:5.4.0 (pulled by spring-boot-starter-data-mongodb / Spring Boot 3.5.x)
- Maven Central shows only 5.4.0 as the current stable on this line; there is a 5.7.0-alpha0 available but no 5.4.x patch release at the moment.
- Action taken: left `mongodb-driver-sync` managed by Spring Boot and did not force an explicit override.
- Rationale: forcing an upgrade to an alpha (5.7.0-alpha0) is risky; no stable patch exists to keep within the 5.4 line. Dependabot/CI will notify when stable fixes appear.

Recommended next steps
1. Add the `NVD_API_KEY` as a GitHub repository secret and run the included CI job (.github/workflows/dependency-check.yml) to produce an OWASP Dependency-Check report.
2. Enable Dependabot alerts / GitHub Advisory Alerts for automated vulnerability PRs (Dependabot config already added).
3. Monitor Dependabot PRs and apply pin updates one-by-one (jackson/micrometer were applied already). For mongodb-driver, apply a pin when a stable patch or minor release is available.
4. Optionally, enable Snyk or similar in CI for additional scanning.

If you'd like, I can open a PR with these docs and the changes instead of committing directly to `main` (recommended for teams).