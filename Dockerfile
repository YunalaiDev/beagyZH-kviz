FROM nginx:1.27-alpine AS base

# Remove default nginx static assets
RUN rm -rf /usr/share/nginx/html/*

COPY index.html /usr/share/nginx/html/index.html

COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose HTTP port
EXPOSE 80

# Healthcheck — verifies the server responds before the container is marked healthy
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -qO- http://localhost/ || exit 1

# nginx foreground
CMD ["nginx", "-g", "daemon off;"]
