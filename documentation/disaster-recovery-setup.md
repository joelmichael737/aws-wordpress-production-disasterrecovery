# Disaster Recovery Environment Setup

## 1. Project Overview

The Disaster Recovery (DR) environment is configured as a separate WordPress environment to support website recovery if the Production environment becomes unavailable.

**DR Domain:** https://dr.joelcloud.co.in

## 2. AWS Services Used

- **Amazon EC2:** Hosts the DR WordPress application.
- **Amazon RDS:** Stores the DR WordPress database.
- **Amazon S3:** Provides synchronized website files and media assets.
- **AWS IAM:** Controls EC2 access to S3 resources.
- **Elastic Load Balancing:** Routes incoming traffic to the DR EC2 instance.
- **Amazon Route 53:** Manages DR domain routing.
- **AWS Certificate Manager:** Provides the SSL/TLS certificate.

## 3. Implementation Steps

### Step 1: Launch DR EC2 Instance
- Launch a separate EC2 instance for the DR environment.
- Configure the required security group.
- Attach the appropriate IAM role.
- Install Apache, PHP and WordPress.

### Step 2: Create DR Database
- Create a separate Amazon RDS database for DR.
- Configure database connectivity.
- Update the DR WordPress `wp-config.php` with its own database settings.

### Step 3: Configure DR Load Balancer
- Create a separate Classic Load Balancer.
- Register the DR EC2 instance.
- Configure the required listener and health check.

### Step 4: Configure DR Domain
- Configure the Route 53 DNS record.
- Map `dr.joelcloud.co.in` to the DR Load Balancer.

### Step 5: Configure HTTPS
- Request and validate the DR domain certificate using ACM.
- Configure HTTPS through the DR Load Balancer.
- Verify secure access to the DR website.

### Step 6: Configure S3 Synchronization
- Use the S3 buckets configured for the project.
- Synchronize WordPress code and media assets from S3 to the DR EC2 instance.
- Schedule synchronization using Linux cron jobs.
- Keep the DR `wp-config.php` separate from Production.

## 4. DR Domain

https://dr.joelcloud.co.in

## 5. Result

A separate Disaster Recovery WordPress environment was configured using AWS services. Scheduled S3 synchronization was set up to transfer website files and media assets from the Production environment.

**Note:** This project does not implement database replication or automatic failover. DR database recovery and traffic switching require separate operational steps.
