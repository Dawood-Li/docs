# --------------------------------
# 第一层 构建层
# --------------------------------
from docker.m.daocloud.io/library/node:22-alpine as builder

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
from docker.m.daocloud.io/library/nginx:1.29.4-alpine

# 配置文件放到templates目录
# 容器会替换环境变量 再生成 /etc/nginx/conf.d/default.conf
# 仅替换前缀为NGINX_ENVSUBST_FILTER的环境变量
# 用于将配置迁到.env层
copy nginx.conf /etc/nginx/templates/default.conf.template

# 继承构建产物
copy --from=builder /app/docs/.vitepress/dist /usr/share/nginx/html

# 暴露端口
expose 80
