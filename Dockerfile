# Homepage dieselchase.com: statická stránka přes nginx.
# Samostatný repozitář a Docker, nezávislý na hře (jirinovomedia/dieselchase, game.dieselchase.com).
FROM nginx:1.29-alpine
# Railway posílá port v proměnné PORT; nginx ho dosadí do šablony při startu.
ENV PORT=8080
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY site/ /usr/share/nginx/html/
EXPOSE 8080
