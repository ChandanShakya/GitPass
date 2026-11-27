FROM php:8.2.35-fpm-alpine
RUN apk add --no-cache --virtual .build-deps $PHPIZE_DEPS \
    && docker-php-ext-install mysqli pdo_mysql \
    && apk del .build-deps
