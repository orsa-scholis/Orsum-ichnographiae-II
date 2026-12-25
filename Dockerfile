FROM nginx:stable-alpine-slim

LABEL maintainer="Lukas Bischof" \
      version="1.0" \
      description="Orsum Ichnographiae Docker Image"

RUN apk add --no-cache \
      fcgiwrap \
      perl \
      perl-cgi \
      perl-dbd-mysql \
      perl-dbi \
      perl-json \
      spawn-fcgi

WORKDIR /var/www
EXPOSE 80

CMD ["/bin/sh", "-c", "spawn-fcgi -u nginx -g nginx -s /run/fcgi.sock /usr/bin/fcgiwrap && exec nginx -g 'daemon off;'"]

COPY --link docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --link src /var/www
