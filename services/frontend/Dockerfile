# Stage 1: Build the Vue app (using a stable Node image)
FROM node:18-alpine3.19 AS builder
WORKDIR /app
COPY . .
# Note: If there's a build script, we'd run it here. 
# For this task, we'll assume it's a simple static site.

# Stage 2: Serve with Nginx
FROM nginx:1.25-alpine
WORKDIR /usr/share/nginx/html

# Remove default nginx static assets
RUN rm -rf ./*

# Copy static files and custom config
COPY --from=builder /app/src/ .
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Best Practice: Run as non-root (Nginx alpine supports this with tweaks, 
# but for simplicity in this lab, we'll focus on the port)
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s CMD wget --quiet --tries=1 --spider http://localhost:80/ || exit 1
