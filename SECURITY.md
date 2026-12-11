# Inventra Security Policy

## Security Objectives

Inventra follows a secure-by-design approach
throughout the software development lifecycle.

## Core Security Principles

- Least privilege
- Defense in depth
- Secure defaults
- Tenant isolation
- Data minimization
- Zero implicit trust
- Continuous security validation

## Credential Management

Credentials must never be committed to source control.

Local secrets shall be stored in excluded environment
files. Production secrets shall be stored using an
approved cloud secrets management service.

## Vulnerability Management

The project shall implement:

- Static application security testing
- Software composition analysis
- Dependency vulnerability scanning
- Container vulnerability scanning
- Infrastructure-as-code scanning
- Secret detection

## Vulnerability Reporting

Until a dedicated reporting channel is established,
report security issues privately to the repository
owner.

Do not publicly disclose unresolved vulnerabilities.

## Customer Data

Real customer data must not be used in development
or testing environments without appropriate approval
and safeguards.
