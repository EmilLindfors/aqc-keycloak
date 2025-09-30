<#macro emailLayout>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>${msg("passwordResetSubject")}</title>
    <style type="text/css">
        @media only screen and (max-width: 600px) {
            table[class="container"] {
                width: 100% !important;
            }
            td[class="container-padding"] {
                padding-left: 12px !important;
                padding-right: 12px !important;
            }
        }
    </style>
</head>
<body style="margin: 0; padding: 0; background-color: #f4f4f4;">
    <table border="0" cellpadding="0" cellspacing="0" width="100%" style="background-color: #f4f4f4;">
        <tr>
            <td align="center">
                <table class="container" border="0" cellpadding="0" cellspacing="0" width="600" style="background-color: #ffffff; margin-top: 20px; margin-bottom: 20px;">
                    <tr>
                        <td style="background-color: #014059; padding: 20px; text-align: center;">
                            <img src="${url.resourcesUrl}/img/logo_m_symbol_white.png" alt="AquaCloud" style="max-height: 60px; height: auto;" />
                        </td>
                    </tr>
                    <tr>
                        <td class="container-padding" style="padding: 40px 30px 40px 30px; font-family: Arial, sans-serif; text-align: center;">
                            <#nested>
                        </td>
                    </tr>
                    <tr>
                        <td style="background-color: #f8f8f8; padding: 20px 30px; text-align: center; font-family: Arial, sans-serif; font-size: 12px; color: #666666;">
                            <p style="margin: 0;">© ${.now?string('yyyy')} AquaCloud. All rights reserved.</p>
                            <p style="margin: 10px 0 0 0;">Need help? <a href="mailto:support@aquacloud.ai" style="color: #0066cc;">Contact our support team</a>.</p>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
</body>
</html>
</#macro>