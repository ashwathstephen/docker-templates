# Multi-stage Dockerfile for Node.js applications
# Optimized for production with minimal image size

# Stage 1: Dependencies
FROM node:20-alpine AS deps

WORKDIR /app

# Copy package files
COPY package*.json ./
COPY yarn.lock* ./
COPY pnpm-lock.yaml* ./

# Install dependencies based on lockfile
RUN if [ -f "yarn.lock" ]; then \
        yarn install --frozen-lockfile --production=false; \
    elif [ -f "pnpm-lock.yaml" ]; then \
        npm install -g pnpm && pnpm install --frozen-lockfile; \
    else \
        npm ci; \
    fi

# Stage 2: Build
FROM node:20-alpine AS builder

WORKDIR /app

# Copy dependencies
COPY --from=deps /app/node_modules ./node_modules
COPY . .

# Build application
RUN npm run build

# Prune dev dependencies
RUN if [ -f "yarn.lock" ]; then \
        yarn install --frozen-lockfile --production; \
    elif [ -f "pnpm-lock.yaml" ]; then \
        npm install -g pnpm && pnpm prune --prod; \
    else \
        npm prune --production; \
    fi

# Stage 3: Runtime
FROM node:20-alpine AS runtime

# Create non-root user
RUN addgroup --system --gid 1001 nodejs && \
    adduser --system --uid 1001 appuser

WORKDIR /app

# Copy built application
COPY --from=builder --chown=appuser:nodejs /app/node_modules ./node_modules
COPY --from=builder --chown=appuser:nodejs /app/dist ./dist
COPY --from=builder --chown=appuser:nodejs /app/package.json ./

# Install dumb-init for proper signal handling
RUN apk add --no-cache dumb-init curl

# Switch to non-root user
USER appuser

# Environment variables
ENV NODE_ENV=production \
    PORT=3000

# Expose port
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=30s --retries=3 \
    CMD curl -f http://localhost:3000/health || exit 1

# Run application
ENTRYPOINT ["dumb-init", "--"]
CMD ["node", "dist/main.js"]

