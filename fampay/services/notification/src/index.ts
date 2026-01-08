import express from 'express';

const app = express();
const PORT = process.env['NOTIFICATION_SERVICE_PORT'] ?? 3005;

app.use(express.json());

app.get('/health', (_req, res) => {
  res.json({ status: 'healthy', service: 'notification' });
});

app.listen(PORT, () => {
  console.warn(`Notification service listening on port ${PORT}`);
});

export default app;
