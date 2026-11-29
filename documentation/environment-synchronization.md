# Production and Disaster Recovery Environment Synchronization

## 1. Overview

Amazon S3 is used to synchronize WordPress application files and media uploads between the Production and Disaster Recovery environments.

The synchronization is scheduled using Linux cron jobs to run every two minutes.

## 2. AWS Resources

**S3 Code Bucket:**
`wordpress-code-joelcloud2909`

**S3 Media Bucket:**
`wordpress-mediaasset-joelcloud2909`

## 3. Synchronization Architecture

The project uses two separate S3 buckets:

- **Code Bucket:** Stores WordPress application files.
- **Media Bucket:** Stores WordPress media uploads.

Production uploads files to S3, while the DR environment retrieves those files from the same buckets.

## 4. Production Synchronization

The Production EC2 instance synchronizes WordPress files and media uploads to S3.

### Media Upload Synchronization

```bash
*/2 * * * * aws s3 sync --delete /var/www/html/wp-content/uploads/ s3://wordpress-mediaasset-joelcloud2909/
```

### WordPress Code Synchronization

```bash
*/2 * * * * aws s3 sync --delete /var/www/html/ s3://wordpress-code-joelcloud2909/ --exclude "wp-config.php"
```

## 5. Disaster Recovery Synchronization

The DR EC2 instance retrieves the synchronized files from S3.

### Media Download Synchronization

```bash
*/2 * * * * aws s3 sync --delete s3://wordpress-mediaasset-joelcloud2909/ /var/www/html/wp-content/uploads/
```

### WordPress Code Download Synchronization

```bash
*/2 * * * * aws s3 sync --delete s3://wordpress-code-joelcloud2909/ /var/www/html/ --exclude "wp-config.php"
```

## 6. Cron Configuration

Install and enable the cron service:

```bash
sudo dnf install -y cronie
sudo systemctl enable crond
sudo systemctl start crond
```

Edit the root crontab:

```bash
sudo crontab -e
```

Verify the scheduled jobs:

```bash
sudo crontab -l
```

## 7. Important Configuration

- Both EC2 instances require appropriate IAM permissions to access the S3 buckets.
- AWS CLI must be installed.
- Production and DR database configurations are maintained separately.
- `wp-config.php` is excluded from synchronization.
- Synchronization is scheduled every two minutes.

## 8. Result

Scheduled synchronization was configured using Amazon S3 and Linux cron jobs to transfer WordPress code and media uploads between the Production and DR environments.

**Limitation:** This setup synchronizes website files and media, not database records. Synchronization is scheduled rather than real-time. The `--delete` option can remove destination files that are absent from the source, so bucket and directory contents must be verified before execution.

