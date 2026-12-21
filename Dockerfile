FROM nginxinc/nginx-unprivileged:alpine
# uid 101 (nginx) debe poder leer el sitio y la config: COPY corre como root.
COPY --chown=101:101 portfolio/ /usr/share/nginx/html/
COPY --chown=101:101 nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null http://127.0.0.1:8080/ || exit 1
CMD ["nginx", "-g", "daemon off;"]
