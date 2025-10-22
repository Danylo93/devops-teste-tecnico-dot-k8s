# =============================================================================
# Dockerfile Simplificado para Aplicação PHP - Teste Técnico DevOps
# =============================================================================
# Este Dockerfile implementa uma versão simplificada focada no essencial:
# - Imagem base PHP oficial
# - Extensões PHP básicas apenas
# - Execução com usuário não-root
# - Configuração mínima para funcionamento
# =============================================================================

FROM php:8.2-fpm-alpine

# Instalar dependências básicas do sistema
RUN apk add --no-cache \
    nginx \
    supervisor \
    curl \
    && rm -rf /var/cache/apk/*

# Instalar apenas extensões PHP essenciais (sem configuração complexa)
RUN docker-php-ext-install \
    pdo_mysql \
    mysqli

# Criar usuário não-root para segurança
RUN addgroup -g 1000 www && \
    adduser -D -s /bin/sh -u 1000 -G www www

# Configurar diretórios de trabalho
WORKDIR /var/www/html

# Copiar código da aplicação
COPY --chown=www:www src/ /var/www/html/

# Configurar permissões
RUN chown -R www:www /var/www/html \
    && chmod -R 755 /var/www/html

# =============================================================================
# Configuração do Nginx
# =============================================================================
COPY docker/nginx.conf /etc/nginx/nginx.conf
COPY docker/default.conf /etc/nginx/http.d/default.conf

# =============================================================================
# Configuração do Supervisor
# =============================================================================
COPY docker/supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# =============================================================================
# Configuração do PHP-FPM
# =============================================================================
# Configurações básicas do PHP-FPM
RUN echo "pm = dynamic" >> /usr/local/etc/php-fpm.d/www.conf \
    && echo "pm.max_children = 10" >> /usr/local/etc/php-fpm.d/www.conf \
    && echo "pm.start_servers = 2" >> /usr/local/etc/php-fpm.d/www.conf \
    && echo "pm.min_spare_servers = 2" >> /usr/local/etc/php-fpm.d/www.conf \
    && echo "pm.max_spare_servers = 5" >> /usr/local/etc/php-fpm.d/www.conf \
    && echo "pm.max_requests = 500" >> /usr/local/etc/php-fpm.d/www.conf

# Configurar PHP para produção
RUN echo "expose_php = Off" >> /usr/local/etc/php/php.ini \
    && echo "log_errors = On" >> /usr/local/etc/php/php.ini \
    && echo "max_execution_time = 30" >> /usr/local/etc/php/php.ini \
    && echo "memory_limit = 128M" >> /usr/local/etc/php/php.ini

# Criar diretórios de log
RUN mkdir -p /var/log/nginx /var/log/php-fpm /var/log/supervisor \
    && chown -R root:root /var/log

# =============================================================================
# Health Check
# =============================================================================
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost/health || exit 1

# =============================================================================
# Exposição de Portas e Comando
# =============================================================================
EXPOSE 80

# Comando de inicialização usando Supervisor (executa como root)
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]

# =============================================================================
# Metadados da Imagem
# =============================================================================
LABEL maintainer="DevOps Team" \
      version="1.0.0" \
      description="Aplicação PHP simplificada para teste técnico DevOps" \
      org.opencontainers.image.title="PHP DevOps Demo" \
      org.opencontainers.image.description="Aplicação PHP simplificada com Docker e CI/CD" \
      org.opencontainers.image.version="1.0.0"