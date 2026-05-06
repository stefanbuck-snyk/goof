FROM node:14-slim

# Install MongoDB client tools (for cleanup script)
RUN apt-get update && apt-get install -y \
    mongo-tools \
    && rm -rf /var/lib/apt/lists/*

# Create app directory
WORKDIR /workspace/project/goof

# Copy package files
COPY package.json ./

# Install dependencies
RUN npm install --production

# Copy application files
COPY . .

# Expose port
EXPOSE 3000

# Start the application
CMD ["npm", "start"]