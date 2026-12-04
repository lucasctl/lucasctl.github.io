# ---------- Build stage ----------
# Keep the Hugo version in sync with HUGO_VERSION in .github/workflows/hugo.yaml,
# which builds the backup copy on GitHub Pages.
FROM hugomods/hugo:exts-0.154.5 AS build

WORKDIR /src
COPY . .

RUN hugo --gc --minify

# ---------- Runtime stage ----------
FROM nginx:1.31-alpine
COPY nginx/security.conf /etc/nginx/conf.d/security.conf
COPY --from=build /src/public /usr/share/nginx/html

# Lets Coolify tell "running" from "running and serving pages".
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://127.0.0.1/ || exit 1
