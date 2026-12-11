FROM debian:trixie
RUN apt-get update && apt-get install -y apache2
COPY ./index.html /var/www/html/
CMD ["apache2ctl", "-D", "FOREGROUND"]