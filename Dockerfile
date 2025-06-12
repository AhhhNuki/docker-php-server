FROM php:8.0.30-apache

# Enable mysqli for MySQL database access
RUN docker-php-ext-install mysqli && docker-php-ext-enable mysqli

# Install system dependencies required by Composer and PhpSpreadsheet
RUN apt-get update && apt-get install -y \
    unzip \
    git \
    zip \
    curl \
    libzip-dev \
    libxml2-dev \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    && docker-php-ext-install zip gd

# Install Composer globally
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Optional: set working directory to match your volume
WORKDIR /var/www/html