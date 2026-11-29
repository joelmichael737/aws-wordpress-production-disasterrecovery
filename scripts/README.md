# AWS WordPress Production & DR - Scripts

This folder contains shell scripts used in the AWS WordPress Production and Disaster Recovery project.

## Available Scripts

| Script | Purpose |
|---|---|
| `wordpress-installation.sh` | Installs Apache, PHP and WordPress on EC2 |
| `production-https-config.sh` | Configures HTTPS settings for Production |
| `dr-https-config.sh` | Configures HTTPS settings for Disaster Recovery |
| `s3-sync-cron.sh` | Configures scheduled S3 synchronization using cron |

## Execution

Run the scripts with appropriate permissions on the respective EC2 instances.

### 1. WordPress Installation

```bash
sudo bash wordpress-installation.sh
```

### 2. Production HTTPS Configuration

```bash
sudo bash production-https-config.sh
```

### 3. DR HTTPS Configuration

```bash
sudo bash dr-https-config.sh
```

### 4. S3 Synchronization

On Production EC2:

```bash
sudo bash s3-sync-cron.sh production
```

On DR EC2:

```bash
sudo bash s3-sync-cron.sh dr
```

## Prerequisites

- Amazon Linux EC2 instance
- Appropriate IAM role and S3 permissions
- AWS CLI installed and configured
- WordPress installed for HTTPS and synchronization scripts
- ACM certificate and Load Balancer configured for HTTPS

## Important Notes

- Run each script only in its intended environment.
- Verify bucket names and paths before enabling synchronization.
- The S3 synchronization runs every two minutes.
- The `wp-config.php` file is excluded from code synchronization.
- These scripts are provided for project documentation and learning purposes.

