FROM ghcr.io/sagernet/sing-box:latest

RUN apk add --no-cache bash gettext curl

WORKDIR /etc/sing-box

COPY config.json.template /etc/sing-box/config.json.template
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENV PORT=8080
EXPOSE ${PORT}

ENTRYPOINT ["/entrypoint.sh"]
