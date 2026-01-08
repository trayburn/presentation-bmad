import express from 'express';

const app = express();
const PORT = process.env['REQUEST_SERVICE_PORT'] ?? 3002;

app.use(express.json());

app.get('/health', (_req, res) => {
  res.json({ status: 'healthy', service: 'request' });
});

app.listen(PORT, () => {
  console.warn(`Request service listening on port ${PORT}`);
});

export default app;
