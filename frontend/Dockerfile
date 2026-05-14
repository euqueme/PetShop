FROM node:18-alpine as builder

WORKDIR /app

# Copiar package.json
COPY package.json package-lock.json ./

# Instalar dependencias
RUN npm ci

# Copiar código
COPY . .

# Build
RUN npm run build

# Etapa final
FROM node:18-alpine

WORKDIR /app

# Instalar servidor simple
RUN npm install -g serve

# Copiar build desde builder
COPY --from=builder /app/build ./build

# Exponer puerto
EXPOSE 3000

# Comando para servir
CMD ["serve", "-s", "build", "-l", "3000"]
