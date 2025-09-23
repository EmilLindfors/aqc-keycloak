<#import "template.ftl" as layout>
<@layout.emailLayout>
    <table role="presentation" border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td style="padding: 20px 0 30px 0;">
                <h2 style="color: #333333; font-family: Arial, sans-serif; font-size: 24px; margin: 0;">Welcome to AquaCloud!</h2>
            </td>
        </tr>
        <tr>
            <td style="color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 24px; padding: 20px 0 15px 0;">
                <p style="margin: 0;">Your account has been created. To get started, you'll need to set up your password.</p>
            </td>
        </tr>
        <tr>
            <td style="color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 24px; padding: 15px 0;">
                <p style="margin: 0;">Click the link below to set your password:</p>
            </td>
        </tr>
        <tr>
            <td style="padding: 20px 0;">
                <table border="0" cellspacing="0" cellpadding="0">
                    <tr>
                        <td style="padding: 12px 18px 12px 18px; border-radius: 4px; background-color: #0066cc;">
                            <a href="${link}" target="_blank" style="font-size: 16px; font-family: Arial, sans-serif; font-weight: bold; color: #ffffff; text-decoration: none; display: inline-block;">
                                Set Password
                            </a>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td style="color: #153643; font-family: Arial, sans-serif; font-size: 14px; line-height: 20px; padding: 10px 0;">
                <p style="margin: 0;">Or copy and paste this link into your browser:</p>
                <p style="margin: 10px 0; word-break: break-all;">
                    <a href="${link}" style="color: #0066cc;">${link}</a>
                </p>
            </td>
        </tr>
        <tr>
            <td style="padding: 30px 0 20px 0;">
                <h3 style="color: #333333; font-family: Arial, sans-serif; font-size: 18px; margin: 0;">Access Your AquaCloud Services</h3>
            </td>
        </tr>
        <tr>
            <td style="color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 24px; padding: 10px 0;">
                <p style="margin: 0;">Once you've set your password, you can access:</p>
                <ul style="margin: 10px 0; padding-left: 20px;">
                    <li style="margin: 5px 0;">
                        <strong>Dashboard:</strong> <a href="https://insights.aquacloud.ai" style="color: #0066cc;">insights.aquacloud.ai</a>
                        <br><span style="font-size: 14px; color: #666666;">View analytics, reports, and manage your account</span>
                    </li>
                    <li style="margin: 5px 0;">
                        <strong>API:</strong> <a href="https://api.aquacloud.ai" style="color: #0066cc;">api.aquacloud.ai</a>
                        <br><span style="font-size: 14px; color: #666666;">Access our API for integrations and data management</span>
                    </li>
                </ul>
            </td>
        </tr>
        <tr>
            <td style="color: #999999; font-family: Arial, sans-serif; font-size: 14px; line-height: 20px; padding: 20px 0 10px 0; border-top: 1px solid #cccccc; margin-top: 20px;">
                <p style="margin: 0;">This link will expire in ${linkExpirationFormatter(linkExpiration)}.</p>
                <p style="margin: 10px 0 0 0;">If you did not request this, please ignore this email.</p>
            </td>
        </tr>
    </table>
</@layout.emailLayout>