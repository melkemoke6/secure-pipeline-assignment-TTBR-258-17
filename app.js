const express = require('express');
const app = express();

app.get('/greet', (req, res) => {
  res.json({ message: 'Hello', name: String(req.query.name) });
});

app.listen(3000);
