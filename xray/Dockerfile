FROM teddysun/xray:latest

RUN apk add --no-cache bash gettext curl

WORKDIR /etc/xray

COPY config.json.template /etc/xray/config.json.template
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENV PORT=8080
EXPOSE ${PORT}

ENTRYPOINT ["/entrypoint.sh"]
