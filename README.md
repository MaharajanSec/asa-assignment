VulnTracker Security Assessment

Overview

Prerequisites

- Python 3.11
- Node.js 20+
- Docker
- Terraform

This repository contains my solution for the Security Automation Engineer take-home assignment.

The engagement focused on implementing the required Shared Report feature while performing a security assessment of the application. Activities included secure code review, security testing, remediation, container hardening, Infrastructure as Code review, and deployment validation.


Features Implemented

The implementation was validated through functional testing, security assessment, and regression testing to ensure the newly introduced functionality did not impact existing application behaviour.

- Shared Report Link feature
- Cryptographically generated share tokens
- Optional password protection using bcrypt
- 24-hour share link expiration
- Environment variable-based secret management
- Production-oriented Dockerfile
- Terraform deployment artifacts
- Security assessment documentation

Security Assessment

The following security activities were completed during the engagement:

- Manual Secure Code Review
- Static Application Security Testing (SonarQube)
- Software Composition Analysis (Snyk)
- Container Security Assessment (Trivy)
- Infrastructure as Code Security Assessment (Checkov)

Security findings, remediation decisions, and executive summary are available in the `docs/` directory.

Project Structure

app/
notify/
terraform/
reports/
docs/
tests/
Dockerfile
README.md

Running the Application

Python API

python -m venv .venv

Windows

.venv\Scripts\activate

pip install -r requirements.txt

cd app

uvicorn main:app --reload

API

http://localhost:8000

Swagger

http://localhost:8000/docs

Notification Service

cd notify

npm install

npm start

Service

http://localhost:3001

Running Tests

Python

pytest tests/ -v

Node.js

cd notify

npm test

Docker

The Docker image is configured to:

- Run as a non-root user
- Use a minimal base image
- Include a HEALTHCHECK
- Load configuration from environment variables

Build

docker build -t vulntracker .

Run

docker run -p 8000:8000 vulntracker

Infrastructure

Terraform deployment artifacts are provided in the `terraform/` directory. The deployment configuration includes:

- Kubernetes Secrets integration
- Resource requests and limits
- Security contexts
- Restricted network exposure

Security Reports

docs/
├── executive-summary.md
├── findings.md
└── remediation-plan.md

reports/
├── sast.sonarqube.json
├── sca.snyk.json
├── container.trivy.json
└── iac.checkov.json

Deliverables

- Shared Report implementation
- Security assessment documentation
- Security remediation
- Docker hardening
- Terraform deployment artifacts
- Executive Summary

Notes

This solution was completed as part of the Security Automation Engineer take-home assignment. Security decisions, remediation activities, and residual risks are documented in the `docs/` directory. Raw security scan outputs are available in the 'reports/
 directory.