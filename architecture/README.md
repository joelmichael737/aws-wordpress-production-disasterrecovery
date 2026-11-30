# AWS WordPress Production and Disaster Recovery Architecture

## Project Overview

This folder contains the architecture diagrams representing the AWS WordPress Production and Disaster Recovery project.

The architecture illustrates how AWS services are used to host WordPress websites, configure secure access, manage databases, and synchronize website files between Production and DR environments.

## 1. AWS Project Flow Diagram

This diagram represents the overall implementation flow, from Production environment setup to Disaster Recovery configuration and S3-based synchronization.

![AWS Project Flow Diagram](AWS_Project_Flow.png)

## 2. AWS WordPress Architecture Diagram

This diagram represents the AWS infrastructure used in the project, including EC2, RDS, S3, IAM, Elastic Load Balancing, Route 53 and AWS Certificate Manager.

![AWS WordPress Production and DR Architecture](AWS_WordPress_Architecture.png)

## Project Environments

| Environment | Domain |
|---|---|
| Production | https://joelcloud.co.in |
| Disaster Recovery | https://dr.joelcloud.co.in |

## Architecture Highlights

- Separate Production and DR WordPress environments.
- EC2 instances hosting WordPress.
- Amazon RDS databases for each environment.
- Classic Load Balancers for incoming website traffic.
- Route 53 for domain routing.
- ACM certificates for HTTPS.
- Amazon S3 for scheduled website file and media synchronization.

## Important Note

The architecture represents the implemented project configuration. S3 synchronization covers website files and media uploads; database replication and automatic failover are not implemented.
