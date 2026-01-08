import express from 'express';

const app = express();
const PORT = process.env['PAYMENT_SERVICE_PORT'] ?? 3004;

app.use(express.json());

app.get('/health', (_req, res) => {
  res.json({ status: 'healthy', service: 'payment' });
});

app.listen(PORT, () => {
  console.warn(`Payment service listening on port ${PORT}`);
});

export default app;
