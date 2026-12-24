FROM nginx:1.31.2-alpine

# 静态站点产物（Jenkins 检出 tag 后即为此目录内容）
COPY index.html favicon.ico /usr/share/nginx/html/

# 站点配置随项目走
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
