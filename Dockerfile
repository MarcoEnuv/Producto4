FROM node:18

# Carpeta de trabajo dentro del contenedor
WORKDIR /app

# Copiar archivos de dependencias
COPY package*.json ./

# Instalar dependencias
RUN npm install

# Copiar todo el proyecto
COPY . .

# Evitar errores de OpenSSL en Angular/Node
ENV NODE_OPTIONS=--openssl-legacy-provider

# Puerto de la app (cámbialo a 3000 si es API)
EXPOSE 4200

# Comando para iniciar la aplicación
CMD ["npm", "start"]
