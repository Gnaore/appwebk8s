# Étape 1 : Build
FROM node:20-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Étape 2 : Production
FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
# On installe uniquement les dépendances de production
RUN npm install --production
# On récupère le dossier dist généré à l'étape précédente
COPY --from=build /app/dist ./dist
#On expose le port 3000
EXPOSE 3000
#On lance l'application
CMD ["node", "dist/main"]