#!/bin/bash

# Configure HTTPS for Production WordPress
set -e

WP_CONFIG="/var/www/html/wp-config.php"

if [ ! -f "$WP_CONFIG" ]; then
    echo "wp-config.php not found!"
    exit 1
fi

php -r '
$f = "/var/www/html/wp-config.php";
$c = file_get_contents($f);

$add = "
if (isset(\$_SERVER[\"HTTP_X_FORWARDED_PROTO\"]) && \$_SERVER[\"HTTP_X_FORWARDED_PROTO\"] === \"https\") {
    \$_SERVER[\"HTTPS\"] = \"on\";
}
define(\"WP_HOME\", \"https://joelcloud.co.in\");
define(\"WP_SITEURL\", \"https://joelcloud.co.in\");
";

if (strpos($c, "WP_HOME") === false) {
    $c = preg_replace("/<\?php\s*/", "<?php\n" . $add, $c, 1);
    file_put_contents($f, $c);
    echo "Production HTTPS configuration completed!\n";
} else {
    echo "WP_HOME already configured. No changes made.\n";
}
'

chown apache:apache "$WP_CONFIG"
systemctl restart httpd

echo "Production HTTPS setup completed!"
