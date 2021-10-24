FROM ssdocker:v1 as builder

COPY config.yaml /app
COPY nginx.conf.tpl /etc/nginx

WORKDIR /app
EXPOSE 80