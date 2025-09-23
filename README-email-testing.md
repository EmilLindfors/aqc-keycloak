# Email Testing Setup

This setup includes MailHog for testing Keycloak email templates during development.

## Quick Start

1. **Start the services:**
   ```bash
   podman-compose -f podman-compose.dev.yml up -d
   ```

2. **Configure email settings:**
   ```bash
   ./configure-email.sh
   ```

3. **Access the interfaces:**
   - Keycloak Admin: http://localhost:8080 (admin/admin)
   - MailHog Web UI: http://localhost:8025

## Testing Email Templates

### Method 1: Password Reset Email (Recommended)
1. Go to Keycloak Admin Console → Users → Create User
2. Fill in user details, set "Email Verified" to **false**
3. Save the user
4. In the user details page, click "Send Password Reset Email"
5. Check MailHog at http://localhost:8025 to see the welcome email

### Method 2: New User with Required Actions
1. Create a user and set required actions (e.g., UPDATE_PASSWORD)
2. Send an "Execute Actions Email"
3. The user will receive the welcome email with password setup

## MailHog Interface

- **Web UI:** http://localhost:8025
- **SMTP Server:** mailhog:1025 (internal) / localhost:1025 (external)

## Email Templates Location

Custom email templates are located in:
- HTML: `keycloak-themes/aquacloud/email/html/`
- Text: `keycloak-themes/aquacloud/email/text/`
- Messages: `keycloak-themes/aquacloud/email/messages/`

## Troubleshooting

### Email not sending
1. Check Keycloak logs: `podman logs keycloak-dev`
2. Verify SMTP configuration in Keycloak Admin → Realm Settings → Email
3. Test connection in Keycloak email settings page

### Template not updating
1. Restart Keycloak container to clear theme cache
2. Check theme is set to 'aquacloud' in Realm Settings → Themes

### MailHog not receiving emails
1. Check MailHog container is running: `podman ps`
2. Verify SMTP host is set to 'mailhog' (not localhost)
3. Check network connectivity between containers