#!/bin/sh
# Injeta variáveis de ambiente no HTML antes de iniciar o nginx
envsubst '${EVOLUTION_URL} ${EVOLUTION_API_KEY}' \
  < /usr/share/nginx/html/index.template.html \
  > /usr/share/nginx/html/index.html

# Inicia o nginx
nginx -g 'daemon off;'
