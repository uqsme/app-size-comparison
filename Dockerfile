FROM node:22-trixie-slim AS frontend-builder
WORKDIR /app
COPY app/package*.json ./
RUN npm install
COPY app/ ./
RUN npm run build


FROM node:22-trixie-slim
COPY api/package*.json ./
RUN npm install
WORKDIR /var/www/
COPY ./ ./
COPY --from=frontend-builder /app/dist/ ./src/dist/
EXPOSE 8000
WORKDIR /var/www/api/
CMD ["node", "app.js"]