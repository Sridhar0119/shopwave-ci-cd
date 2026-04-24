# Stage 1: Build
FROM node:18-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN REACT_APP_API_URL=/api npm run build

# Stage 2: Serve with nginx (uses ~10MB RAM, not 512MB)
FROM nginx:alpine
COPY --from=builder /app/build /usr/share/nginx/html

# Optional: proxy /api to backend
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]