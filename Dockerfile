FROM php:8.3.6-cli

# Встановлюємо розширення, потрібні для Laravel
RUN docker-php-ext-install pdo pdo_mysql

# Встановлюємо Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
