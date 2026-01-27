# docker/Dockerfile
FROM nginx:1.24-alpine

# Install curl for health checks
RUN apk add --no-cache curl

# Remove default configuration
RUN rm /etc/nginx/conf.d/default.conf

# Create necessary directories
RUN mkdir -p /var/cache/nginx/microservices \
    && mkdir -p /etc/nginx/sites-available \
    && mkdir -p /etc/nginx/sites-enabled \
    && mkdir -p /var/log/nginx/services

# Copy configuration files
COPY nginx/nginx.conf /etc/nginx/
COPY nginx/conf.d/ /etc/nginx/conf.d/
COPY nginx/sites-available/ /etc/nginx/sites-available/

# Enable site
RUN ln -sf /etc/nginx/sites-available/api-gateway.conf /etc/nginx/sites-enabled/

# Create a health check script
COPY scripts/health-check.sh /usr/local/bin/health-check.sh
RUN chmod +x /usr/local/bin/health-check.sh

# Expose ports
EXPOSE 80 443

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD /usr/local/bin/health-check.sh

CMD ["nginx", "-g", "daemon off;"]