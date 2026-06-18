# Production-ready multi-stage Dockerfile for Node.js Express app

# Builder stage: install dependencies and prepare app artifacts
FROM node:18-alpine AS builder
WORKDIR /app

# Install dependencies first to leverage Docker cache
COPY package*.json ./
RUN npm ci --omit=dev

# Copy source and static assets
COPY . .

# Runtime stage: minimal image with only production artifacts
FROM node:18-alpine AS runtime
WORKDIR /app

# Copy production dependencies and application code from builder
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package*.json ./
COPY --from=builder /app/src ./src

# Use a non-root user for security
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

# Support environment variables at runtime
ARG NODE_ENV=production
ENV NODE_ENV=${NODE_ENV}
ENV PORT=3000

EXPOSE 3000

# Health check verifies the app is responding on /health
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD node -e "const http=require('http');const port=parseInt(process.env.PORT||3000,10);const req=http.get({hostname:'127.0.0.1',port,path:'/health',timeout:4000},res=>{res.on('data',()=>{});res.on('end',()=>process.exit(res.statusCode===200?0:1));});req.on('error',()=>process.exit(1));"

CMD ["node", "src/index.js"]
