# 1. Start from an image that already has Node 24

FROM node:24-alpine

# 2. Work inside the /app folder
WORKDIR /app

# 3. Copy the package files first
COPY package.json package-lock.json ./

# 4. Install the exact packages from lock files

RUN npm ci

# 5. Copy rest of your code
COPY . . 

# 6. Build the next.js app
RUN npm run build

# 7. App listen on port 3000
EXPOSE 3000

# 8. When a container starts, start the app
CMD ["npm", "start"]