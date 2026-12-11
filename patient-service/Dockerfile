# Use Node.js base image
FROM node:22-alpine

# Set working directory
WORKDIR /app

# Copy dependency files
COPY package*.json ./

# Install dependencies
RUN npm ci --omit=dev

# Copy application source code
COPY patient-service.js .

# Application port
EXPOSE 3000

# Start application
CMD ["npm", "start"]
