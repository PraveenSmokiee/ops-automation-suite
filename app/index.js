const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());

app.get('/', (req, res) => {
  res.json({
    app: "Jaycee Gas Operations & Distribution Portal",
    status: "Live",
    environment: process.env.NODE_ENV || "production"
  });
});

app.get('/health', (req, res) => {
  res.status(200).json({
    status: "UP",
    uptime: process.uptime(),
    timestamp: new Date().toISOString()
  });
});

app.listen(PORT, () => {
  console.log(`Server actively running on port ${PORT}`);
});
