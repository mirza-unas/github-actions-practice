# # 1. Start from an image that already has Node 24

# FROM node:24-alpine

# # 2. Work inside the /app folder
# WORKDIR /app

# # 3. Copy the package files first
# COPY package.json package-lock.json ./

# # 4. Install the exact packages from lock files

# RUN npm ci

# # 5. Copy rest of your code
# COPY . . 

# # 6. Build the next.js app
# RUN npm run build

# # 7. App listen on port 3000
# EXPOSE 3000

# # 8. When a container starts, start the app
# CMD ["npm", "start"]

# Multi Stages
# Stage 1: Build the app
FROM node:24-alpine AS builder
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# Stage 2: run the app

FROM node:24-alpine 
WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000
ENV HOSTNAME=0.0.0.0

COPY --from=builder /app/.next/standalone ./
COPY --from=builder /app/.next/static ./.next/static
COPY --from=builder /app/public ./public

EXPOSE 3000
CMD [ "node", "server.js" ]