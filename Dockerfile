# --- Stage 1: Build React app ---
FROM node:22-alpine AS build

# Tạo thư mục làm việc trong container
WORKDIR /app

# Copy file cấu hình và cài dependency
COPY package*.json ./
RUN npm install

# Copy toàn bộ source code và build
COPY . .
RUN npm run build

# --- Stage 2: Serve với Nginx ---
FROM nginx:alpine

# Copy file build từ stage trước sang thư mục Nginx
COPY --from=build /app/dist /usr/share/nginx/html

# Copy file cấu hình nginx nếu có (tuỳ chọn)
# COPY nginx.conf /etc/nginx/conf.d/default.conf

# Mở port 80
EXPOSE 80

# Chạy Nginx
CMD ["nginx", "-g", "daemon off;"]
