# express-ci-cd-test

一个最小可用的 Express + Docker + GitHub Actions + GHCR 示例。

## 本地运行（直接）
```bash
corepack enable
pnpm i
pnpm dev
# http://localhost:3000
```

## 本地运行（Docker Compose）
```bash
export IMAGE_NAME=ghcr.io/yourname/express-ci-cd-test
docker compose up -d
curl http://localhost:3000/health
```

## 推送镜像到 GHCR
```bash
echo <PAT或GITHUB_TOKEN> | docker login ghcr.io -u <your_github_username> --password-stdin
docker build -t ghcr.io/<your_github_username>/express-ci-cd-test:latest .
docker push ghcr.io/<your_github_username>/express-ci-cd-test:latest
```

## GitHub Actions（CI/CD）
- 推送到 `main` 自动构建并推送镜像到 `ghcr.io/<owner>/<repo>`。
- 可选 SSH 步骤可自动在服务器上 `docker compose pull && up -d`。

### 需要的 Secrets
- `SERVER_HOST` / `SERVER_USER` / `SERVER_SSH_KEY`（如启用部署步骤）
- `GHCR_PAT`（如希望在服务器侧用 PAT 登录 GHCR；CI 内部可用 `GITHUB_TOKEN`）

## 健康检查
- `GET /health` 返回 200。
- 根路径 `GET /` 返回 json。
