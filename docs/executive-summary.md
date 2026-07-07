Executive Summary

Assessment Scope

The following table provides an executive summary of the assessment activities completed during the engagement.

 Assessment Area                      | Status    |
| ----------------------------------- | --------- |
| Shared Report Feature               | Completed |
| Manual Secure Code Review           | Completed |
| Static Application Security Testing | Completed |
| Software Composition Analysis       | Completed |
| Container Security Assessment       | Completed |
| Infrastructure as Code Review       | Completed |
| Security Remediation                | Completed |
| Functional Validation               | Completed |


The assessment covered the FastAPI application, JWT-based authentication, the newly implemented Shared Report functionality, the Node.js notification service integration, third-party dependencies, Docker containerization, and Terraform deployment artifacts.

Assessment activities included manual secure code review, Static Application Security Testing (SAST), Software Composition Analysis (SCA), Container Security Assessment, Infrastructure as Code (IaC) security review, remediation validation, and functional regression testing.

The assessment was performed against the development environment supplied with the assignment. Production cloud infrastructure, enterprise identity providers, runtime Kubernetes environments, and external security controls were outside the scope of this engagement.

Security Posture Before the Assessment

The initial review confirmed that the application was functional but had not undergone a formal security assessment.

The initial review identified the following security observations before remediation activities began:

-	Sensitive configuration values, including the JWT signing key and application credentials, were stored directly within 
    the source code.

-	The required Shared Report functionality had not yet been implemented.

-	Third-party dependencies had not been assessed for publicly disclosed vulnerabilities.

-	Container and Infrastructure as Code configurations had not been validated against security best practices.

-	Secure deployment controls required additional hardening before production use.

-	Although these observations did not prevent the application from functioning, they represented security improvements that 
    should be addressed before considering a production deployment.

Security Improvements Completed

The engagement focused on implementing the required application functionality while addressing security weaknesses identified 
during the assessment.

The following security improvements were completed:

-	Implemented the Shared Report feature using cryptographically generated share tokens.

-	Added optional password protection using bcrypt password hashing.

-	Implemented automatic expiration of shared report links after twenty-four hours.

-	Removed hardcoded secrets from the application source code and migrated configuration to environment variables.

-	Built a production-oriented Docker image using a minimal base image, non-root execution and health monitoring.

-	Created Terraform deployment artifacts incorporating secure secret management and workload security controls.

-	Performed Static Application Security Testing (SAST), Software Composition Analysis (SCA), Container Security
    Assessment and Infrastructure as Code (IaC) Security Assessment.

-	Validated implemented changes through functional and regression testing to confirm expected application behaviour.

    Following remediation, the application demonstrated a significantly stronger security posture while preserving existing functionality.
 
 Top Three Residual Risks
 
 1. Third-Party Dependency Management

The Software Composition Analysis identified vulnerabilities affecting several third-party libraries used by the application.
Most findings originated from framework dependencies rather than application-developed code. Immediate package upgrades were intentionally deferred because updating framework dependencies without compatibility and regression testing could introduce application instability.

No evidence of active exploitation was identified during the assessment however, continued use of outdated libraries increases long-term operational risk.

Recommended Action

Upgrade affected dependencies through a planned maintenance cycle supported by regression testing.
 
 2. Development Database

The application currently uses SQLite, which is appropriate for development and functional testing but is not intended for enterprise production environments. Although no immediate security weakness was identified during the assessment, SQLite lacks the scalability, resilience, backup capabilities, and operational features expected in a production deployment.

Recommended Action

Replace SQLite with an enterprise-grade relational database platform before production deployment.

 3. Operational Security Maturity

The application now includes significantly stronger security controls than the original implementation. However, production deployment would benefit from continuous security monitoring, centralized logging, automated CI/CD security validation, and periodic security assessments.

Recommended Action

Integrate security activities into the software development lifecycle and establish ongoing operational security monitoring.

Recommended Next Steps

Based on the assessment, the following activities are recommended before production deployment:

-	Upgrade vulnerable third-party dependencies following compatibility testing.

-	Replace the development database with a production-grade database platform.

-	Store production secrets within a centralized secrets management solution.

-	Integrate SAST, SCA, container and Infrastructure as Code security scanning into the CI/CD pipeline.

-	Implement centralized logging, monitoring and security alerting.

-	Perform periodic application security assessments following major application changes.

Conclusion

The engagement achieved the primary objectives defined for the assignment by implementing the required Shared Report functionality together with several security improvements across the application and deployment environment.

High-priority issues affecting secure configuration management, authentication, report sharing and deployment security were successfully addressed and validated through functional testing. Remaining observations primarily relate to dependency lifecycle management and production operational maturity rather than immediate application security weaknesses.

Based on the assessment performed within the defined scope, the application demonstrates a substantially improved security posture and provides a suitable foundation for continued production hardening and validation. The remaining observations are primarily associated with long-term operational improvements rather than immediate security weaknesses and should be addressed as part of future production readiness activities.

