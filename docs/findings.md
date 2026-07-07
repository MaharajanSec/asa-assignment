 Security Findings

Overview

Security findings were identified through a combination of manual secure code review and automated security analysis. Rather than relying solely on scanner output, each observation was reviewed in the context of the application's architecture, authentication model, deployment design and intended business function.

The assessment included the following activities:

- Manual Secure Code Review
- Static Application Security Testing (SAST)
- Software Composition Analysis (SCA)
- Container Security Assessment
- Infrastructure as Code (IaC) Security Assessment

Findings were prioritized based on business impact, exploitability and remediation effort instead of scanner severity alone.

Finding Summary

| ID | Finding | Source | Severity | Location | Status |
|----|---------|--------|----------|----------|--------|
| F-01 | Hardcoded application secrets | Manual Review + SonarQube | High | Starter Code | Remediated |
| F-02 | Shared Report feature required secure access controls | Manual Review | High | New Feature | Remediated |
| F-03 | Vulnerable third-party dependencies | Snyk | High | Starter Code | Deferred |
| F-04 | Container runtime hardening | Manual Review + Trivy | Medium | Deployment | Remediated |
| F-05 | Infrastructure deployment security | Checkov | Medium | Terraform | Validated |
| F-06 | Deprecated datetime implementation | SonarQube | Low | Starter Code | Deferred |

 F-01 Hardcoded Application Secrets

Observation

During the initial code review, sensitive configuration values were found embedded directly within the application source code. These included the JWT signing key, database credentials and an internal service API key.

Although acceptable for local development, storing secrets within source code increases the likelihood of accidental credential exposure through source repositories or shared code.
 
Business Impact

If application source code becomes accessible to an unauthorized party, embedded credentials may be used to compromise authentication mechanisms or supporting services.

Remediation

Sensitive configuration was removed from the source code and migrated to environment variables. The application was updated to load configuration during startup instead of relying on hardcoded values.

Validation
Application startup, authentication and the Shared Report feature were tested after the configuration changes to confirm that application behaviour remained unchanged.
Status : Remediated 

F-02 Shared Report Security

Observation

The assignment required implementation of a public Shared Report feature. Since reports may contain sensitive vulnerability information, simply exposing a public endpoint was not considered sufficient.
The implementation was designed to separate authenticated application access from externally shared reports.

Business Impact

Without appropriate controls, unauthorized users could potentially access vulnerability information intended only for approved recipients.

Remediation

The implemented solution included:

- Cryptographically generated share tokens.
- Twenty-four-hour link expiration.
- Optional password protection.
- bcrypt password hashing.
- Independent authorization separate from JWT authentication.
 Validation

The implementation was validated using the following scenarios:

- Valid share token.
- Invalid share token.
- Expired share token.
- Correct password.
- Incorrect password.
- Missing password.

Each scenario produced the expected application response.
Status : Remediated Remediated

 F-03 Third-Party Dependencies

Observation

Software Composition Analysis identified vulnerabilities affecting several third-party libraries used by the application.
Most findings originated from framework dependencies rather than application-developed code.

Business Impact
Known vulnerabilities within third-party libraries may increase operational risk if affected packages are not maintained over time.

Assessment

Immediate dependency upgrades were evaluated but intentionally deferred because updating framework dependencies without compatibility and regression testing could introduce application instability.
 
Recommendation

Dependency updates should be completed through a planned maintenance process supported by compatibility testing and regression validation.

Status Deferred
 
 F-04 Container Runtime Hardening
 
Observation

A production-oriented Docker image was developed and reviewed to ensure that the runtime configuration followed container security best practices.

Business Impact
Containers executing with excessive privileges increase the potential impact of application compromise.

Remediation

The Docker image was updated to include:
- Minimal base image.
- Non-root application user.
- Health check.
- Externalized configuration.
- Production-oriented runtime configuration.
 
Validation

The container image was successfully built and the application was verified to start correctly using Docker.
Status : Remediated Remediated

F-05 Infrastructure Deployment Security

Observation

Terraform configuration was reviewed to validate deployment security controls before infrastructure provisioning.
The assessment focused on secure secret handling, workload isolation and runtime security settings.
 
Business Impact

Infrastructure misconfiguration can expose secure applications through insecure deployment practices.
 Validation

Validation confirmed the following deployment security controls:

- Kubernetes Secrets referenced through secretKeyRef.
- Security context configuration.
- Resource requests and limits.
- Non-root execution.
- Secure deployment configuration.

No high-risk deployment misconfigurations requiring immediate remediation were identified.

Status Validated

F-06 Deprecated Datetime Implementation

Observation

Static analysis identified the use of deprecated datetime handling within the application.
During remediation, timezone-aware datetime objects were evaluated; however, testing identified compatibility issues caused by comparisons between offset-aware and offset-naive timestamps stored within SQLite.

Business Impact

This observation has limited immediate security impact but should be addressed to maintain long-term compatibility with future Python releases.

Assessment

Rather than introducing unstable changes, the existing implementation was retained and documented for future remediation.

Recommendation

Complete the migration after standardizing datetime handling throughout the application and validating database compatibility.
Status Deferred

Overall Assessment

The assessment confirmed that the highest-risk observations affecting secure configuration management, report sharing and deployment security were successfully addressed during the engagement.

The remaining findings are primarily associated with dependency lifecycle management and long-term maintainability. They do not represent immediate deployment blockers but should be addressed through planned engineering activities before production deployment.

