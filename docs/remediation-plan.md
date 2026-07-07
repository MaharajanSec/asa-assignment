 Remediation Plan

 Overview

The objective of this remediation effort was to address the security findings that presented the highest practical risk while preserving application stability. Each finding was reviewed to determine whether it could be safely remediated within the scope of the assignment or whether it required additional architectural changes, compatibility testing, or operational planning.

Priority was given to findings that affected authentication, secret management, secure report sharing and deployment security. Findings requiring broader framework upgrades or production infrastructure changes were documented rather than implemented without sufficient validation.

Remediation Summary

| Finding | Severity | Action Taken | Status |
|----------|----------|--------------|--------|
| Hardcoded application secrets | High | Migrated configuration to environment variables | Completed |
| Shared Report security controls | High | Implemented secure sharing with token expiration and optional password protection | Completed |
| Container runtime hardening | Medium | Implemented production-oriented Docker configuration | Completed |
| Infrastructure deployment security | Medium | Reviewed and validated Terraform configuration | Completed |
| Third-party dependency vulnerabilities | High | Documented for planned upgrade | Deferred |
| Deprecated datetime implementation | Low | Documented for future migration | Deferred |

Completed Remediation

Hardcoded Secrets

Observation

Sensitive configuration values were originally stored directly within the application source code.

Remediation

Configuration values including the JWT signing key, database credentials, and internal service configuration were removed from the source code and loaded from environment variables during application startup.

Validation

Application startup, authentication and the Shared Report feature were verified after the configuration changes to ensure no functional regressions were introduced.

 Shared Report Security

 Observation

The assignment required implementation of a public report sharing capability. Because reports may contain sensitive vulnerability information, additional controls were necessary before exposing the feature.

 Remediation

The Shared Report implementation includes:

- Cryptographically generated share tokens.
- Twenty-four-hour expiration period.
- Optional password protection.
- Passwords were protected using bcrypt hashing.
- Independent authorization separate from JWT authentication.

 Validation

The implementation was validated using both positive and negative test scenarios including:

- Valid share token
- Invalid share token
- Expired share token
- Correct password
- Incorrect password
- Missing password

The feature behaved as expected in each scenario.

 Container and Deployment Security

 Observation

The original project did not include a production-oriented deployment configuration.

 Remediation

Deployment security was improved by:

- Building a minimal Docker image.
- Running the application as a non-root user.
- Adding a container health check.
- Removing embedded secrets.
- Reviewing Terraform configuration for secure deployment practices.

Validation

Docker build, container startup and Terraform validation completed successfully.

Deferred Remediation

 Third-Party Dependencies

 Reason for Deferral

Software Composition Analysis identified vulnerabilities affecting several third-party packages. Most of these findings originated from framework dependencies rather than application-developed code.

Although updated package versions were available, upgrading framework dependencies without compatibility and regression testing could introduce application instability. For that reason, dependency upgrades were deferred and documented as a planned maintenance activity rather than implemented immediately.

 Residual Risk

Known vulnerabilities may remain present until affected dependencies are upgraded.

 Current Mitigation

- Security findings documented.
- Dependency review completed.
- Controlled development environment.
- Planned upgrade recommended before production deployment.

Recommended Next Step

Upgrade affected packages during a planned maintenance cycle followed by full regression testing.

Datetime Handling

Reason for Deferral

Static analysis recommended replacing deprecated datetime handling with timezone-aware datetime objects.

During implementation, this change introduced runtime comparison errors caused by offset-aware and offset-naive timestamps stored within the existing SQLite database. Resolving the issue requires coordinated updates across the application and database rather than an isolated code change.

Residual Risk

The current implementation continues to function correctly but should be updated to maintain compatibility with future Python releases.

Current Mitigation

The existing implementation remains stable and has been functionally validated.

Recommended Next Step

Standardize datetime handling throughout the application and perform regression testing before deployment.

Development Database

Reason for Deferral

SQLite was supplied as part of the starter application and was appropriate for development and functional testing.

Migrating to a production database would require architectural changes outside the scope of this assignment.

Residual Risk

SQLite provides limited scalability and operational capabilities compared to enterprise database platforms.

Current Mitigation

The application was assessed within a controlled development environment.

Recommended Next Step

Replace SQLite with a production-grade relational database before enterprise deployment.

Future Recommendations

The following activities are recommended before deploying the application to a production environment:

- Establish a regular dependency review and patch management process.
- Integrate SAST, SCA, container and IaC scanning into the CI/CD pipeline.
- Replace local environment-based secrets with a centralized secrets management solution.
- Implement centralized logging, monitoring and alerting.
- Schedule periodic application security assessments following major releases.
- Perform runtime security validation within the target Kubernetes environment.

Conclusion

The remediation effort focused on reducing the highest security risks without affecting application functionality. High-priority findings relating to secret management, secure report sharing and deployment security were successfully addressed and validated.

Findings requiring broader architectural changes or framework upgrades were intentionally deferred rather than implemented without sufficient validation. The remaining risks are considered manageable and should be addressed through planned engineering activities before production deployment.

