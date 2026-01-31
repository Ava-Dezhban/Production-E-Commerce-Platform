# Stage 1: Build
FROM node:18-alpine3.19 AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install --only=production

# Stage 2: Final Image
FROM node:18-alpine3.19
WORKDIR /app

# Non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

COPY --from=builder /app/node_modules ./node_modules
COPY src ./src
COPY package.json ./

# Healthcheck - Product service usually runs on 3000
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget --quiet --tries=1 --spider http://localhost:3000/health || exit 1

EXPOSE 3000
CMD ["node", "src/index.js"]
