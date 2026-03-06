# On utilise une image légère de serveur web
FROM nginx:alpine

# On copie un  message personnalisé dans le dossier du serveur
COPY index.html /usr/share/nginx/html/

# On expose le port 80 (interne au conteneur)
EXPOSE 80

