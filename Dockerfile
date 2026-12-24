FROM nginx:alpine
RUN apk add --no-cache gettext
COPY dist/ /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/nginx.conf.template
COPY start.sh /start.sh
RUN chmod +x /start.sh
EXPOSE 8080
CMD ["/start.sh"]
