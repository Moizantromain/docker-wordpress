FROM wordpress:php8.2-apache

# Active les modules Apache nécessaires
RUN a2enmod headers \
 && a2enmod rewrite

# Redémarre Apache
CMD ["apache2-foreground"]