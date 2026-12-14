FROM ghcr.io/nginx/nginx-unprivileged:trixie@sha256:87cd6e890c9addbe788e5d6ca2eeef0d7eef4ae287a26ed8e7c0dce5e8e32087

MAINTAINER Petr Novotný <novotp@natur.cuni.cz>
LABEL org.opencontainers.image.source=https://github.com/biodiversity-cz/nginx-noroot-fpmSocket
LABEL org.opencontainers.image.description="no root NGINX with prepared UNIX socket PHP/FPM"

USER root
RUN useradd -u 1000 -ms /bin/bash www && \
    usermod -aG nginx www && \
    mkdir -p /sock /var/www/html && \
    chown -R www:www /sock /srv /var/www/html && \
    chmod -R 777 /sock
USER www

COPY main.conf /etc/nginx/nginx.conf
COPY default.conf /etc/nginx/conf.d/default.conf
COPY custom_locations.conf /etc/nginx/includes/custom_locations.conf

COPY --chown=www:www maintenance.html /var/www/html/maintenance.html
