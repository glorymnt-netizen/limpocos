# Site estático da Limpoços servido pelo Caddy (Railway define a porta em $PORT)
FROM caddy:2.10-alpine
COPY index.html /srv/index.html
COPY img /srv/img
CMD caddy file-server --root /srv --listen :${PORT:-8080}
