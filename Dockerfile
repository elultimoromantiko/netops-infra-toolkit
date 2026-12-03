# Imagen base Debian ligera (evita el CVE de zlib en Alpine)
FROM node:22-slim

# Actualizar paquetes del sistema y npm global (corrige cross-spawn 7.0.6)
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/* \
    && npm install -g npm@latest

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar archivos de dependencias e instalarlas
COPY package*.json ./
RUN npm ci

# Copiar el resto del código fuente y configuraciones
COPY . .

# Compilar TypeScript (si existe script build en package.json)
RUN npm run build --if-present

# Comando por defecto al iniciar el contenedor
CMD ["npm", "test"]