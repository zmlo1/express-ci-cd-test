# syntax=docker/dockerfile:1.6
FROM node:20-alpine AS base
WORKDIR /app
ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"
RUN corepack enable

# 依赖层：只装生产依赖，利用缓存
FROM base AS deps
# 如果你本地还没有 pnpm-lock.yaml，可以把下一行里的它删掉，或先本地生成锁文件
COPY package.json pnpm-lock.yaml* ./
# 提示：如你没有锁文件，--frozen-lockfile 会失败；两种方案：
# 1) 先在本地 `pnpm i` 生成 pnpm-lock.yaml
# 2) 改成不加 --frozen-lockfile
RUN --mount=type=cache,id=pnpm-store,target=/pnpm/store \
  pnpm install --prod --prefer-offline

# 运行层：复制产物即可
FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
# 运行层不依赖 pnpm，直接用 node 启动
COPY --from=deps /app/node_modules ./node_modules
COPY src ./src
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=3s --retries=3 CMD wget -qO- http://127.0.0.1:3000/health || exit 1
CMD ["node", "src/index.js"]
