# SSL Certificate and HTTPS Configuration

## 1. Overview

AWS Certificate Manager (ACM) was used to provision SSL/TLS certificates for the Production and Disaster Recovery WordPress domains.

The certificates help secure website communication using HTTPS.

## 2. Domains

| Environment | Domain |
|---|---|
| Production | joelcloud.co.in |
| Disaster Recovery | dr.joelcloud.co.in |

## 3. AWS Services Used

- AWS Certificate Manager (ACM)
- Amazon Route 53
- GoDaddy Domain DNS Management
- Elastic Load Balancing (Classic Load Balancer)

## 4. Implementation Steps

### Step 1: Request Certificates
- Open AWS Certificate Manager.
- Request public SSL/TLS certificates for the required domain names.
- Select DNS validation.

### Step 2: Configure DNS Validation
- Add the ACM DNS validation records to the appropriate DNS hosted zone.
- Verify that the domain ownership validation is completed.
- Wait for the certificate status to become Issued.

### Step 3: Configure Domain DNS
- Configure the Route 53 hosted zones.
- Update the domain nameservers in GoDaddy DNS management as required.
- Create DNS records pointing the domains to their respective Load Balancers.

### Step 4: Configure Load Balancer HTTPS
- Open the respective Classic Load Balancer.
- Configure the HTTPS listener using the issued ACM certificate.
- Verify the listener configuration.

### Step 5: Configure WordPress HTTPS
- Configure WordPress to recognize HTTPS requests forwarded by the Load Balancer.
- Set the appropriate `WP_HOME` and `WP_SITEURL` values for each environment.
- Restart Apache after configuration.

## 5. Verification

- Open the Production domain using HTTPS.
- Open the DR domain using HTTPS.
- Verify that both websites load securely.
- Check that the browser displays a valid secure connection.

## 6. Result

SSL/TLS certificates were configured using AWS Certificate Manager, and HTTPS access was enabled for the Production and Disaster Recovery WordPress websites.

