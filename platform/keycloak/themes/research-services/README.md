# Research Services login theme

Keycloak's login pages with the portal's look, and sign-in through an identity provider only (AAF, Google, Microsoft): no username and password form.

- Built on `keycloak.v2` (`parent` in `login/theme.properties`); only `login.ftl`, `info.ftl`, `error.ftl`, the messages and one stylesheet are ours. Everything else, including dark mode and the other pages, comes from Keycloak.
- `login/login.ftl` is `keycloak.v2`'s login page without the password form. Keycloak only shows the provider buttons when password login is on, which is why the template is overridden rather than password login switched off. **Re-check it against `keycloak.v2/login/login.ftl` when upgrading Keycloak.**
- `login/info.ftl` is Keycloak's `base/login/info.ftl` with one change: after Delete account ("account deleted"), it links to the portal's `/account/combine/closed` on the client's Base URL, to finish combining accounts (base-next-js spec 026). **Re-check it against `base/login/info.ftl` when upgrading Keycloak.**
- `login/error.ftl` is Keycloak's `base/login/error.ftl` with one change: when linking a login finds it already on another user (which Keycloak shows here rather than returning to the application), it links to the portal's `/account/add-login/continue?linked=elsewhere`, where the portal offers to combine the two accounts (spec 026 AC21). The message is recognised by `rsAlreadyLinkedMarker` in `messages_en.properties`. **Re-check it against `base/login/error.ftl` when upgrading Keycloak.**
- `login/resources/css/research-services.css` holds the portal's colour tokens (base-next-js `brand/theme.css`, light and dark). Keep them in step.
- `login/resources/img/logo.png` is the portal's logo (base-next-js `brand/uni-icon.png`); `login/resources/fonts/` is Bricolage Grotesque, the portal's font (SIL Open Font License, `OFL.txt`).
- Packaged by the `configMapGenerator` in `../../kustomization.yaml` and mounted at `/opt/keycloak/themes/research-services`. Adding a file means adding it to both the generator and the volume's `items` in `../../keycloak.yaml`.
- Selected per realm in the admin console: **Realm settings → Themes → Login theme → research-services**. Use it only on realms where nobody signs in with a password (not on a test realm with a password user).
