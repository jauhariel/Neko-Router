FROM oven/bun:1.5.0-slim

WORKDIR /app

COPY package.json ./
RUN bun install --production

COPY index.ts ./
COPY src ./src

ENV NODE_ENV=production \
    HOST=0.0.0.0 \
    PORT=3210 \
    DB_PATH=/app/data/router.db

EXPOSE 3210
CMD ["bun", "src/index.ts"]
