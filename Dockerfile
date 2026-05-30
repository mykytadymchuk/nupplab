FROM alpine:latest

RUN apk add --no-cache apache2

COPY index.html /var/www/localhost/htdocs/index.html

EXPOSE 80

CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]




