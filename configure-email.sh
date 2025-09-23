#!/bin/bash

# Configure SMTP settings for Keycloak email testing with MailHog
# Run this after starting the containers to set up email configuration

KEYCLOAK_URL="http://localhost:8080"
REALM="master"  # Change to your realm if different

echo "Waiting for Keycloak to be ready..."
until curl -f $KEYCLOAK_URL/health/ready >/dev/null 2>&1; do
    printf '.'
    sleep 5
done
echo -e "\nKeycloak is ready!"

# Get admin token
echo "Getting admin token..."
ADMIN_TOKEN=$(curl -s -X POST "$KEYCLOAK_URL/realms/master/protocol/openid-connect/token" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=admin" \
  -d "password=admin" \
  -d "grant_type=password" \
  -d "client_id=admin-cli" | jq -r '.access_token')

if [ "$ADMIN_TOKEN" = "null" ] || [ -z "$ADMIN_TOKEN" ]; then
    echo "Failed to get admin token"
    exit 1
fi

echo "Setting up SMTP configuration..."

# Configure SMTP settings for the realm
curl -X PUT "$KEYCLOAK_URL/admin/realms/$REALM" \
  -H "Authorization: Bearer $ADMIN_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "smtpServer": {
      "host": "localhost",
      "port": "1025",
      "from": "noreply@aquacloud.ai",
      "fromDisplayName": "AquaCloud",
      "ssl": "false",
      "starttls": "false",
      "auth": "false"
    }
  }'

if [ $? -eq 0 ]; then
    echo "SMTP configuration completed successfully!"
    echo ""
    echo "You can now:"
    echo "1. Create a new user in Keycloak admin console (http://localhost:8080)"
    echo "2. Set 'Email Verified' to false and save"
    echo "3. Click 'Send Password Reset Email' to test the welcome email"
    echo "4. Check MailHog web interface at http://localhost:8025 to see the email"
    echo ""
    echo "MailHog URLs:"
    echo "- Web Interface: http://localhost:8025"
    echo "- SMTP Server: localhost:1025"
else
    echo "Failed to configure SMTP settings"
    exit 1
fi