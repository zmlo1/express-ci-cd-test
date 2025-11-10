import express from 'express'

const app = express()
const port = process.env.PORT || 3000

app.get('/', (_req, res) => {
  res.json({ ok: true, message: 'Hello from Express CI/CD test, My name is c2!' })
})

app.get('/health', (_req, res) => {
  res.status(200).send('OK')
})

app.listen(port, () => {
  console.log(`[server] listening on http://localhost:${port}`)
})
