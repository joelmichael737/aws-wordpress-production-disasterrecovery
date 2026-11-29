# AWS WordPress Production & Disaster Recovery - Documentation

This folder contains the detailed documentation of the AWS WordPress Production and Disaster Recovery project.

## Documentation Files

| File | Description |
|---|---|
| `production-setup.md` | Production environment setup using AWS services |
| `disaster-recovery-setup.md` | Disaster Recovery environment configuration |
| `ssl-configuration.md` | SSL certificate and HTTPS configuration using ACM |
| `environment-synchronization.md` | Production and DR file synchronization using Amazon S3 |

## Project Environments

**Production Website:** https://joelcloud.co.in

**Disaster Recovery Website:** https://dr.joelcloud.co.in

## AWS Services Covered

- Amazon EC2
- Amazon S3
- AWS IAM
- Amazon RDS
- Elastic Load Balancing
- Amazon Route 53
- AWS Certificate Manager (ACM)

## Implementation Overview

1. Create and configure the Production environment.
2. Set up a separate Disaster Recovery environment.
3. Configure SSL certificates and HTTPS access.
4. Configure scheduled synchronization of WordPress files and media using Amazon S3.

## Important Note

This project implements scheduled file and media synchronization between Production and DR environments. Database replication and automatic failover are not implemented.

Refer to the individual Markdown files for detailed implementation steps and configurations.

