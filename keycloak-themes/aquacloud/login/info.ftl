<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
    <#if section = "form">
        <div class="login-container">
            <div class="aquacloud-logo-container">
                <img src="${url.resourcesPath}/img/logo.png" alt="AquaCloud" class="aquacloud-logo">
            </div>

            <#-- Check if this is a password or account updated success message -->
            <#assign isPasswordUpdated = message?has_content && (message.summary?contains("password has been updated") || message.summary?contains("passord har blitt oppdatert"))>
            <#assign isAccountUpdated = message?has_content && (message.summary?contains("account has been updated") || message.summary?contains("konto har blitt oppdatert"))>
            <#assign showDashboardLinks = isPasswordUpdated || isAccountUpdated>

            <#-- Show success icon for positive messages -->
            <#if message?has_content && message.type == 'success'>
                <div class="verify-icon">
                    <svg width="64" height="64" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <circle cx="12" cy="12" r="10" stroke="var(--aq-accent)" stroke-width="2"/>
                        <path d="M9 12L11 14L15 10" stroke="var(--aq-accent)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                    </svg>
                </div>
            </#if>

            <#if messageHeader??>
                <h1 class="welcome-title">${messageHeader}</h1>
            <#elseif isPasswordUpdated>
                <h1 class="welcome-title">${msg("passwordUpdatedTitle")}</h1>
            <#elseif isAccountUpdated>
                <h1 class="welcome-title">${msg("profileUpdatedMessage")}</h1>
            <#else>
                <h1 class="welcome-title">Action Required</h1>
            </#if>

            <#if message?has_content>
                <div class="info-message">
                    <p>${kcSanitize(message.summary)?no_esc}</p>
                </div>
            </#if>

            <#if requiredActions??>
                <div class="required-actions">
                    <p class="welcome-subtitle">Please complete the following actions:</p>
                    <ul>
                        <#list requiredActions as reqActionItem>
                            <li>${msg("requiredAction.${reqActionItem}")}</li>
                        </#list>
                    </ul>
                </div>
            </#if>

            <div class="info-actions">
                <#if showDashboardLinks>
                    <#-- Password or account updated - show insights and API links -->
                    <a href="https://insights.aquacloud.ai" class="btn btn-primary btn-block btn-lg">
                        ${msg("goToDashboard")}
                    </a>
                    <a href="https://api.aquacloud.ai" class="btn btn-secondary btn-block">
                        ${msg("goToAPI")}
                    </a>
                <#else>
                    <#-- Default continue behavior -->
                    <#if skipLink??>
                    <#else>
                        <#if pageRedirectUri?has_content>
                            <a href="${pageRedirectUri}" class="btn btn-primary btn-block btn-lg">
                                Continue
                            </a>
                        <#elseif actionUri?has_content>
                            <a href="${actionUri}" class="btn btn-primary btn-block btn-lg">
                                Continue
                            </a>
                        <#elseif (client.baseUrl)?has_content>
                            <a href="${client.baseUrl}" class="btn btn-primary btn-block btn-lg">
                                Continue
                            </a>
                        </#if>
                    </#if>
                </#if>
            </div>
        </div>
    </#if>
</@layout.registrationLayout>
