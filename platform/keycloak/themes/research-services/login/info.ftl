<#--
  Research Services: Keycloak's info page (base/login/info.ftl, Keycloak
  26.8.1) with one change. After Delete account, which ends here with no way
  back to the application, the link goes to the portal's
  /account/combine/closed on the client's Base URL, where the portal checks
  for itself that the account is gone (base-next-js spec 026, ADR 0061).
  Every other info page is unchanged. Re-check against base/login/info.ftl
  when upgrading Keycloak.
-->
<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
    <#assign rsAccountDeleted = (message.summary)?? && message.summary == msg("userDeletedSuccessfully")>
    <#if section = "header">
        <#if messageHeader??>
            ${kcSanitize(msg("${messageHeader}"))?no_esc}
        <#else>
            ${message.summary}
        </#if>
    <#elseif section = "form">
    <div id="kc-info-message">
        <p class="instruction">${message.summary}<#if requiredActions??><#list requiredActions>: <b><#items as reqActionItem>${kcSanitize(msg("requiredAction.${reqActionItem}"))?no_esc}<#sep>, </#items></b></#list><#else></#if></p>
        <#if rsAccountDeleted && (client.baseUrl)?has_content>
            <p>${msg("rsAccountDeletedNext")}</p>
            <p><a id="rs-continue" href="${client.baseUrl?remove_ending("/")}/account/combine/closed">${msg("rsContinueToPortal")}</a></p>
        <#elseif skipLink??>
        <#else>
            <#if pageRedirectUri?has_content>
                <p><a href="${pageRedirectUri}">${msg("backToApplication")}</a></p>
            <#elseif actionUri?has_content>
                <p><a href="${actionUri}">${msg("proceedWithAction")}</a></p>
            <#elseif (client.baseUrl)?has_content>
                <p><a href="${client.baseUrl}">${msg("backToApplication")}</a></p>
            </#if>
        </#if>
    </div>
    </#if>
</@layout.registrationLayout>
