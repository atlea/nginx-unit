# Nginx unit

This is the base image used to run our PHP web services, it fulfills all of Laravel [system requirements](https://laravel.com/docs/10.x/deployment#server-requirements).

## Changes

This is a modified version of the mainstream [nginx-unit](https://hub.docker.com/r/nginx/unit) image, with the addition of the following changes to make it compatible with a full fledged Laravel installation.

- The PHP-Redis PHP extension and PECL is pre-installed.
- All the required PHP extensions by Laravel are pre-installed.
- [Composer](https://getcomposer.org/) dependency manager is pre-installed.
