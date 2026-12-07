<#--
  Research Services: Keycloak's error page (base/login/error.ftl, Keycloak
  26.8.1) with one change. When linking a login finds it already on another
  user, Keycloak shows this page instead of returning to the application
  (only its own account console gets sent back). For the portal, the link
  goes to /account/add-login/continue?linked=elsewhere on the client's Base
  URL, where the portal checks for itself and offers to combine the two
  accounts (base-next-js spec 026 AC21). The message is told apart by
  rsAlreadyLinkedMarker, part of this theme's identityProviderAlreadyLinkedMessage.
  Every other error page is unchanged. Re-check against base/login/error.ftl
  when upgrading Keycloak.
-->
<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
    <#assign rsAlreadyLinked = (message.summary)?? && message.summary?contains(msg("rsAlreadyLinkedMarker"))>
    <#if section = "header">
        ${kcSanitize(msg("errorTitle"))?no_esc}
    <#elseif section = "form">
        <div id="kc-error-message">
            <p class="instruction">${kcSanitize(message.summary)?no_esc}</p>
            <#if traceId??>
                <p class="instruction" id="traceId">${msg("traceIdSupportMessage", traceId)}</p>
            </#if>
            <#if rsAlreadyLinked && client?? && (client.baseUrl)?has_content>
                <p>${msg("rsAlreadyLinkedNext")}</p>
                <p><a id="rs-continue" href="${client.baseUrl?remove_ending("/")}/account/add-login/continue?linked=elsewhere">${msg("rsContinueToPortal")}</a></p>
            <#elseif skipLink??>
            <#else>
                <#if client?? && client.baseUrl?has_content>
                    <p><a id="backToApplication" href="${client.baseUrl}">${msg("backToApplication")}</a></p>
                </#if>
            </#if>
        </div>
    </#if>
</@layout.registrationLayout>
