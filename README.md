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

## Configuration

Env vars (read at dyno boot by waf-start):

- `WAF_RULE_ENGINE`: `DetectionOnly` (default), `On`, or `Off`
- `WAF_PARANOIA_LEVEL`: CRS paranoia level `1`-`4` (default `1`)
- `WAF_APP_PORT`: internal port the app listens on (default `9000`)
- `WAF_AUDIT_LOG`: `On` (default) writes the Coraza audit log to stdout
  (Heroku logs); `Off` disables it

## Custom rules

The app can ship extra ModSecurity/Coraza directives, no buildpack change
needed:

- `waf/rules/before.conf`: included before the CRS rules
  (use for REQUEST-900 style exclusion rules, e.g.
  `SecRuleUpdateTargetById 942100 "!ARGS:search"`)
- `waf/rules/after.conf`: included after the CRS rules
  (use for app-specific rules)

Placing `waf/Caddyfile.template` in the app repo overrides the whole
WAF config instead.

## Rebuilding the binary

See `VERSIONS.md` and `scripts/build.sh`. The tarball checksum is verified
in `bin/compile` against `waf/caddy.tar.gz.sha256`.
