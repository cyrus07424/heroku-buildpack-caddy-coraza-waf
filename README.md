# heroku-buildpack-caddy-coraza-waf
Heroku buildpack: Caddy + Coraza WAF (OWASP CRS) running in the same dyno in front of the app

Heroku buildpack that installs a prebuilt Caddy binary with the Coraza WAF
module (OWASP CRS embedded) into `waf/` of the app slug.

Usage:

1. Add this buildpack BEFORE your app's main buildpack.
2. In the Procfile, start the app through the wrapper (the app must listen on
   $WAF_APP_PORT, default 9000; Caddy listens on $PORT):

   web: waf/bin/waf-start target/universal/stage/bin/<your-app> -Dhttp.port=9000

Config (env vars):
- WAF_RULE_ENGINE: DetectionOnly (default) or On
- WAF_APP_PORT: internal app port (default 9000)

The app can override the WAF config by providing waf/Caddyfile.template in
its own repository.
