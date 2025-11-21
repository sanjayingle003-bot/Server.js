# Use official Node image
FROM node:18-slim

# Install Puppeteer dependencies
RUN apt-get update && apt-get install -y \
  chromium \
  chromium-driver \
  fonts-liberation \
  libnss3 \
  libatk-bridge2.0-0 \
  libxkbcommon0 \
  libgbm1 \
  libasound2 \
  libatk1.0-0 \
  libcups2 \
  libxdamage1 \
  libxrandr2 \
  libu2f-udev \
  && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy package.json first
COPY package.json .

# Install dependencies
RUN npm install

# Copy everything
COPY . .

# Expose port
EXPOSE 3000

# Run app
CMD ["npm", "start"]
