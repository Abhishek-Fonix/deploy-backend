const express = require('express');
const app = express();

app.get('/api/status', (req, res) => {
  res.json({
    server: `You are connected successfully to ${process.env.HOSTNAME}`,
    port: 4000,
    time: new Date()
  });
});

app.listen(4000,'0.0.0.0', () => console.log("API Server 1 running on port 4000"));