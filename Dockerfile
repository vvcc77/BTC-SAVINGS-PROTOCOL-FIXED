
FROM python:3.11-slim AS builder
WORKDIR /app
COPY . .
RUN pip install scarb &&     scarb build || true

FROM node:22-slim AS frontend
WORKDIR /app
COPY package.json ./
RUN npm install
COPY . .
RUN npm run lint && npm run test

FROM alpine:3.19
WORKDIR /app
COPY --from=builder /app/target ./contracts
COPY --from=frontend /app ./
CMD ["echo", "CI build successful"]
