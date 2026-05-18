ARG tag

FROM nginx/unit:${tag}

# Configure php with production settings
RUN mv "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"

# Install required php deps
RUN apt-get update \
  && apt-get install -y \
    libfreetype6-dev \
    libicu-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
  && rm -rf /var/lib/apt/lists/*

RUN docker-php-ext-configure \
  gd --with-freetype --with-jpeg

RUN docker-php-ext-install \
   -j$(nproc) gd \
  bcmath \
  intl \
  opcache \
  pdo_mysql

RUN pecl install redis-5.3.7 \
  && docker-php-ext-enable redis

# Allow unit to write OPCache files
RUN mkdir /tmp/opcache \
  && chown -R unit:unit /tmp/opcache
