# Stage 1: Build stage
FROM node:22-alpine AS builder
WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install --production

# Copy application source
COPY server4000.js .

# Stage 2: Production stage
FROM node:22-alpine
WORKDIR /app

# Copy from builder
COPY --from=builder /app .

# Expose port
EXPOSE 4000

# Run the application
CMD ["node", "server4000.js"]