import express from 'express';

const app = express();
const PORT = process.env['FAMILY_SERVICE_PORT'] ?? 3001;

app.use(express.json());

app.get('/health', (_req, res) => {
  res.json({ status: 'healthy', service: 'family' });
});

app.listen(PORT, () => {
  console.warn(`Family service listening on port ${PORT}`);
});

export default app;
