FROM debian:trixie

RUN apt-get update \
    && apt-get install -y apache2 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY ./index.html /var/www/html/

CMD ["apache2ctl", "-D", "FOREGROUND"]
