# --------------------------------
# 第一层 构建层
# --------------------------------
from node:22-alpine as builder

workdir /app

# 安装构建环境
copy package.json package-lock.json .
run npm ci

# 复制源码 执行构建
copy docs ./docs
run npm run docs:build

# --------------------------------
# 第二层 运行层
# --------------------------------
from nginx:1.29.4-alpine

# nginx配置文件
copy nginx.conf /etc/nginx/conf.d/default.conf

# 继承构建产物
copy --from=builder /app/docs/.vitepress/dist /usr/share/nginx/html

# 暴露端口
expose 80
