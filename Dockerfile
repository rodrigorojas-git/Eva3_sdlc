# Imagen base liviana de Node 22
FROM node:22-alpine

RUN apk upgrade --no-cache
WORKDIR /app

# Primero copiamos solo package.json para aprovechar la caché de Docker
COPY package*.json ./
# Instalamos dependencias y luego quitamos npm, que la app no necesita para correr
RUN npm ci --omit=dev --ignore-scripts && rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx
# Copiamos el código de la aplicación
COPY src ./src

# No ejecutamos como root por seguridad
USER node

EXPOSE 3000
CMD ["node", "src/server.js"]