FROM wordpress:latest

RUN a2dismod mpm_event mpm_worker mpm_prefork --force \
    && a2enmod mpm_prefork \
    && service apache2 restart || true

COPY . /var/www/html

EXPOSE 80
