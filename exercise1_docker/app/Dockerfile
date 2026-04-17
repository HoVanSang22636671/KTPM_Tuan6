# ==========================================
# STAGE 1: Build (Môi trường chứa đầy đủ công cụ)
# ==========================================
FROM node:18 AS builder
WORKDIR /app

# Chỉ copy file config và cài đặt thư viện trước
COPY package*.json ./
RUN npm install

# Copy source code ứng dụng (index.js)
COPY . .

# ==========================================
# STAGE 2: Production (Môi trường làm ra Image thực tế - gọn nhẹ)
# ==========================================
FROM node:18-alpine
WORKDIR /app

# Chỉ COPY lại các file cần thiết từ STAGE 1 (builder) sang
# Không mang theo những tool thừa thãi
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package.json ./
COPY --from=builder /app/index.js ./

# Mặc định chạy ứng dụng
CMD ["npm", "start"]
