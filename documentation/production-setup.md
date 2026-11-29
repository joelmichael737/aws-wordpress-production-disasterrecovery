# Production Environment Setup

## 1. Project Overview

The Production environment hosts the primary WordPress website using AWS services. It provides secure access through HTTPS and stores website files and media assets in Amazon S3 for synchronization with the Disaster Recovery environment.

**Production Domain:** https://joelcloud.co.in

## 2. AWS Services Used

- **Amazon EC2:** Hosts the WordPress application.
- **Amazon RDS:** Stores WordPress database information.
- **Amazon S3:** Stores website files and media uploads for synchronization.
- **AWS IAM:** Provides permissions to EC2 instances to access AWS resources.
- **Elastic Load Balancing:** Distributes incoming website traffic to the EC2 instance.
- **Amazon Route 53:** Manages domain routing.
- **AWS Certificate Manager:** Provides the SSL/TLS certificate.

## 3. Implementation Steps

### Step 1: Launch EC2 Instance
- Launch an EC2 instance for the Production environment.
- Configure the required security group.
- Attach the appropriate IAM role.
- Install Apache, PHP and required packages using User Data.

### Step 2: Install WordPress
- Download WordPress from the official website.
- Extract the files into `/var/www/html`.
- Configure file ownership and permissions.
- Start the Apache web server.

### Step 3: Create Production Database
- Create an Amazon RDS database.
- Configure database connectivity.
- Update the WordPress `wp-config.php` file with the Production database settings.

### Step 4: Configure Load Balancer
- Create a Classic Load Balancer.
- Register the Production EC2 instance.
- Configure the required listener and health check.

### Step 5: Configure DNS
- Configure the Route 53 hosted zone.
- Map the Production domain to the Load Balancer.
- Configure the required DNS records.

### Step 6: Configure HTTPS
- Request and validate an SSL/TLS certificate using ACM.
- Configure HTTPS access through the Load Balancer.
- Verify the Production website using HTTPS.

### Step 7: Configure S3 Synchronization
- Create separate S3 buckets for WordPress code and media uploads.
- Configure EC2 IAM permissions.
- Schedule synchronization using Linux cron jobs.

## 4. Production Domain

https://joelcloud.co.in

## 5. Result

The Production WordPress environment was deployed on AWS and configured with database connectivity, load balancing, DNS routing and HTTPS access. Scheduled S3 synchronization was configured to support the Disaster Recovery environment.

**Note:** This setup documents the Production environment. Database replication and automatic failover are not included in this implementation.
