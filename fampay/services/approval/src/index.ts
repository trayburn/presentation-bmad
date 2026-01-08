import express from 'express';

const app = express();
const PORT = process.env['APPROVAL_SERVICE_PORT'] ?? 3003;

app.use(express.json());

app.get('/health', (_req, res) => {
  res.json({ status: 'healthy', service: 'approval' });
});

app.listen(PORT, () => {
  console.warn(`Approval service listening on port ${PORT}`);
});

export default app;
