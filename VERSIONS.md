# Bundled binary versions

Built with xcaddy (see scripts/build.sh):

- Caddy: v2.11.9
- coraza-caddy: v2.6.2 (module github.com/corazawaf/coraza-caddy/v2)
- Coraza: v3.8.1
- OWASP CRS: 4.25.0 (embedded via load_owasp_crs)

Binary: waf/caddy.tar.gz (linux/amd64), checksum in waf/caddy.tar.gz.sha256.
bin/compile verifies the checksum before installing.
