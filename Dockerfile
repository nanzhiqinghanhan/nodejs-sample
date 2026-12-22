# 1. 基础镜像：Node.js 20 LTS 官方 alpine 精简版
FROM node:20-alpine

# 2. 设置容器内工作目录（不存在会自动创建）
WORKDIR /app

# 3. 先只复制依赖清单，这样代码改动时不会重复装依赖（利用构建缓存）
COPY package*.json ./

# 4. 安装生产依赖（有 package-lock.json 时用 npm ci，版本锁定更可靠）
RUN npm ci --omit=dev

# 5. 复制业务代码
COPY app.js ./

# 6. 声明容器监听 3000 端口（仅作说明，真正对外开放靠 docker run -p）
EXPOSE 3000

# 7. 容器启动命令（对应 package.json 里的 "start": "node app.js"）
CMD ["npm", "start"]
