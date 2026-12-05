# AWS WordPress Production and Disaster Recovery Setup

## Project Overview

This project demonstrates the deployment of a WordPress application using AWS with separate Production and Disaster Recovery (DR) environments.

The main objective is to configure a reliable WordPress hosting environment, secure the application using SSL certificates, and synchronize website files and media between Production and DR environments using Amazon S3.

## AWS Services Used

- Amazon EC2
- Amazon S3
- AWS IAM
- Amazon RDS
- Elastic Load Balancing
- Amazon Route 53
- AWS Certificate Manager (ACM)

## Project Implementation

1. AWS Production Environment Setup
2. AWS Disaster Recovery Environment Setup
3. SSL Certificate Installation using ACM and HTTPS Configuration
4. Production and DR Environment Synchronization using Amazon S3

## Key Learning Outcomes

- WordPress deployment on AWS
- EC2 and RDS configuration
- Load Balancer setup
- DNS management using Route 53
- SSL/TLS certificate configuration
- S3-based synchronization
- Disaster Recovery fundamentals
- Linux administration and cron scheduling

## Project Evidence

This repository contains architecture diagrams, implementation screenshots, configuration scripts and project documentation.

Note: This is an educational project. Live AWS resources may not remain available after the demonstration period.

## Project Flow Diagram

![AWS Production and DR Project Flow](architecture/AWS_Project_Flow.png)

## AWS Project Architecture Diagram

![AWS Production and DR Architecture Flow](architecture/AWS_WordPress_Architecture.png)

## Repository Structure

```text
aws-wordpress-production-disasterrecovery/
│
├── architecture/
│   └── AWS_Project_Flow.png
|   └── AWS_WordPress_Architecture.png
│
├── documentation/
│   ├── production-setup.md
│   ├── disaster-recovery-setup.md
│   ├── ssl-configuration.md
│   └── environment-synchronization.md
│
├── screenshots/
│   └── AWS implementation screenshots
│
├── scripts/
│   ├── wordpress-installation.sh
│   ├── production-https-config.sh
│   ├── dr-https-config.sh
│   └── s3-sync-cron.sh
│
│── videos/
│   ├── AWS_Services_Used_For_Project.mp4
│   └── AWS_WordPress_Prod_&_Dr_Project.mp4
└── README.md
```

## Website Environments

| Environment | Domain |
|---|---|
| Production | https://joelcloud.co.in |
| Disaster Recovery | https://dr.joelcloud.co.in |

*Availability depends on the status of the deployed AWS resources.*

## Synchronization Strategy

Amazon S3 is used to synchronize WordPress application files and media uploads between the Production and DR environments.

- Production uploads and website files are synchronized to separate S3 buckets.
- DR retrieves the synchronized files from S3.
- Linux cron jobs schedule synchronization every two minutes.
- The `wp-config.php` file is excluded from code synchronization to preserve environment-specific database settings.

**Note:** This implementation synchronizes website files and media. Database replication and automatic database failover are not implemented.

## Security Considerations

- HTTPS is configured using AWS Certificate Manager.
- IAM roles are used to provide AWS access to EC2 instances.
- Database access should be restricted to authorized application resources.
- Credentials and private keys must not be committed to GitHub.

## Project Limitations

- File synchronization is scheduled, not real-time.
- Database synchronization is not configured.
- Automatic failover between Production and DR is not implemented.
- Recovery time depends on the availability and configuration of AWS resources.

## Project Documentation

Detailed implementation steps, configuration scripts, architecture diagrams and screenshots are available in the folders above.

## Project Demonstration Videos

### 1. WordPress Production & Disaster Recovery Website

Demonstration of the working WordPress Production and DR websites hosted on AWS.

[Watch / Download Website Demonstration](videos/AWS_WordPress_Prod_&_Dr_Project.mp4)

### 2. AWS Services Used in the Project

Demonstration of the AWS services and active infrastructure resources used in this project.

[Watch / Download AWS Services Demonstration](videos/AWS_Services_Used_For_Project.mp4)

---

**Developed as an AWS Cloud Infrastructure and Disaster Recovery learning project.**
