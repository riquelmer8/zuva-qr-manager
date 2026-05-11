FROM nginx:alpine

# Instala envsubst (já vem no nginx:alpine via gettext)
RUN apk add --no-cache gettext

# Copia os arquivos
COPY index.html /usr/share/nginx/html/index.template.html
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Script de inicialização que injeta as variáveis de ambiente no HTML
COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

EXPOSE 80

CMD ["/docker-entrypoint.sh"]
