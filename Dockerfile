# Development Dockerfile for Cursor Cloud Agent
FROM node:20-slim

# Install git and necessary build tools
RUN apt-get update && apt-get install -y \
    git \
    ca-certificates \
    procps \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Configure git to avoid prompts
RUN git config --global init.defaultBranch main && \
    git config --global user.email "cloud-agent@cursor" && \
    git config --global user.name "Cursor Cloud Agent"

# Set working directory
WORKDIR /app

# Copy package files first for better caching
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy the rest of the application
COPY . .

# Expose Next.js development port
EXPOSE 3000

# Default to development mode
ENV NODE_ENV=development

# Start development server
CMD ["npm", "run", "dev"]
