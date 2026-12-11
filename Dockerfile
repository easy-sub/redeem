# syntax=docker/dockerfile:1

FROM --platform=$BUILDPLATFORM node:24.24.0-alpine3.24 AS builder

WORKDIR /app

ENV PNPM_HOME=/pnpm
ENV PATH="${PNPM_HOME}:${PATH}"

RUN corepack enable

COPY package.json pnpm-lock.yaml ./
RUN --mount=type=cache,id=corepack-client,target=/root/.cache/node/corepack \
    --mount=type=cache,id=pnpm-store-client,target=/pnpm/store,sharing=locked \
    pnpm install --frozen-lockfile --store-dir /pnpm/store

COPY . .

RUN --mount=type=cache,id=corepack-client,target=/root/.cache/node/corepack \
    pnpm run build

FROM nginx:1.31.11-alpine3.24

COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
