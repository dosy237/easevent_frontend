# Version WEB de l'application (Expo web), servie par nginx.
# Les applications Android / iOS se construisent avec EAS (voir README.md).
#
#   docker compose up --build        → http://localhost:8080

# ── Étape 1 : construction du site statique ──────────────────
FROM node:20-alpine AS build
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --legacy-peer-deps

COPY . .

# Adresse de l'API, figée dans le site au moment de la construction.
ARG EXPO_PUBLIC_API_URL=http://localhost:8003
ENV EXPO_PUBLIC_API_URL=$EXPO_PUBLIC_API_URL
RUN npx expo export --platform web

# ── Étape 2 : service des fichiers ───────────────────────────
FROM nginx:1.27-alpine
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
