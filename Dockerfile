# Use official Node runtime as base image
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package files separately for efficient caching
COPY package*.json ./

# Install dependencies
RUN npm install --production

# Copy the rest of the source code
COPY . .

# Expose application port
EXPOSE 3000

# Start the application
CMD ["npm", "start"]